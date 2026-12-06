import 'dart:async';

import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart' show NightLog;

import '../../night/domain/night_usecases.dart';
import 'sound_event.dart';
import 'sound_groups.dart';
import 'sound_repositories.dart';

/// The events of [log], the night of [day], in log order; without [clips]
/// none keeps its clip. Quiet noise's clips come deleted ([isQuietNoise]).
List<SoundEvent> soundEvents(
  DateTime day,
  NightLog log, {
  required bool clips,
}) => [
  for (final (i, e) in log.events.indexed)
    _quietClipDeleted(
      SoundEvent(
        day: day,
        id: 'e${i.toString().padLeft(3, '0')}',
        at: log.startedAt.add(Duration(milliseconds: (e.at * 1000).round())),
        length: Duration(milliseconds: (e.seconds * 1000).round()),
        kind: SoundKind.values.asNameMap()[e.kind] ?? SoundKind.noise,
        peak: e.peak,
        confidence: e.confidence,
        clip: clips ? e.clip : null,
      ),
    ),
];

SoundEvent _quietClipDeleted(SoundEvent e) =>
    e.clip != null && isQuietNoise(e) ? e.copyWith(clipDeleted: true) : e;

typedef NightSounds = ({DateTime day, NightLog log});

/// Keeps the sound events of a night just kept, with their clips while
/// Save clips is on (unreadable settings count as the defaults); with it
/// off, the clip files are deleted. Quiet noise's clips are marked deleted
/// with their events, then their files go, unseen by the backup. Kept
/// clips are then backed up.
class KeepNightSounds implements UseCase<void, NightSounds> {
  const KeepNightSounds(this._events, this._settings, this._backUp);
  final SoundEventRepository _events;
  final SoundSettingsRepository _settings;
  final BackUpClips _backUp;

  @override
  Future<Result<void>> call(NightSounds params) async {
    final settings =
        (await _settings.get()).valueOrNull ?? const SoundSettings();
    final events = soundEvents(
      params.day,
      params.log,
      clips: settings.saveClips,
    );
    final saved = await _events.replaceNight(params.day, events);
    if (saved case Err(:final failure)) return Err(failure);
    if (!settings.saveClips) {
      return _events.deleteClipFiles([
        for (final e in params.log.events) ?e.clip,
      ]);
    }
    final quiet = [
      for (final e in events)
        if (e.clipDeleted) e,
    ];
    // A file left is purged at the next launch (SettleClips).
    if (quiet.isNotEmpty) await _events.dropDeletedClips(quiet);
    if (events.any((e) => e.playable)) unawaited(_backUp());
    return const Ok(null);
  }
}

/// Deletes the clip files of a night that was not kept, whatever Save
/// clips says: no event refers to them.
class DropNightClips implements UseCase<void, NightLog> {
  const DropNightClips(this._events);
  final SoundEventRepository _events;

  @override
  Future<Result<void>> call(NightLog params) =>
      _events.deleteClipFiles([for (final e in params.events) ?e.clip]);
}

/// Deletes the night of a day ([DeleteNight]) and then its sound events
/// and clip files, then removes the clips' backup. Fails only when the night
/// could not be deleted: once it is gone, a clip a failure leaves is
/// purged at the next launch ([SettleClips]).
class DeleteNightAndSounds implements UseCase<void, DateTime> {
  const DeleteNightAndSounds(this._deleteNight, this._events, this._backUp);
  final DeleteNight _deleteNight;
  final SoundEventRepository _events;
  final BackUpClips _backUp;

  @override
  Future<Result<void>> call(DateTime params) async {
    final deleted = await _deleteNight(params);
    if (deleted case Err(:final failure)) return Err(failure);
    if ((await _events.deleteNight(params)).isOk) unawaited(_backUp());
    return const Ok(null);
  }
}

/// Brings the cloud backup in step with the device's clips while the
/// user's backup is on: uploads each kept clip not backed up yet, and
/// removes each deleted clip once its Undo is over. One run at a time; a
/// call during a run makes it go round once more. Fails with the first
/// failure, after trying every clip.
class BackUpClips implements UseCase<void, NoParams> {
  BackUpClips(this._events, this._backup);
  final SoundEventRepository _events;
  final ClipBackupRepository _backup;
  Future<Result<void>>? _running;
  bool _again = false;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) {
    if (_running case final running?) {
      _again = true;
      return running;
    }
    return _running = _rounds().whenComplete(() => _running = null);
  }

  Future<Result<void>> _rounds() async {
    Result<void> result;
    do {
      _again = false;
      result = await _round();
    } while (_again);
    return result;
  }

  Future<Result<void>> _round() async {
    final on = await _backup.enabled();
    if (on case Err(:final failure)) return Err(failure);
    if (on.valueOrNull != true) return const Ok(null);
    final due = await _events.backupsDue();
    if (due case Err(:final failure)) return Err(failure);
    Failure? first;
    for (final event in due.valueOrNull!) {
      final done = event.clipDeleted
          ? await _remove(event)
          : await _upload(event);
      if (done case Err(:final failure)) first ??= failure;
    }
    return first == null ? const Ok(null) : Err(first);
  }

  Future<Result<void>> _upload(SoundEvent event) async {
    final file = await _events.clipFile(event);
    if (file case Err(:final failure)) return Err(failure);
    final uploaded = await _backup.upload(event, file.valueOrNull!);
    if (uploaded case Err(:final failure)) return Err(failure);
    return _events.setBackedUp(event, true);
  }

  Future<Result<void>> _remove(SoundEvent event) async {
    final removed = await _backup.remove(event);
    if (removed case Err(:final failure)) return Err(failure);
    return _events.setBackedUp(event, false);
  }
}

