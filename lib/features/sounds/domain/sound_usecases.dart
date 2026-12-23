import 'dart:async';

import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart' show NightLog;

import '../../analytics/domain/analytics.dart';
import '../../capture/domain/capture_usecases.dart';
import '../../night/domain/night.dart';
import '../../night/domain/night_usecases.dart';
import 'night_sounds_lock.dart';
import 'sound_event.dart';
import 'sound_questions.dart';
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
        model: e.model,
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
    final written = saved.valueOrNull!;
    final quiet = [
      for (final e in written)
        if (e.clipDeleted) e,
    ];
    // A file left is purged at the next launch (SettleClips).
    if (quiet.isNotEmpty) await _events.dropDeletedClips(quiet);
    if (written.any((e) => e.playable)) unawaited(_backUp());
    return const Ok(null);
  }
}

/// Deletes the night of a day ([DeleteNight]) and then its sound events
/// and clip files, then removes the clips' backup, and deletes a phone
/// night's log ([PurgeDeletedNightLogs]). Fails only when the night could
/// not be deleted: once it is gone, the next launch settles what a failure
/// leaves: the log before recovery, the sounds after it
/// ([SettleDeletedNightSounds]). Its sounds wait for a night being kept
/// ([NightSoundsLock]).
class DeleteNightAndSounds implements UseCase<void, DateTime> {
  const DeleteNightAndSounds(
    this._deleteNight,
    this._events,
    this._backUp,
    this._purgeLogs,
    this._lock,
  );
  final DeleteNight _deleteNight;
  final SoundEventRepository _events;
  final BackUpClips _backUp;
  final PurgeDeletedNightLogs _purgeLogs;
  final NightSoundsLock _lock;

  @override
  Future<Result<void>> call(DateTime params) async {
    final deleted = await _deleteNight(params);
    if (deleted case Err(:final failure)) return Err(failure);
    final retired = await _lock.hold(() => _events.deleteNight(params));
    if (retired.isOk) unawaited(_backUp());
    if (await _purgeLogs() case Err(:final failure)) {
      Log.d('sounds', 'Night logs not purged: ${failure.message}');
    }
    return const Ok(null);
  }
}

/// Brings the cloud backup in step with the device's clips: uploads each
/// kept clip not backed up yet, removes each deleted clip once its Undo is
/// over, and each deleted night's. With nobody signed in they wait. One run
/// at a time, for one user; a call during a run makes it go round once more.
/// Fails with the first failure, after trying every clip.
class BackUpClips implements UseCase<void, NoParams> {
  BackUpClips(this._events, this._backup);
  final SoundEventRepository _events;
  final ClipBackupRepository _backup;
  Future<Result<void>>? _running;
  bool _again = false;
  bool _stopping = false;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) {
    if (_running case final running?) {
      _again = true;
      return running;
    }
    return _running = _rounds().whenComplete(() {
      _running = null;
      _stopping = false;
    });
  }

  /// Ends the run under way, its write cut short, for an account whose
  /// backup is held or that is not the device's any more; what was not sent
  /// stays due.
  Future<void> stop() async {
    final running = _running;
    if (running == null) return;
    _stopping = true;
    _backup.cancel();
    await running;
  }

  /// Whether the run for [user] is to end. What is due is due to that
  /// user's backup alone: a clip deleted there may be another account's.
  bool _ended(String user) => _stopping || _backup.user != user;

  static const _cutShort = Err<void>(AuthFailure('The backup was stopped'));

  Future<Result<void>> _rounds() async {
    final user = _backup.user;
    if (user == null) return const Ok(null);
    Result<void> result;
    do {
      _again = false;
      result = await _round(user);
    } while (_again && !_ended(user));
    return result;
  }

  Future<Result<void>> _round(String user) async {
    final due = await _events.backupsDue();
    if (due case Err(:final failure)) return Err(failure);
    Failure? first;
    for (final event in due.valueOrNull!) {
      if (_ended(user)) return _cutShort;
      final done = event.clipDeleted
          ? await _remove(event)
          : await _upload(event, user);
      if (done case Err(:final failure)) first ??= failure;
    }
    return first == null ? const Ok(null) : Err(first);
  }

  Future<Result<void>> _upload(SoundEvent event, String user) async {
    final file = await _events.clipFile(event);
    if (file case Err(:final failure)) return Err(failure);
    if (_ended(user)) return _cutShort;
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
/// clips were not all dropped), then backs up, which removes the backup of
/// those it may have seen. Fails with the first failure, after trying every
/// step.
class SettleClips implements UseCase<void, NoParams> {
  const SettleClips(this._events, this._backUp);
  final SoundEventRepository _events;
  final BackUpClips _backUp;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    final quiet = await _events.deleteKeptQuietClips();
    final purged = await _events.purgeDeletedClips();
    final backedUp = await _backUp();
    return [quiet, purged].firstWhere((r) => !r.isOk, orElse: () => backedUp);
  }
}

