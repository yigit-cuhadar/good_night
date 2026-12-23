import 'dart:async';

import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../alarm/domain/alarm_entities.dart';
import '../../alarm/domain/alarm_plan.dart';
import '../../alarm/domain/alarm_repository.dart';
import '../../alarm/domain/alarm_usecases.dart';
import '../../analytics/domain/analytics.dart';
import '../../capture/domain/capture_entities.dart';
import '../../capture/domain/capture_usecases.dart';
import '../../capture/domain/night_capture_repository.dart';
import '../../night/domain/night.dart';
import '../../night/domain/night_events.dart';
import '../../night/domain/night_repository.dart';
import '../../night/domain/night_tag.dart';
import '../../night/domain/night_usecases.dart';
import '../../night/domain/scoring_targets_reader.dart';
import '../../sounds/domain/night_sounds_lock.dart';
import '../../sounds/domain/sound_event.dart';
import '../../sounds/domain/sound_groups.dart';
import '../../sounds/domain/sound_usecases.dart';
import '../../soundscape/domain/soundscape_repositories.dart';
import '../../soundscape/domain/soundscape_usecases.dart';
import '../../sun/domain/sun_usecases.dart';
import '../../training/domain/training_usecases.dart';
import 'charging_repository.dart';
import 'ended_night.dart';
import 'replaced_night.dart';
import 'tonight_tags_repository.dart';

/// Tonight's alarm and the tags picked in Night setup.
typedef NightPlan = ({AlarmPlan alarm, Set<NightTag> tags});

/// Starts the night: asks for the microphone first if it was never asked
/// ([CaptureFailureReason.microphoneDenied] when refused), sets tonight's
/// alarm ([SetNightAlarm]; the night does not start when that fails), then
/// starts capture, taking the alarm back if capture fails. Keeps the tags
/// with the session's log, for the night it is kept as; tags that cannot
/// be kept do not hold the night back. Sounds playing already mute its
/// sound cutting until they stop ([HoldNightSoundsWhilePlaying]), which
/// does not hold the night back either.
class StartNight implements UseCase<void, NightPlan> {
  const StartNight(
    this._capture,
    this._setAlarm,
    this._alarm,
    this._tags,
    this._holdSounds,
    this._player,
  );
  final NightCaptureRepository _capture;
  final SetNightAlarm _setAlarm;
  final AlarmRepository _alarm;
  final TonightTagsRepository _tags;
  final HoldNightSoundsWhilePlaying _holdSounds;
  final SoundscapePlayer _player;

  @override
  Future<Result<void>> call(NightPlan params) async {
    final granted = await _capture.requestMicrophone();
    if (granted case Err(:final failure)) return Err(failure);
    if (granted.valueOrNull != true) {
      return const Err(CaptureFailure(CaptureFailureReason.microphoneDenied));
    }
    final alarm = await _setAlarm(params.alarm);
    if (alarm case Err(:final failure)) return Err(failure);
    final started = await _capture.start();
    if (started case Err(:final failure)) {
      if (params.alarm.on) await _alarm.cancel();
      return Err(failure);
    }
    final path = (await _capture.session()).valueOrNull?.logPath;
    final kept = path == null
        ? const Err<void>(NotFoundFailure('No night log'))
        : await _tags.save((log: logName(path), tags: params.tags));
    if (kept case Err(:final failure)) {
      Log.d('tracked night', 'Tags not kept: ${failure.message}');
    }
    if (await _holdSounds() case Err(:final failure)) {
      Log.e('tracked night', 'Sounds not held', failure);
    }
    await _levelSounds(_player, records: true);
    return const Ok(null);
  }
}

/// The sounds' level for a night that [records] or has stopped
/// ([SoundscapePlayer.setNightLevel]); a level not set holds nothing back.
Future<void> _levelSounds(
  SoundscapePlayer player, {
  required bool records,
}) async {
  if (await player.setNightLevel(records) case Err(:final failure)) {
    Log.e('tracked night', 'Sounds not levelled', failure);
  }
}