/// At launch: deletes the clips quiet noise still keeps ([isQuietNoise],
/// nights kept before it kept none), then the files of clips deleted
/// before (an Undo the app did not live to finish, a night whose quiet
/// clips were not all dropped), then backs up, which removes their backup.
/// Fails with the first failure, after trying every step.
class SettleClips implements UseCase<void, NoParams> {
  const SettleClips(this._events, this._backUp);
  final SoundEventRepository _events;
  final BackUpClips _backUp;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    final quiet = await _deleteQuietClips();
    final purged = await _events.purgeDeletedClips();
    final backedUp = await _backUp();
    return [quiet, purged].firstWhere((r) => !r.isOk, orElse: () => backedUp);
  }

  Future<Result<void>> _deleteQuietClips() async {
    final kept = await _events.keptClips();
    if (kept case Err(:final failure)) return Err(failure);
    final nights = <DateTime, List<SoundEvent>>{};
    for (final e in kept.valueOrNull!) {
      if (isQuietNoise(e)) (nights[e.day] ??= []).add(e);
    }
    Result<void> result = const Ok(null);
    for (final night in nights.values) {
      final deleted = await _events.setClipDeleted(night, true);
      if (result.isOk) result = deleted;
    }
    return result;
  }
}

class WatchNightSounds {
  const WatchNightSounds(this._events);
  final SoundEventRepository _events;

  Stream<List<SoundEvent>> call(DateTime day) => _events.watchNight(day);
}

/// Deletes the clips of a row of the list (a sound group's) at once;
/// [UndoDeleteClip] takes them back until [FinishDeleteClip] runs.
class DeleteClip implements UseCase<void, List<SoundEvent>> {
  const DeleteClip(this._events);
  final SoundEventRepository _events;

  @override
  Future<Result<void>> call(List<SoundEvent> params) =>
      _events.setClipDeleted(params, true);
}

class UndoDeleteClip implements UseCase<void, List<SoundEvent>> {
  const UndoDeleteClip(this._events);
  final SoundEventRepository _events;

  @override
  Future<Result<void>> call(List<SoundEvent> params) =>
      _events.setClipDeleted(params, false);
}

/// Ends deleted clips' Undo: deletes their files, then their backup.
class FinishDeleteClip implements UseCase<void, List<SoundEvent>> {
  const FinishDeleteClip(this._events, this._backUp);
  final SoundEventRepository _events;
  final BackUpClips _backUp;

  @override
  Future<Result<void>> call(List<SoundEvent> params) async {
    final purged = await _events.purgeDeletedClips(params);
    if (purged.isOk) unawaited(_backUp());
    return purged;
  }
}

typedef LoadedClip = ({String file, List<double> waveform});

/// The file of a playable clip and its waveform in [bars] levels; a
/// waveform that cannot be read is empty.
class LoadClip implements UseCase<LoadedClip, ({SoundEvent event, int bars})> {
  const LoadClip(this._events, this._player);
  final SoundEventRepository _events;
  final ClipPlayerRepository _player;

  @override
  Future<Result<LoadedClip>> call(({SoundEvent event, int bars}) params) async {
    final file = await _events.clipFile(params.event);
    if (file case Err(:final failure)) return Err(failure);
    final path = file.valueOrNull!;
    final waveform = await _player.waveform(path, params.bars);
    return Ok((file: path, waveform: waveform.valueOrNull ?? const []));
  }
}

class PlayClip implements UseCase<void, String> {
  const PlayClip(this._player);
  final ClipPlayerRepository _player;

  @override
  Future<Result<void>> call(String params) => _player.play(params);
}

class PauseClip implements UseCase<void, NoParams> {
  const PauseClip(this._player);
  final ClipPlayerRepository _player;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _player.pause();
}

class ResumeClip implements UseCase<void, NoParams> {
  const ResumeClip(this._player);
  final ClipPlayerRepository _player;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _player.resume();
}

class StopClip implements UseCase<void, NoParams> {
  const StopClip(this._player);
  final ClipPlayerRepository _player;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _player.stop();
}

class WatchClipPlayback {
  const WatchClipPlayback(this._player);
  final ClipPlayerRepository _player;

  Stream<ClipPlayback> call() => _player.watch();
}

class GetSoundSettings implements UseCase<SoundSettings, NoParams> {
  const GetSoundSettings(this._settings);
  final SoundSettingsRepository _settings;

  @override
  Future<Result<SoundSettings>> call([NoParams params = const NoParams()]) =>
      _settings.get();
}

class SaveSoundSettings implements UseCase<void, SoundSettings> {
  const SaveSoundSettings(this._settings);
  final SoundSettingsRepository _settings;

  @override
  Future<Result<void>> call(SoundSettings params) => _settings.save(params);
}