/// At launch, once recovery has kept what it could: deletes the sound
/// events of the days without a phone or merged night (a night deleted while its
/// sounds could not be), then backs up, which removes their backup.
/// Their files go with the night's log. It waits for a night being kept,
/// whose sounds are written before the night ([NightSoundsLock]).
class SettleDeletedNightSounds implements UseCase<void, NoParams> {
  const SettleDeletedNightSounds(this._events, this._backUp, this._lock);
  final SoundEventRepository _events;
  final BackUpClips _backUp;
  final NightSoundsLock _lock;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    final settled = await _lock.hold(_events.settleDeletedNights);
    if (settled.isOk) unawaited(_backUp());
    return settled;
  }
}

/// Brings back the kept clips of a night restored from the backup, with
/// their events, unless the day holds sound events already (the night was
/// heard on this device, or a deleted night's wait for their backup's
/// removal). Not those from before its session began: they are of a night it
/// replaced, whose phone has not removed them yet. It waits for a night
/// being kept ([NightSoundsLock]).
class RestoreNightClips implements UseCase<void, Night> {
  const RestoreNightClips(this._events, this._backup, this._lock);
  final SoundEventRepository _events;
  final ClipBackupRepository _backup;
  final NightSoundsLock _lock;

  @override
  Future<Result<void>> call(Night params) async {
    final held = await _events.holdsDay(params.day);
    if (held case Err(:final failure)) return Err(failure);
    if (held.valueOrNull!) return const Ok(null);
    final clips = await _backup.restore(params.day, from: params.session);
    if (clips case Err(:final failure)) return Err(failure);
    if (clips.valueOrNull!.isEmpty) return const Ok(null);
    final kept = await _lock.hold(
      () => _events.keepRestored(params.day, clips.valueOrNull!),
    );
    return kept.map((_) {});
  }
}

/// Forgets the backup of the user before, once a run under way for it has
/// ended ([BackUpClips.stop]): the kept clips go to the new user's backup,
/// and nothing deleted before is removed there.
class ForgetClipBackups implements UseCase<void, NoParams> {
  const ForgetClipBackups(this._events, this._backUp);
  final SoundEventRepository _events;
  final BackUpClips _backUp;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    await _backUp.stop();
    final forgotten = await _events.forgetBackups();
    if (forgotten.isOk) unawaited(_backUp());
    return forgotten;
  }
}

class WatchNightSounds {
  const WatchNightSounds(this._events);
  final SoundEventRepository _events;

  Stream<List<SoundEvent>> call(DateTime day) => _events.watchNight(day);
}

/// The sounds of the night of a day the report asks about
/// ([soundQuestions]), as they change.
class WatchSoundQuestions {
  const WatchSoundQuestions(this._events);
  final SoundEventRepository _events;

  Stream<List<SoundEvent>> call(DateTime day) =>
      _events.watchNight(day).map(soundQuestions);
}

/// Notes the user's answer about a sound: what it was, [SoundKind.noise]
/// for none of the kinds; then backs up its event again, with the label,
/// and logs `sound_label` (never the kind).
class LabelSound
    implements UseCase<void, ({SoundEvent event, SoundKind label})> {
  const LabelSound(this._events, this._backUp, this._analytics);
  final SoundEventRepository _events;
  final BackUpClips _backUp;
  final Analytics _analytics;

  @override
  Future<Result<void>> call(
    ({SoundEvent event, SoundKind label}) params,
  ) async {
    final labelled = await _events.setLabel(params.event, params.label);
    if (labelled.isOk) {
      unawaited(_backUp());
      unawaited(_analytics.soundLabel());
    }
    return labelled;
  }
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

/// The file of a playable clip, to play without its waveform.
class GetClipFile implements UseCase<String, SoundEvent> {
  const GetClipFile(this._events);
  final SoundEventRepository _events;

  @override
  Future<Result<String>> call(SoundEvent params) => _events.clipFile(params);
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