/// Stops capture by [stop] (the repository's stop or discard) with the
/// sounds back at their mixed level first: iOS gives the audio session
/// back as the stop begins, while the stop itself completes only after the
/// morning pass. A night that does not stop records on, at its level.
Future<Result<void>> _stopCapture(
  SoundscapePlayer player,
  Future<Result<void>> Function() stop,
) async {
  await _levelSounds(player, records: false);
  final stopped = await stop();
  if (stopped is Err) await _levelSounds(player, records: true);
  return stopped;
}

/// The tags picked in Night setup for the night of the log at [path]; none
/// when they were picked for another night or cannot be read.
Future<Set<NightTag>> _tagsOf(TonightTagsRepository tags, String path) async =>
    switch ((await tags.get()).valueOrNull) {
      (:final log, :final tags) when log == logName(path) => tags,
      _ => const {},
    };

/// Whether the alarm's notifications are known to be refused, so the
/// locked phone would show no Snooze or Stop. Unknown, never asked or
/// unsupported is not refused.
class AlarmNotificationsRefused implements UseCase<bool, NoParams> {
  const AlarmNotificationsRefused(this._alarm);
  final AlarmRepository _alarm;

  @override
  Future<Result<bool>> call([NoParams params = const NoParams()]) async =>
      (await _alarm.access()).map((access) => access == AlarmAccess.denied);
}

/// As [AlarmNotificationsRefused], asking for notifications first when
/// they were never asked, which Night setup's Start does; the system's
/// answer is logged.
class AskAlarmNotifications implements UseCase<bool, NoParams> {
  const AskAlarmNotifications(this._alarm, this._analytics);
  final AlarmRepository _alarm;
  final Analytics _analytics;

  @override
  Future<Result<bool>> call([NoParams params = const NoParams()]) async {
    var access = await _alarm.access();
    if (access.valueOrNull == AlarmAccess.notDetermined) {
      access = await _alarm.requestAccess();
      if (access.valueOrNull case final answer?) {
        unawaited(
          _analytics.permissionResult(
            PermissionKind.notifications,
            switch (answer) {
              AlarmAccess.authorized => PermissionResult.allowed,
              AlarmAccess.denied => PermissionResult.refused,
              _ => PermissionResult.unknown,
            },
            PermissionWhere.nightSetup,
          ),
        );
      }
    }
    return access.map((access) => access == AlarmAccess.denied);
  }
}

/// When the running session started, or null when none runs.
class GetNightStart implements UseCase<DateTime?, NoParams> {
  const GetNightStart(this._capture);
  final NightCaptureRepository _capture;

  @override
  Future<Result<DateTime?>> call([NoParams params = const NoParams()]) async =>
      (await _capture.session()).map((s) => s.running ? s.startedAt : null);
}

/// Mutes the night's sound cutting while its alarm rings, so the tone is
/// not kept as a night sound; unmutes it once the alarm is snoozed. The
/// alarm holds the mute as its own holder, apart from the clip player's.
class MuteNightSounds implements UseCase<void, bool> {
  const MuteNightSounds(this._capture);
  final NightCaptureRepository _capture;

  @override
  Future<Result<void>> call(bool params) =>
      _capture.setSoundsMuted(#alarm, params);
}

/// Whether the tracked [night] is held out by its day's [deletion]: a
/// measured night deleted after [night] ended, which [night] was, or was
/// not kept beside. A tracked night that ended before a deleted phone or
/// merged night began came first, so its save failed, and it is not held
/// out.
bool _deletedBeside(Night night, NightDeletion? deletion) => switch (deletion) {
  (:final source, :final at, :final start, end: _) =>
    source != NightSource.manual &&
        !night.end.isAfter(at) &&
        (source == NightSource.health || night.end.isAfter(start)),
  null => false,
};

/// What keeping the tracked [night] writes over the night [existing] its day
/// holds. Of the same sleep, it replaces a manual night, keeping its tags, and
/// merges into a wearable's (merged: the wearable's stages, the phone's
/// sounds, alarm and check-in, the tags of both); in a merged night it takes
/// the place of a shorter session of the phone's. One the wearable has only a
/// piece of ([Night.pieceOf]) stays the phone's, with what the user said of
/// the piece. Of other sleep, the [longerNight] stays, whole. Null, nothing
/// written, when the day's night stays, or when its [deletion] holds [night]
/// out ([_deletedBeside]).
Night? keepOver(
  Night night,
  Night? existing,
  NightDeletion? deletion,
  DateTime now,
) {
  if (existing == null) return _deletedBeside(night, deletion) ? null : night;
  if (!existing.overlapsMostly(night)) {
    return identical(longerNight(existing, night), night) ? night : null;
  }
  return switch (existing.source) {
    NightSource.manual => night.withTags({
      ...existing.tags,
      ...night.tags,
    }, updatedAt: night.updatedAt),
    NightSource.merged when !_outlasts(night, existing.session) => null,
    NightSource.health || NightSource.merged =>
      existing.pieceOf(night)
          ? night.withSaidOf(existing, updatedAt: night.updatedAt)
          : existing.keeping(night, updatedAt: now.toUtc()),
    NightSource.phone => null,
  };
}

/// Whether [night] is longer than the phone's session that began at
/// [before] and ended by its start: a mistaken Start the watch's night
/// covers too.
bool _outlasts(Night night, DateTime? before) =>
    before != null &&
    night.start.isAfter(before) &&
    night.start.difference(before) < night.end.difference(night.start);

/// As [keepOver] for a night recovered at launch, which never replaces a
/// manual night written after it ended: the user's own entry since, over
/// a tombstone that no longer tells whether the log's night was deleted,
/// or after its save failed.
Night? recoverOver(
  Night night,
  Night? existing,
  NightDeletion? deletion,
  DateTime now,
) => switch (existing) {
  Night(source: NightSource.manual, :final updatedAt)
      when updatedAt.isAfter(night.end) =>
    null,
  _ => keepOver(night, existing, deletion, now),
};

/// [keepOver] or [recoverOver].
typedef _KeepRule = Night? Function(
  Night night,
  Night? existing,
  NightDeletion? deletion,
  DateTime now,
);

/// Saves the tracked night of the log at [path], with its day's sun, the
/// tags picked for it and when the app's sounds played, and its sounds by
/// [over]. Sounds that cannot be kept do not hold the night back.
/// The sounds go first: recovery keeps a log again only while its night is not
/// saved. They are written and the night saved under [lock], so the settling of
/// deleted nights' sounds cannot take them in between. What the phone
/// holds of a night it takes the day of goes before them
/// ([DropReplacedNight]), and its segments are held for the training store
/// before keeping its sounds can delete any ([NightTrainingHold]). A night
/// not saved deletes its log with its clips, and its hold; a log that stays
/// is deleted again by the next launch's recovery, which never keeps it
/// ([RecordRecoveredNights]).
/// A night saved is logged by [RecordNightKept], behind.
Future<Result<EndedNight>> _keep(
  NightRepository nights,
  NightCaptureRepository capture,
  KeepNightSounds sounds,
  NightSoundsLock lock,
  SunOfDay sun,
  TonightTagsRepository tags,
  NightPlaysRepository plays,
  NightTrainingHold training,
  DropReplacedNight dropReplaced,
  RecordNightKept recordKept,
  String path,
  AnalysedNight analysed,
  DateTime now,
  _KeepRule over,
) async {
  final log = analysed.log;
  final night = analysed.night
      .withSun(await sunOfNight(sun, analysed.night.day))
      .withTags(await _tagsOf(tags, path), updatedAt: analysed.night.updatedAt)
      .withSoundsPlayed(await soundsPlayedFor(plays, path, analysed.night.end));
  NightSource? before;
  var held = false;
  final kept = await lock.hold<Result<Night?>>(() async {
    switch (await nights.get(night.day)) {
      case Ok(value: final existing):
        if (over(night, existing, null, now) == null) return const Ok(null);
        await dropReplaced.whileKeeping(existing);
      case Err(failure: NotFoundFailure()):
        break;
      case Err(:final failure):
        return Err(failure);
    }
    held = true;
    await training.hold(night.day, path);
    if (await sounds((day: night.day, log: log)) case Err(:final failure)) {
      Log.d('tracked night', 'Sounds not kept: ${failure.message}');
    }
    // Decided again with the write, so an import in between is not lost.
    return nights.upsert(night.day, (existing, deletion) {
      before = sourceBefore(night, existing);
      return over(night, existing, deletion, now);
    });
  });
  if (kept case Ok(value: final written?)) {
    // Logged behind: the night is saved and shown without waiting for it.
    unawaited(
      recordKept((before: before, night: written, heard: _heard(night, log))),
    );
    return Ok(EndedNight(written, saved: true));
  }
  if (held) await training.release(night.day);
  if (kept case Err(:final failure)) return Err(failure);
  if (await capture.deleteLog(path) case Err(:final failure)) {
    Log.d('tracked night', 'Log not deleted: ${failure.message}');
  }
  return Ok(EndedNight(night, saved: false));
}

/// What [night]'s report counts of the sounds in its [log]: the groups
/// its Sounds card lists, and the snoring among them.
NightHeard _heard(Night night, NightLog log) {
  final groups = groupSounds(soundEvents(night.day, log, clips: false));
  return (
    sounds: groups.length,
    snores: groups.where((g) => g.kind == SoundKind.snoring).length,
  );
}

typedef AnalysedNight = ({NightLog log, Night night});

/// The tracked night the log at [path] gives, with the log.
Future<Result<AnalysedNight>> _analyse(
  String path, {
  required NightCaptureRepository capture,
  required ScoringTargetsReader targets,
  required DateTime now,
}) async {
  final log = await capture.readLog(path);
  if (log case Err(:final failure)) return Err(failure);
  final goals = await targets.read();
  if (goals case Err(:final failure)) return Err(failure);
  final night = log.valueOrNull!;
  return Ok((
    log: night,
    night: trackedNight(night, analyseNight(night, goals.valueOrNull!), now),
  ));
}

/// Cancels tonight's alarm, ringing or not, so it cannot ring after the
/// night; what it did, or null when none was set or its status is unknown.
Future<WakeAlarm?> _settleAlarm(AlarmRepository alarm) async {
  final info = (await alarm.status()).valueOrNull;
  await alarm.cancel();
  final at = info?.at;
  if (info == null || info.phase == AlarmPhase.none || at == null) return null;
  return WakeAlarm(
    at: at.toUtc(),
    window: info.window,
    rangAt: info.rangAt?.toUtc(),
    snoozes: info.snoozes,
  );
}

/// Ends the night: silences and cancels its alarm (even when the night
/// cannot be ended), stops capture (which
/// waits for the night's sounds to be classified), analyses its log and
/// keeps the night with what its alarm did, and its sounds.
class EndNight implements UseCase<EndedNight, NoParams> {
  EndNight(
    this._capture,
    this._nights,
    this._targets,
    this._alarm,
    this._sounds,
    this._lock,
    this._sun,
    this._tags,
    this._plays,
    this._training,
    this._dropReplaced,
    this._recordKept,
    this._player, {
    this._now = DateTime.now,
  });

  final NightCaptureRepository _capture;
  final NightRepository _nights;
  final ScoringTargetsReader _targets;
  final AlarmRepository _alarm;
  final KeepNightSounds _sounds;
  final NightSoundsLock _lock;
  final SunOfDay _sun;
  final TonightTagsRepository _tags;
  final NightPlaysRepository _plays;
  final NightTrainingHold _training;
  final DropReplacedNight _dropReplaced;
  final RecordNightKept _recordKept;
  final SoundscapePlayer _player;
  final DateTime Function() _now;

  @override
  Future<Result<EndedNight>> call([NoParams params = const NoParams()]) async {
    // First, whatever follows: the alarm must not ring on behind check-in.
    final alarm = await _settleAlarm(_alarm);
    final session = await _capture.session();
    if (session case Err(:final failure)) return Err(failure);
    final path = session.valueOrNull!.logPath;
    if (path == null) return const Err(NotFoundFailure('No night to end'));
    final stopped = await _stopCapture(_player, _capture.stop);
    if (stopped case Err(:final failure)) return Err(failure);
    final night = await _analyse(
      path,
      capture: _capture,
      targets: _targets,
      now: _now(),
    );
    return switch (night) {
      Ok(value: (:final log, :final night)) => _keep(
        _nights,
        _capture,
        _sounds,
        _lock,
        _sun,
        _tags,
        _plays,
        _training,
        _dropReplaced,
        _recordKept,
        path,
        (log: log, night: night.withAlarm(alarm)),
        _now(),
        keepOver,
      ),
      Err(:final failure) => Err(failure),
    };
  }
}

/// What became of a night [ended]: kept, not kept or failed.
NightEndResult nightEndResult(Result<EndedNight> ended) => switch (ended) {
  Ok(value: EndedNight(saved: true)) => NightEndResult.kept,
  Ok() => NightEndResult.notKept,
  Err() => NightEndResult.failed,
};

/// Cancels the night's alarm, then stops the night and deletes its log
/// and sounds ([NightCaptureRepository.discard]). The night is discarded
/// from before capture stops, so an app ended while it stops does not keep
/// it at the next launch ([RecordRecoveredNights]). A failure leaves the
/// night recording, its alarm cancelled already.
class DiscardNight implements UseCase<void, NoParams> {
  const DiscardNight(this._capture, this._alarm, this._player);
  final NightCaptureRepository _capture;
  final AlarmRepository _alarm;
  final SoundscapePlayer _player;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    await _alarm.cancel();
    return _stopCapture(_player, _capture.discard);
  }
}

/// Keeps the nights whose logs have no kept night: the logs a killed app
/// left open, which it ends first (a discarded night's log is deleted
/// then, [NightCaptureRepository.recover]), and the ended logs of the last
/// [recent] whose night was never kept (the app died between stopping and
/// saving, or saving failed). Each is kept by the same rule as a night
/// ended in the app; the nights saved are returned. A log that cannot be
/// read is skipped. The logs of deleted nights are deleted first
/// ([PurgeDeletedNightLogs]) and never kept again, even when one stays.
/// Nor is a log that ended before its day's tracked or Health night was
/// deleted: it is that night's, or one not kept beside it whose log
/// could not be deleted, and it is deleted now; a night that ended after
/// the deletion, or before a deleted tracked night began, is kept as
/// usual. A manual night written after a log ended stays and the log is
/// deleted ([recoverOver]). Once the nights are kept, the sounds deleted nights left go
/// ([SettleDeletedNightSounds]); before, a night being kept would lose
/// its own.
class RecordRecoveredNights implements UseCase<List<EndedNight>, NoParams> {
  RecordRecoveredNights(
    this._capture,
    this._nights,
    this._targets,
    this._sounds,
    this._lock,
    this._purgeLogs,
    this._settleSounds,
    this._sun,
    this._tags,
    this._plays,
    this._training,
    this._dropReplaced,
    this._recordKept,
    this._analytics, {
    this._now = DateTime.now,
  });

  static const recent = Duration(days: 3);

  final NightCaptureRepository _capture;
  final NightRepository _nights;
  final ScoringTargetsReader _targets;
  final KeepNightSounds _sounds;
  final NightSoundsLock _lock;
  final PurgeDeletedNightLogs _purgeLogs;
  final SettleDeletedNightSounds _settleSounds;
  final SunOfDay _sun;
  final TonightTagsRepository _tags;
  final NightPlaysRepository _plays;
  final NightTrainingHold _training;
  final DropReplacedNight _dropReplaced;
  final RecordNightKept _recordKept;
  final Analytics _analytics;
  final DateTime Function() _now;

  @override
  Future<Result<List<EndedNight>>> call([
    NoParams params = const NoParams(),
  ]) async {
    final recovered = await _capture.recover();
    if (recovered case Err(:final failure)) return Err(failure);
    final deleted = await _purgeLogs();
    if (deleted case Err(:final failure)) return Err(failure);
    final logs = await _capture.logs();
    if (logs case Err(:final failure)) return Err(failure);
    final since = _now().subtract(recent);
    final killed = recovered.valueOrNull!.toSet();
    final paths = {
      ...killed,
      for (final log in logs.valueOrNull!)
        if (log.end != NightLogEnd.open &&
            (log.startedAt?.isAfter(since) ?? false))
          log.path,
    }.difference(deleted.valueOrNull!.toSet());
    final kept = <EndedNight>[];
    for (final path in paths) {
      final night = await _record(path);
      switch (night) {
        case Ok(value: final ended?) when ended.saved:
          kept.add(ended);
          unawaited(
            _analytics.nightRecovered(
              killed.contains(path)
                  ? RecoveredKind.killed
                  : RecoveredKind.unsaved,
            ),
          );
        case Ok():
          break;
        case Err(:final failure):
          Log.d('tracked night', 'Skipped $path: ${failure.message}');
      }
    }
    if (await _settleSounds() case Err(:final failure)) {
      Log.d('tracked night', 'Sounds not settled: ${failure.message}');
    }
    return Ok(kept);
  }

  /// Null when the log's night is kept already or was deleted.
  Future<Result<EndedNight?>> _record(String path) async {
    final analysed = await _analyse(
      path,
      capture: _capture,
      targets: _targets,
      now: _now(),
    );
    if (analysed case Err(:final failure)) return Err(failure);
    final night = analysed.valueOrNull!.night;
    // Kept already: as a phone night, or merged into a wearable's, on the
    // day of its last sleep (today's rule), of its Stop (before the last
    // sleep, or an earlier analysis's, filed it) or the Stop's date (before
    // evening wakes moved to the next day).
    final stop = night.end.add(night.endOffset);
    for (final day in {
      night.day,
      nightDay(stop),
      DateTime.utc(stop.year, stop.month, stop.day),
    }) {
      if (await _nights.get(day) case Ok(:final value)
          when value.source == NightSource.phone &&
                  value.start == night.start ||
              value.source == NightSource.merged &&
                  value.phoneStart == night.start) {
        return const Ok(null);
      }
    }
    final deletion = await _nights.deletion(night.day);
    if (deletion case Err(:final failure)) return Err(failure);
    if (_deletedBeside(night, deletion.valueOrNull)) {
      return (await _capture.deleteLog(path)).map((_) => null);
    }
    return _keep(
      _nights,
      _capture,
      _sounds,
      _lock,
      _sun,
      _tags,
      _plays,
      _training,
      _dropReplaced,
      _recordKept,
      path,
      analysed.valueOrNull!,
      _now(),
      recoverOver,
    );
  }
}

/// At launch, after the alarm was stopped from its notification, or found
/// stopped because the app was not running at its time or while it rang
/// (with or without a rang-at, which the night keeps): ends that night
/// (the running session, or the log a killed app left open), keeps it with
/// what its alarm did and gives the day of its night to check in on. Null when the alarm was not stopped or
/// that night is checked in already. The alarm is cancelled once its night
/// is kept, so the next launch does not route again.
class CheckInAfterAlarm implements UseCase<DateTime?, NoParams> {
  const CheckInAfterAlarm(
    this._alarm,
    this._capture,
    this._nights,
    this._endNight,
    this._recover,
    this._analytics,
  );

  final AlarmRepository _alarm;
  final NightCaptureRepository _capture;
  final NightRepository _nights;
  final EndNight _endNight;
  final RecordRecoveredNights _recover;
  final Analytics _analytics;

  @override
  Future<Result<DateTime?>> call([NoParams params = const NoParams()]) async {
    final status = await _alarm.status();
    if (status case Err(:final failure)) return Err(failure);
    final at = status.valueOrNull!.at;
    if (status.valueOrNull!.phase != AlarmPhase.stopped || at == null) {
      return const Ok(null);
    }
    final session = await _capture.session();
    if (session case Err(:final failure)) return Err(failure);
    final DateTime day;
    if (session.valueOrNull!.running) {
      final ended = await _endNight();
      unawaited(
        _analytics.nightEnd(
          NightEndHow.endedAway,
          nightEndResult(ended),
          snoozes: status.valueOrNull!.snoozes,
        ),
      );
      if (ended case Err(:final failure)) return Err(failure);
      day = ended.valueOrNull!.night.day;
    } else {
      final recovered = await _recover();
      if (recovered case Err(:final failure)) return Err(failure);
      final kept = [...recovered.valueOrNull!.map((e) => e.night)]
        ..sort((a, b) => b.end.compareTo(a.end));
      day = kept.firstOrNull?.day ?? nightDay(at.toLocal());
      final alarm = await _settleAlarm(_alarm);
      await _nights.upsert(
        day,
        (night, _) =>
            night != null &&
                (night.source == NightSource.phone ||
                    night.source == NightSource.merged) &&
                night.alarm == null
            ? night.withAlarm(alarm)
            : null,
      );
    }
    final night = (await _nights.get(day)).valueOrNull;
    return Ok(night != null && night.mood == null ? day : null);
  }
}

/// Smart wake, checked about once a minute while the night runs: rings
/// the night's alarm now when it has a window, [now] is inside it and the
/// night's latest minutes are light sleep or awake (forge_sleep's
/// [smartWakeNow], which judges a low-signal night by its moves). Never
/// after the set time: the alarm rings then by itself. Whether it
/// rang.
class SmartWake implements UseCase<bool, NoParams> {
  SmartWake(this._capture, this._alarm, {this._now = DateTime.now});

  final NightCaptureRepository _capture;
  final AlarmRepository _alarm;
  final DateTime Function() _now;

  @override
  Future<Result<bool>> call([NoParams params = const NoParams()]) async {
    final status = await _alarm.status();
    if (status case Err(:final failure)) return Err(failure);
    final alarm = status.valueOrNull!;
    final (at, window) = (alarm.at, alarm.window);
    final now = _now();
    if (alarm.phase != AlarmPhase.scheduled ||
        at == null ||
        window == null ||
        now.isBefore(at.subtract(window)) ||
        !now.isBefore(at)) {
      return const Ok(false);
    }
    final session = await _capture.session();
    if (session case Err(:final failure)) return Err(failure);
    final path = session.valueOrNull!.logPath;
    if (path == null) return const Ok(false);
    final log = await _capture.readLog(path);
    if (log case Err(:final failure)) return Err(failure);
    if (!smartWakeNow(
      log.valueOrNull!,
      now: now,
      alarmAt: at,
      window: window,
    )) {
      return const Ok(false);
    }
    return (await _alarm.ringNow()).map((_) => true);
  }
}

typedef CheckIn = ({DateTime day, int mood, String? note});

/// Keeps the morning check-in on the night of a day.
class CheckInNight implements UseCase<Night, CheckIn> {
  CheckInNight(this._nights, {this._now = DateTime.now});

  final NightRepository _nights;
  final DateTime Function() _now;

  @override
  Future<Result<Night>> call(CheckIn params) async {
    final checkedIn = await _nights.upsert(
      params.day,
      (night, _) => night?.withCheckIn(
        mood: params.mood,
        note: params.note,
        updatedAt: _now().toUtc(),
      ),
    );
    return switch (checkedIn) {
      Ok(value: final night?) => Ok(night),
      Ok() => const Err(NotFoundFailure('No night on this day')),
      Err(:final failure) => Err(failure),
    };
  }
}

/// Notes that the report of a day's night has replayed it once.
class MarkReportSeen implements UseCase<void, DateTime> {
  const MarkReportSeen(this._nights);
  final NightRepository _nights;

  @override
  Future<Result<void>> call(DateTime params) async {
    final seen = await _nights.upsert(
      params,
      (night, _) => night?.withReportSeen(),
    );
    return switch (seen) {
      Ok(value: _?) => const Ok(null),
      Ok() => const Err(NotFoundFailure('No night on this day')),
      Err(:final failure) => Err(failure),
    };
  }
}

/// The nights from a day on, newest first.
class WatchNightsSince {
  const WatchNightsSince(this._nights);
  final NightRepository _nights;

  Stream<List<Night>> call(DateTime day) => _nights.watchSince(day);
}

class WatchCharging {
  const WatchCharging(this._charging);
  final ChargingRepository _charging;

  Stream<bool> call() => _charging.watch();
}
