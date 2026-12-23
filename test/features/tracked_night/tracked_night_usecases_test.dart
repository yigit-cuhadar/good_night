import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';
import 'package:drift/native.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/night/data/drift_night_repository.dart';
import 'package:good_night/features/alarm/domain/alarm_entities.dart';
import 'package:good_night/features/alarm/domain/alarm_plan.dart';
import 'package:good_night/features/alarm/domain/alarm_repository.dart';
import 'package:good_night/features/alarm/domain/alarm_settings.dart';
import 'package:good_night/features/alarm/domain/alarm_settings_repository.dart';
import 'package:good_night/features/alarm/domain/alarm_usecases.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:good_night/features/capture/domain/capture_usecases.dart';
import 'package:good_night/features/capture/domain/night_capture_repository.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_repository.dart';
import 'package:good_night/features/night/domain/night_tag.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/sounds/domain/night_sounds_lock.dart';
import 'package:good_night/features/sounds/domain/sound_repositories.dart';
import 'package:good_night/features/sounds/domain/sound_usecases.dart';
import 'package:good_night/features/soundscape/domain/soundscape_usecases.dart';
import 'package:good_night/features/tracked_night/domain/ended_night.dart';
import 'package:good_night/features/tracked_night/domain/replaced_night.dart';
import 'package:good_night/features/tracked_night/domain/tonight_tags_repository.dart';
import 'package:good_night/features/tracked_night/domain/tracked_night_usecases.dart';
import 'package:good_night/features/training/domain/training_usecases.dart';
import 'package:mocktail/mocktail.dart';

import '../analytics/recording_telemetry.dart';
import '../night/night_fixtures.dart';
import '../sun/sun_fakes.dart';
import '../soundscape/fakes.dart';
import 'night_logs.dart';

import 'package:good_night/features/night/domain/scoring_targets_reader.dart';

class _MockCapture extends Mock implements NightCaptureRepository {}

class _MockNights extends Mock implements NightRepository {}

class _MockTargets extends Mock implements ScoringTargetsReader {}

class _MockAlarm extends Mock implements AlarmRepository {}

class _MockAlarmSettings extends Mock implements AlarmSettingsRepository {}

class _MockHoldSounds extends Mock implements HoldNightSoundsWhilePlaying {}

class _MockSetAlarm extends Mock implements SetNightAlarm {}

class _MockEndNight extends Mock implements EndNight {}

class _MockRecover extends Mock implements RecordRecoveredNights {}

class _MockKeepSounds extends Mock implements KeepNightSounds {}

class _MockSettleSounds extends Mock implements SettleDeletedNightSounds {}

class _MockEvents extends Mock implements SoundEventRepository {}

class _MockBackUp extends Mock implements BackUpClips {}

class _MockTrainingHold extends Mock implements NightTrainingHold {}

class _MockDropReplaced extends Mock implements DropReplacedNight {}

class _MockRecordNightKept extends Mock implements RecordNightKept {}

/// Tonight's tags in memory.
class _TonightTags implements TonightTagsRepository {
  TonightTags? kept;

  @override
  Future<Result<TonightTags?>> get() async => Ok(kept);

  @override
  Future<Result<void>> save(TonightTags tags) async {
    kept = tags;
    return const Ok(null);
  }
}

void main() {
  late _MockCapture capture;
  late _MockNights nights;
  late _MockTargets targets;
  late _MockAlarm alarm;
  late _MockKeepSounds sounds;
  late _MockSettleSounds settleSounds;
  late NightSoundsLock lock;
  late MockSunOfDay sun;
  late _TonightTags tonightTags;
  late FakeNightPlays plays;
  late FakePlayer player;
  late _MockTrainingHold training;
  late _MockDropReplaced dropReplaced;
  late _MockRecordNightKept recordKept;
  late RecordingTelemetry telemetry;

  /// The one night logged as kept since the last check.
  KeptNight keptOnce() =>
      verify(() => recordKept(captureAny())).captured.single as KeptNight;
  final now = DateTime.utc(2026, 12, 6, 7, 30);
  final day = DateTime.utc(2026, 12, 6);
  const path = '/nights/night-20261205-230000.jsonl';
  const running = CaptureSession(running: true, logPath: path);

  setUpAll(() {
    registerFallbackValue(manualNight(DateTime.utc(2026)));
    registerFallbackValue(DateTime.utc(2026));
    registerFallbackValue(const AlarmPlan(wake: 0));
    registerFallbackValue(
      AlarmRequest(at: DateTime(2026), snooze: Duration.zero),
    );
    registerFallbackValue((day: DateTime.utc(2026), log: nightLog()));
    registerFallbackValue(nightLog());
    registerFallbackValue((Night? night, NightDeletion? _) => night);
    registerFallbackValue((before: null, night: manualNight(day), heard: null));
  });

  setUp(() {
    capture = _MockCapture();
    nights = _MockNights();
    targets = _MockTargets();
    alarm = _MockAlarm();
    sounds = _MockKeepSounds();
    when(() => sounds(any())).thenAnswer((_) async => const Ok(null));
    settleSounds = _MockSettleSounds();
    lock = NightSoundsLock();
    tonightTags = _TonightTags();
    plays = FakeNightPlays();
    player = FakePlayer();
    training = _MockTrainingHold();
    when(() => training.hold(any(), any())).thenAnswer((_) async {});
    when(() => training.release(any())).thenAnswer((_) async {});
    dropReplaced = _MockDropReplaced();
    when(() => dropReplaced.whileKeeping(any())).thenAnswer((_) async {});
    recordKept = _MockRecordNightKept();
    when(() => recordKept(any())).thenAnswer((_) async {});
    telemetry = RecordingTelemetry();
    when(() => settleSounds()).thenAnswer((_) async => const Ok(null));
    when(() => capture.deleteLog(any()))
        .thenAnswer((_) async => const Ok(null));
    sun = noSun();
    when(() => alarm.status())
        .thenAnswer((_) async => const Ok(AlarmInfo.none));
    when(() => alarm.cancel()).thenAnswer((_) async => const Ok(null));
    when(() => targets.read()).thenAnswer((_) async => const Ok(scoredTargets));
    when(() => nights.save(any())).thenAnswer((_) async => const Ok(null));
    when(() => nights.deletion(any())).thenAnswer((_) async => const Ok(null));
    // The change over what the day holds, written through save.
    when(() => nights.upsert(any(), any())).thenAnswer((call) async {
      final [
        day as DateTime,
        change as Night? Function(Night?, NightDeletion?),
      ] = call.positionalArguments;
      final existing = (await nights.get(day)).valueOrNull;
      final night = change(
        existing,
        existing == null ? (await nights.deletion(day)).valueOrNull : null,
      );
      if (night == null) return const Ok(null);
      return (await nights.save(night)).map((_) => night);
    });
    when(() => capture.session()).thenAnswer((_) async => const Ok(running));
    when(() => capture.stop()).thenAnswer((_) async => const Ok(null));
  });

  void dayHolds(Night? night) => when(() => nights.get(any())).thenAnswer(
    (_) async => night == null ? const Err(NotFoundFailure('none')) : Ok(night),
  );

  group('alarm notifications', () {
    void access(AlarmAccess value) =>
        when(() => alarm.access()).thenAnswer((_) async => Ok(value));

    test('only a denial reads as refused', () async {
      for (final value in AlarmAccess.values) {
        access(value);
        expect(
          (await AlarmNotificationsRefused(alarm)()).valueOrNull,
          value == AlarmAccess.denied,
        );
      }
      verifyNever(() => alarm.requestAccess());
    });

    test('asks when never asked, and answers the reply', () async {
      access(AlarmAccess.notDetermined);
      when(() => alarm.requestAccess())
          .thenAnswer((_) async => const Ok(AlarmAccess.denied));
      expect(
        (await AskAlarmNotifications(
          alarm,
          Analytics(telemetry),
        )()).valueOrNull,
        isTrue,
      );
      verify(() => alarm.requestAccess()).called(1);
      expect(telemetry.of('permission_result'), [
        {
          'permission': 'notifications',
          'result': 'refused',
          'where': 'night_setup',
        },
      ]);
    });

    test('does not ask again once answered', () async {
      access(AlarmAccess.authorized);
      expect(
        (await AskAlarmNotifications(
          alarm,
          Analytics(telemetry),
        )()).valueOrNull,
        isFalse,
      );
      verifyNever(() => alarm.requestAccess());
    });
  });

  group('StartNight', () {
    late _MockSetAlarm setAlarm;
    late _MockHoldSounds holdSounds;
    const plan = AlarmPlan(wake: 7 * 60, window: Duration(minutes: 30));

    setUp(() {
      setAlarm = _MockSetAlarm();
      holdSounds = _MockHoldSounds();
      when(() => holdSounds()).thenAnswer((_) async => const Ok(null));
      when(() => setAlarm(any())).thenAnswer((_) async => const Ok(null));
      when(() => capture.requestMicrophone())
          .thenAnswer((_) async => const Ok(true));
      when(() => capture.start()).thenAnswer((_) async => const Ok(null));
    });

    StartNight startNight() =>
        StartNight(capture, setAlarm, alarm, tonightTags, holdSounds, player);

    test('sets the alarm, then starts capture', () async {
      expect((await startNight()((alarm: plan, tags: {}))).isOk, isTrue);
      verifyInOrder([() => setAlarm(plan), () => capture.start()]);
      verifyNever(() => alarm.cancel());
    });

    group('with the alarm of a night cut off still set', () {
      // Started again at 03:05.
      setUp(() {
        final settings = _MockAlarmSettings();
        when(() => settings.get())
            .thenAnswer((_) async => const Ok(AlarmSettings()));
        when(() => alarm.access())
            .thenAnswer((_) async => const Ok(AlarmAccess.authorized));
        when(() => alarm.schedule(any()))
            .thenAnswer((_) async => const Ok(null));
        final set = SetNightAlarm(
          alarm,
          settings,
          now: () => DateTime(2026, 12, 6, 3, 5),
        );
        when(() => setAlarm(any())).thenAnswer(
          (call) => set(call.positionalArguments.single as AlarmPlan),
        );
      });

      test("this night's takes its place", () async {
        expect((await startNight()((alarm: plan, tags: {}))).isOk, isTrue);
        final request =
            verify(() => alarm.schedule(captureAny())).captured.single
                as AlarmRequest;
        expect(request.at, DateTime(2026, 12, 6, 7));
        verifyNever(() => alarm.cancel());
      });

      test('switched off, it is cancelled before the night starts', () async {
        final off = plan.copyWith(on: false);
        expect((await startNight()((alarm: off, tags: {}))).isOk, isTrue);
        verifyInOrder([() => alarm.cancel(), () => capture.start()]);
        verifyNever(() => alarm.schedule(any()));
      });
    });

    test('then holds sound cutting for sounds playing already', () async {
      when(() => holdSounds())
          .thenAnswer((_) async => const Err(UnknownFailure('x')));
      expect((await startNight()((alarm: plan, tags: {}))).isOk, isTrue);
      verifyInOrder([() => capture.start(), () => holdSounds()]);
    });

    test('a night that does not start holds nothing', () async {
      when(() => capture.start())
          .thenAnswer((_) async => const Err(UnknownFailure('audio')));
      await startNight()((alarm: plan, tags: {}));
      verifyNever(() => holdSounds());
      expect(player.calls, isEmpty);
    });

    test('plays the sounds at the night\'s level, set or not', () async {
      player.result = const Err(UnknownFailure('x'));
      expect((await startNight()((alarm: plan, tags: {}))).isOk, isTrue);
      expect(player.calls, ['setNightLevel true']);
    });

    test("keeps the tags with the session's log name", () async {
      when(() => capture.session()).thenAnswer((_) async => const Ok(running));
      await startNight()((alarm: plan, tags: {NightTag.alcohol}));
      expect(tonightTags.kept?.log, 'night-20261205-230000.jsonl');
      expect(tonightTags.kept?.tags, {NightTag.alcohol});
    });

    test('tags that cannot be kept do not hold the night back', () async {
      when(() => capture.session())
          .thenAnswer((_) async => const Err(UnknownFailure('status')));
      expect(
        (await startNight()((alarm: plan, tags: {NightTag.nap}))).isOk,
        isTrue,
      );
      expect(tonightTags.kept, isNull);
    });

    test('a refused microphone does not start', () async {
      when(() => capture.requestMicrophone())
          .thenAnswer((_) async => const Ok(false));
      final failure = (await startNight()((alarm: plan, tags: {})))
          .failureOrNull;
      expect(
        failure,
        isA<CaptureFailure>().having(
          (f) => f.reason,
          'reason',
          CaptureFailureReason.microphoneDenied,
        ),
      );
      verifyNever(() => setAlarm(any()));
      verifyNever(() => capture.start());
    });

    test('an alarm that cannot be set does not start', () async {
      const refused = AlarmFailure(AlarmFailureReason.unsupported);
      when(() => setAlarm(any())).thenAnswer((_) async => const Err(refused));
      expect(
        (await startNight()((alarm: plan, tags: {}))).failureOrNull,
        refused,
      );
      verifyNever(() => capture.start());
    });

    test('a capture that fails takes the alarm back', () async {
      when(() => capture.start())
          .thenAnswer((_) async => const Err(UnknownFailure('audio')));
      expect(
        (await startNight()((alarm: plan, tags: {}))).failureOrNull,
        isA<UnknownFailure>(),
      );
      verify(() => alarm.cancel()).called(1);
    });

    test('with the alarm off, a failed capture cancels nothing more', () async {
      when(() => capture.start())
          .thenAnswer((_) async => const Err(UnknownFailure('audio')));
      await startNight()((alarm: plan.copyWith(on: false), tags: {}));
      verify(() => setAlarm(plan.copyWith(on: false))).called(1);
      verifyNever(() => alarm.cancel());
    });
  });

  test('GetNightStart is the running session start, else null', () async {
    final at = DateTime(2026, 12, 5, 23);
    when(
      () => capture.session(),
    ).thenAnswer((_) async => Ok(CaptureSession(running: true, startedAt: at)));
    expect((await GetNightStart(capture)()).valueOrNull, at);
    when(() => capture.session()).thenAnswer(
      (_) async => Ok(CaptureSession(running: false, startedAt: at)),
    );
    expect((await GetNightStart(capture)()).valueOrNull, isNull);
  });

  test('MuteNightSounds mutes and unmutes capture as the alarm', () async {
    when(() => capture.setSoundsMuted(any(), any()))
        .thenAnswer((_) async => const Ok(null));
    expect((await MuteNightSounds(capture)(true)).isOk, isTrue);
    await MuteNightSounds(capture)(false);
    verifyInOrder([
      () => capture.setSoundsMuted(#alarm, true),
      () => capture.setSoundsMuted(#alarm, false),
    ]);
  });

  group('EndNight', () {
    EndNight endNight() => EndNight(
      capture,
      nights,
      targets,
      alarm,
      sounds,
      lock,
      sun,
      tonightTags,
      plays,
      training,
      dropReplaced,
      recordKept,
      player,
      now: () => now,
    );

    test('holds the segments for training before keeping the sounds, '
        'which can delete them', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(null);
      expect((await endNight()()).valueOrNull!.saved, isTrue);
      verifyInOrder([() => training.hold(day, path), () => sounds(any())]);
      verifyNever(() => training.release(any()));
    });

    test(
      'a night not kept at its write takes its training hold back',
      () async {
        when(() => capture.readLog(path))
            .thenAnswer((_) async => Ok(nightLog()));
        dayHolds(null);
        when(() => nights.deletion(any())).thenAnswer(
          (_) async => Ok((
            source: NightSource.health,
            at: DateTime.utc(2026, 12, 6, 9),
            start: DateTime.utc(2026, 12, 5, 23),
            end: DateTime.utc(2026, 12, 6, 7),
          )),
        );
        expect((await endNight()()).valueOrNull!.saved, isFalse);
        verify(() => training.release(day)).called(1);
      },
    );

    test('keeps the night with the tags picked for its log', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(null);
      tonightTags.kept = (
        log: 'night-20261205-230000.jsonl',
        tags: {NightTag.stress},
      );
      expect((await endNight()()).valueOrNull!.night.tags, {NightTag.stress});
    });

    test('keeps when sounds played for its log, cut to the night', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(null);
      plays.kept = (
        log: 'night-20261205-230000.jsonl',
        spans: [
          (
            from: DateTime.utc(2026, 12, 5, 22, 50),
            to: DateTime.utc(2026, 12, 5, 23, 40),
          ),
          (from: DateTime.utc(2026, 12, 6, 6, 30), to: null),
        ],
      );
      expect((await endNight()()).valueOrNull!.night.soundsPlayed, [
        (
          from: DateTime.utc(2026, 12, 5, 23),
          to: DateTime.utc(2026, 12, 5, 23, 40),
        ),
        (
          from: DateTime.utc(2026, 12, 6, 6, 30),
          to: DateTime.utc(2026, 12, 6, 7),
        ),
      ]);
    });

    test("does not take another night's sounds played", () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(null);
      plays.kept = (
        log: 'night-older.jsonl',
        spans: [(from: DateTime.utc(2026, 12, 5, 23), to: null)],
      );
      expect((await endNight()()).valueOrNull!.night.soundsPlayed, isEmpty);
    });

    test("does not take another night's tags", () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(null);
      tonightTags.kept = (log: 'night-older.jsonl', tags: {NightTag.stress});
      expect((await endNight()()).valueOrNull!.night.tags, isEmpty);
    });

    test('keeps the tags of the manual night it replaces', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(manualNight(day).withTags({NightTag.nap}, updatedAt: now));
      tonightTags.kept = (
        log: 'night-20261205-230000.jsonl',
        tags: {NightTag.stress},
      );
      expect((await endNight()()).valueOrNull!.night.tags, {
        NightTag.nap,
        NightTag.stress,
      });
    });

    test('keeps the night with its day\'s sunrise and sunset', () async {
      sun = sunAt(lisbon);
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(null);
      final ended = (await endNight()()).valueOrNull!;
      final today = (await sun(day)).valueOrNull!;
      expect(ended.night.sunrise, today.sunrise);
      expect(ended.night.sunset, today.sunset);
      verify(() => nights.save(ended.night)).called(1);
    });

    test('stops, analyses and keeps the night on a free day', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(null);
      final ended = (await endNight()()).valueOrNull!;
      expect(ended.saved, isTrue);
      expect(ended.night.day, day);
      expect(ended.night.source, NightSource.phone);
      expect(ended.night.interrupted, isFalse);
      expect(ended.night.lowSignal, isFalse);
      expect(ended.night.scored, isTrue);
      expect(ended.night.updatedAt, now);
      verifyInOrder([() => capture.stop(), () => capture.readLog(path)]);
      verify(() => nights.save(ended.night)).called(1);
      expect(player.calls, ['setNightLevel false']);
    });

    test('keeps its sounds and their summary with the night', () async {
      final log = nightLog(
        events: [
          soundLine('snoring', seconds: 15),
          soundLine('snoring', at: 4000, seconds: 14),
          soundLine('cough', at: 5000, seconds: 3),
          soundLine('speech', at: 6000),
          soundLine('noise', at: 7000),
        ],
      );
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(log));
      dayHolds(null);
      final ended = (await endNight()()).valueOrNull!;
      expect(
        ended.night.sounds,
        const SoundSummary(
          snoringMinutes: 1,
          coughs: 1,
          talking: 1,
          meanNoise: -60,
        ),
      );
      verifyInOrder([
        () => sounds((day: day, log: log)),
        () => nights.save(ended.night),
      ]);
    });

    test('the settling of deleted nights\' sounds waits until the night is '
        'saved after its sounds', () async {
      final events = _MockEvents();
      final backUp = _MockBackUp();
      when(() => events.settleDeletedNights())
          .thenAnswer((_) async => const Ok(null));
      when(() => backUp()).thenAnswer((_) async => const Ok(null));
      final save = Completer<Result<void>>();
      when(() => nights.save(any())).thenAnswer((_) => save.future);
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(null);

      final ending = endNight()();
      await pumpEventQueue();
      verify(() => sounds(any())).called(1);
      final settling = SettleDeletedNightSounds(events, backUp, lock)();
      await pumpEventQueue();
      verifyNever(() => events.settleDeletedNights());

      save.complete(const Ok(null));
      expect((await ending).valueOrNull!.saved, isTrue);
      expect((await settling).isOk, isTrue);
      verify(() => events.settleDeletedNights()).called(1);
    });

    test('a night whose sounds cannot be kept is kept', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      when(() => sounds(any()))
          .thenAnswer((_) async => const Err(UnknownFailure('disk')));
      dayHolds(null);
      expect((await endNight()()).valueOrNull!.saved, isTrue);
      verify(() => nights.save(any())).called(1);
      verifyNever(() => capture.deleteLog(any()));
    });

    test('keeps what the alarm did and cancels it first', () async {
      final at = DateTime(2026, 12, 6, 7);
      when(() => alarm.status()).thenAnswer(
        (_) async => Ok(
          AlarmInfo(
            phase: AlarmPhase.alerting,
            at: at,
            window: const Duration(minutes: 20),
            rangAt: DateTime(2026, 12, 6, 6, 48),
            snoozes: 1,
          ),
        ),
      );
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(null);
      final night = (await endNight()()).valueOrNull!.night;
      expect(
        night.alarm,
        WakeAlarm(
          at: at.toUtc(),
          window: const Duration(minutes: 20),
          rangAt: DateTime(2026, 12, 6, 6, 48).toUtc(),
          snoozes: 1,
        ),
      );
      verifyInOrder([
        () => alarm.status(),
        () => alarm.cancel(),
        () => capture.session(),
        () => capture.stop(),
      ]);
    });

    test('a night without an alarm keeps none', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(null);
      expect((await endNight()()).valueOrNull!.night.alarm, isNull);
      verify(() => alarm.cancel()).called(1);
    });

    test('an unreadable alarm is still cancelled', () async {
      when(() => alarm.status())
          .thenAnswer((_) async => const Err(UnknownFailure('x')));
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(null);
      expect((await endNight()()).valueOrNull!.night.alarm, isNull);
      verify(() => alarm.cancel()).called(1);
    });

    test('replaces a manual night of the same day', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(manualNight(day));
      expect((await endNight()()).valueOrNull!.saved, isTrue);
      verify(() => nights.save(any())).called(1);
    });

    test('keeps the night the day has over one of the same sleep and is not '
        'saved, deleting its log and clips so that nothing keeps it '
        'later', () async {
      final log = nightLog(events: [soundLine('snoring', clip: 'a.m4a')]);
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(log));
      dayHolds(phoneNight());
      final ended = (await endNight()()).valueOrNull!;
      expect(ended.saved, isFalse);
      verifyNever(() => nights.save(any()));
      verifyNever(() => sounds(any()));
      verifyNever(() => training.hold(any(), any()));
      // What waits is the kept night's.
      verifyNever(() => training.release(any()));
      verifyNever(() => dropReplaced.whileKeeping(any()));
      verify(() => capture.deleteLog(path)).called(1);
    });

    /// A phone night of [day] from [from], [length] long.
    Night other(
      DateTime from,
      Duration length, {
      Set<NightTag> tags = const {},
      bool interrupted = false,
    }) {
      final manual = manualNight(day);
      return Night(
        day: day,
        start: from,
        startOffset: Duration.zero,
        end: from.add(length),
        endOffset: Duration.zero,
        source: NightSource.phone,
        minutesAsleep: length.inMinutes,
        score: manual.score,
        scoreVersion: manual.scoreVersion,
        interrupted: interrupted,
        mood: 2,
        note: 'By mistake',
        updatedAt: from.add(length),
      ).withTags(tags, updatedAt: from.add(length));
    }

    test('takes the day of a mistaken Start of nine seconds, dropping what '
        'the phone holds of it before its own sounds, its check-in and tags '
        'gone with it', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      final mistaken = other(
        DateTime.utc(2026, 12, 5, 22, 40),
        const Duration(seconds: 9),
        tags: {NightTag.alcohol},
      );
      dayHolds(mistaken);
      final ended = (await endNight()()).valueOrNull!;
      expect(ended.saved, isTrue);
      expect(ended.night.start, DateTime.utc(2026, 12, 5, 23));
      expect(ended.night.tags, isEmpty);
      expect((ended.night.mood, ended.night.note), (null, null));
      verifyInOrder([
        () => dropReplaced.whileKeeping(mistaken),
        () => training.hold(day, path),
        () => sounds(any()),
        () => nights.save(ended.night),
      ]);
      verifyNever(() => capture.deleteLog(any()));
      // A night of its own, not one written again.
      expect(keptOnce().before, isNull);
    });

    test('a nap after the night is not saved and touches nothing of '
        'it', () async {
      final night = other(
        DateTime.utc(2026, 12, 5, 13),
        const Duration(hours: 9),
      );
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(night);
      expect((await endNight()()).valueOrNull!.saved, isFalse);
      verifyNever(() => nights.save(any()));
      verifyNever(() => sounds(any()));
      verifyNever(() => dropReplaced.whileKeeping(any()));
      verifyNever(() => training.release(any()));
      verify(() => capture.deleteLog(path)).called(1);
    });

    test('started again after a kill, the longer night has the day: of the '
        'one cut off all goes', () async {
      final cutOff = other(
        DateTime.utc(2026, 12, 5, 20),
        const Duration(hours: 2, minutes: 30),
        interrupted: true,
      );
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(cutOff);
      final ended = (await endNight()()).valueOrNull!;
      expect(ended.saved, isTrue);
      expect(ended.night.interrupted, isFalse);
      verify(() => dropReplaced.whileKeeping(cutOff)).called(1);
      verify(() => nights.save(ended.night)).called(1);
    });

    test('and a shorter one is told as not kept, nothing of the one cut off '
        'touched', () async {
      final cutOff = other(
        DateTime.utc(2026, 12, 5, 18, 30),
        const Duration(hours: 4),
        interrupted: true,
      );
      when(() => capture.readLog(path))
          .thenAnswer((_) async => Ok(nightLog(epochs: 240)));
      dayHolds(cutOff);
      // What leaving its report tells (leaveNightReport).
      expect((await endNight()()).valueOrNull!.saved, isFalse);
      verifyNever(() => nights.save(any()));
      verifyNever(() => sounds(any()));
      verifyNever(() => dropReplaced.whileKeeping(any()));
      verifyNever(() => training.hold(any(), any()));
      verifyNever(() => training.release(any()));
      verify(() => capture.deleteLog(path)).called(1);
      verifyNever(() => capture.deleteLog(any()));
    });

    test('of two as long the first stays', () async {
      final log = nightLog();
      final asleep = phoneNight().minutesAsleep;
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(log));
      dayHolds(other(DateTime.utc(2026, 12, 5, 9), Duration(minutes: asleep)));
      expect((await endNight()()).valueOrNull!.saved, isFalse);
      verifyNever(() => nights.save(any()));
    });

    test('a night that got longer while this one was kept stays', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      final answers = [
        other(DateTime.utc(2026, 12, 5, 22), const Duration(minutes: 5)),
        other(DateTime.utc(2026, 12, 5, 10), const Duration(hours: 11)),
      ];
      when(() => nights.get(any()))
          .thenAnswer((_) async => Ok(answers.removeAt(0)));
      expect((await endNight()()).valueOrNull!.saved, isFalse);
      verifyNever(() => nights.save(any()));
      verify(() => training.release(day)).called(1);
    });

    test('a night whose log cannot be deleted still ends', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      when(() => capture.deleteLog(any()))
          .thenAnswer((_) async => const Err(UnknownFailure('disk')));
      dayHolds(phoneNight());
      expect((await endNight()()).valueOrNull!.saved, isFalse);
    });

    test('a night that cannot be saved fails, its sounds kept for '
        'recovery to keep again', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      when(() => nights.save(any()))
          .thenAnswer((_) async => const Err(UnknownFailure('disk')));
      dayHolds(null);
      expect((await endNight()()).failureOrNull, isA<UnknownFailure>());
      verify(() => sounds(any())).called(1);
      verifyNever(() => capture.deleteLog(any()));
    });

    Night wearableOn(NightSource source) {
      final manual = manualNight(day);
      return Night(
        day: day,
        start: manual.start,
        startOffset: manual.startOffset,
        end: manual.end,
        endOffset: manual.endOffset,
        source: source,
        minutesAsleep: manual.minutesAsleep,
        remMinutes: 60,
        score: manual.score,
        scoreVersion: manual.scoreVersion,
        mood: 4,
        sourceName: 'Apple Watch',
        updatedAt: manual.updatedAt,
      );
    }

    for (final (hours, stays) in [(1, false), (10, true)]) {
      test("${stays ? 'keeps' : 'replaces'} a wearable's night of other sleep, "
          '$hours h long', () async {
        when(() => capture.readLog(path))
            .thenAnswer((_) async => Ok(nightLog()));
        final nap = wearableOn(NightSource.health);
        dayHolds(
          Night(
            day: day,
            start: day.add(const Duration(hours: 7, minutes: 30)),
            startOffset: Duration.zero,
            end: day.add(Duration(hours: 7 + hours, minutes: 30)),
            endOffset: Duration.zero,
            source: NightSource.health,
            minutesAsleep: hours * 60,
            score: nap.score,
            scoreVersion: nap.scoreVersion,
            updatedAt: nap.updatedAt,
          ),
        );
        final ended = (await endNight()()).valueOrNull!;
        expect(ended.saved, !stays);
        expect(ended.night.source, NightSource.phone);
        if (stays) {
          verifyNever(() => nights.save(any()));
          verifyNever(() => sounds(any()));
          verify(() => capture.deleteLog(path)).called(1);
        } else {
          verify(() => nights.save(ended.night)).called(1);
          verifyNever(() => capture.deleteLog(any()));
        }
      });
    }

    test('keeps nothing over a night deleted while it was kept', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(null);
      // Deleted after the check: only the write sees the tombstone.
      when(() => nights.deletion(any())).thenAnswer(
        (_) async => Ok((
          source: NightSource.health,
          at: DateTime.utc(2026, 12, 6, 9),
          start: DateTime.utc(2026, 12, 5, 23),
          end: DateTime.utc(2026, 12, 6, 7),
        )),
      );
      expect((await endNight()()).valueOrNull!.saved, isFalse);
      verifyNever(() => nights.save(any()));
      verify(() => capture.deleteLog(path)).called(1);
    });

    test("keeps a merged night already on the day", () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(wearableOn(NightSource.merged));
      expect((await endNight()()).valueOrNull!.saved, isFalse);
      verifyNever(() => nights.save(any()));
      verify(() => capture.deleteLog(path)).called(1);
      verifyNever(() => recordKept(any()));
    });

    test('logs the night kept on a free day as a phone night', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(null);
      await endNight()();
      final kept = keptOnce();
      expect((kept.before, kept.night.source), (null, NightSource.phone));
      // What the report's Sounds card counts goes with it.
      expect(kept.heard, isNotNull);
    });

    test('logs the night that replaces a manual night', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(manualNight(day));
      await endNight()();
      final kept = keptOnce();
      expect(
        (kept.before, kept.night.source),
        (NightSource.manual, NightSource.phone),
      );
    });

    test("logs the night merged into a wearable's", () async {
      final log = nightLog(events: [soundLine('snoring', clip: 'a.m4a')]);
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(log));
      dayHolds(wearableOn(NightSource.health));
      await endNight()();
      final kept = keptOnce();
      expect(
        (kept.before, kept.night.source),
        (NightSource.health, NightSource.merged),
      );
      expect(kept.heard?.snores, 1);
    });

    test(
      "merges into a wearable's night: its stages, the phone's sounds",
      () async {
        final log = nightLog(events: [soundLine('snoring', clip: 'a.m4a')]);
        when(() => capture.readLog(path)).thenAnswer((_) async => Ok(log));
        final wearable = wearableOn(NightSource.health);
        dayHolds(wearable);
        final ended = (await endNight()()).valueOrNull!;
        expect(ended.saved, isTrue);
        final night = ended.night;
        expect(night.source, NightSource.merged);
        expect((night.start, night.end), (wearable.start, wearable.end));
        expect(night.remMinutes, 60);
        expect(night.sourceName, 'Apple Watch');
        expect(night.sounds?.snoringMinutes, greaterThan(0));
        expect(night.mood, 4);
        verify(() => nights.save(night)).called(1);
        verify(() => sounds(any())).called(1);
        verifyNever(() => capture.deleteLog(any()));
      },
    );

    test('a pause is not an interruption', () async {
      when(() => capture.readLog(path))
          .thenAnswer((_) async => Ok(nightLog(gap: true)));
      dayHolds(null);
      final night = (await endNight()()).valueOrNull!.night;
      expect(night.interrupted, isFalse);
      expect(night.scored, isTrue);
    });

    test('a still phone is low signal, its length as time asleep', () async {
      when(() => capture.readLog(path))
          .thenAnswer((_) async => Ok(nightLog(still: true)));
      dayHolds(null);
      final night = (await endNight()()).valueOrNull!.night;
      expect(night.lowSignal, isTrue);
      expect(night.minutesAsleep, 480);
      expect(night.score.partial, isTrue);
    });

    test('a night under 20 minutes has no score', () async {
      when(() => capture.readLog(path))
          .thenAnswer((_) async => Ok(nightLog(epochs: 24)));
      dayHolds(null);
      expect((await endNight()()).valueOrNull!.night.scored, isFalse);
    });

    test(
      'no session log is NotFoundFailure and stops only the alarm',
      () async {
        when(() => capture.session())
            .thenAnswer((_) async => const Ok(CaptureSession(running: false)));
        expect((await endNight()()).failureOrNull, isA<NotFoundFailure>());
        verifyNever(() => capture.stop());
        verify(() => alarm.cancel()).called(1);
      },
    );

    test('an unreadable session still silences the alarm', () async {
      when(() => capture.session())
          .thenAnswer((_) async => const Err(UnknownFailure('x')));
      expect((await endNight()()).failureOrNull, isA<UnknownFailure>());
      verify(() => alarm.cancel()).called(1);
    });

    test('a failed stop is the failure', () async {
      when(() => capture.stop())
          .thenAnswer((_) async => const Err(UnknownFailure('x')));
      expect((await endNight()()).failureOrNull, isA<UnknownFailure>());
      verifyNever(() => capture.readLog(any()));
      expect(player.calls, ['setNightLevel false', 'setNightLevel true']);
    });

    test('plays the sounds as mixed before capture stops', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(null);
      when(() => capture.stop()).thenAnswer((_) async {
        expect(player.calls, ['setNightLevel false']);
        return const Ok(null);
      });
      expect((await endNight()()).isOk, isTrue);
      expect(player.calls, ['setNightLevel false']);
    });
  });

  group('DiscardNight', () {
    test('cancels the alarm, then discards the session', () async {
      when(() => capture.discard()).thenAnswer((_) async => const Ok(null));
      expect((await DiscardNight(capture, alarm, player)()).isOk, isTrue);
      verifyInOrder([() => alarm.cancel(), () => capture.discard()]);
      expect(player.calls, ['setNightLevel false']);
    });

    test('a night not discarded records on at its level', () async {
      when(() => capture.discard())
          .thenAnswer((_) async => const Err(UnknownFailure('x')));
      expect(
        (await DiscardNight(capture, alarm, player)()).failureOrNull,
        isA<UnknownFailure>(),
      );
      expect(player.calls, ['setNightLevel false', 'setNightLevel true']);
    });
  });

  group('SmartWake', () {
    // The log starts at 23:00 UTC; 06:50 is its 940th epoch.
    final at = DateTime.utc(2026, 12, 6, 7);
    final inWindow = DateTime.utc(2026, 12, 6, 6, 50);
    const window = Duration(minutes: 30);

    void alarmIs(AlarmPhase phase, {Duration? window = window}) =>
        when(() => alarm.status()).thenAnswer(
          (_) async => Ok(AlarmInfo(phase: phase, at: at, window: window)),
        );

    void logIs(NightLog log) =>
        when(() => capture.readLog(path)).thenAnswer((_) async => Ok(log));

    SmartWake smartWake(DateTime now) =>
        SmartWake(capture, alarm, now: () => now);

    setUp(() {
      alarmIs(AlarmPhase.scheduled);
      when(() => alarm.ringNow()).thenAnswer((_) async => const Ok(null));
    });

    test('rings now in the window on restless minutes', () async {
      logIs(nightLog(epochs: 940, end: null, restlessFrom: 930));
      expect((await smartWake(inWindow)()).valueOrNull, isTrue);
      verify(() => alarm.ringNow()).called(1);
    });

    test('stays silent in deep, still minutes', () async {
      logIs(nightLog(epochs: 940, end: null));
      expect((await smartWake(inWindow)()).valueOrNull, isFalse);
      verifyNever(() => alarm.ringNow());
    });

    test('a low-signal night still wakes on its moves', () async {
      logIs(nightLog(epochs: 940, end: null, still: true, restlessFrom: 930));
      expect((await smartWake(inWindow)()).valueOrNull, isTrue);
    });

    for (final (name, now) in [
      ('before the window', DateTime.utc(2026, 12, 6, 6, 29)),
      ('at the set time', at),
    ]) {
      test('$name it leaves the set time to the alarm', () async {
        logIs(nightLog(epochs: 940, end: null, restlessFrom: 0));
        expect((await smartWake(now)()).valueOrNull, isFalse);
        verifyNever(() => capture.readLog(any()));
        verifyNever(() => alarm.ringNow());
      });
    }

    test('window Off has no smart wake', () async {
      alarmIs(AlarmPhase.scheduled, window: null);
      expect((await smartWake(inWindow)()).valueOrNull, isFalse);
      verifyNever(() => capture.readLog(any()));
    });

    test('an alarm ringing already is left alone', () async {
      alarmIs(AlarmPhase.alerting);
      expect((await smartWake(inWindow)()).valueOrNull, isFalse);
      verifyNever(() => alarm.ringNow());
    });

    test('a ring now that fails is the failure', () async {
      logIs(nightLog(epochs: 940, end: null, restlessFrom: 930));
      when(() => alarm.ringNow()).thenAnswer(
        (_) async => const Err(AlarmFailure(AlarmFailureReason.failed)),
      );
      expect((await smartWake(inWindow)()).failureOrNull, isA<AlarmFailure>());
    });
  });

  group('RecordRecoveredNights', () {
    const other = '/nights/night-20261201-230000.jsonl';
    const open = '/nights/night-20261206-070000.jsonl';

    NightLogFile file(String path, NightLogEnd end, DateTime startedAt) =>
        NightLogFile(
          path: path,
          name: path.split('/').last,
          bytes: 1,
          end: end,
          startedAt: startedAt,
        );

    setUp(() {
      when(() => capture.recover()).thenAnswer((_) async => const Ok([]));
      when(() => capture.logs()).thenAnswer((_) async => const Ok([]));
      when(() => capture.logStarts()).thenAnswer((_) async => const Ok({}));
      when(() => nights.deletedPhoneStarts())
          .thenAnswer((_) async => const Ok([]));
      when(() => nights.deletion(any()))
          .thenAnswer((_) async => const Ok(null));
    });

    Future<Result<List<EndedNight>>> run() => RecordRecoveredNights(
      capture,
      nights,
      targets,
      sounds,
      lock,
      PurgeDeletedNightLogs(capture, nights),
      settleSounds,
      sun,
      tonightTags,
      plays,
      training,
      dropReplaced,
      recordKept,
      Analytics(telemetry),
      now: () => now,
    )();

    Future<List<EndedNight>> record() async => (await run()).valueOrNull!;

    test(
      'keeps each readable log a killed app left open, interrupted',
      () async {
        const bad = '/nights/bad.jsonl';
        when(() => capture.recover())
            .thenAnswer((_) async => const Ok([path, bad]));
        when(() => capture.readLog(path)).thenAnswer(
          (_) async => Ok(nightLog(epochs: 400, end: 'interrupted')),
        );
        when(() => capture.readLog(bad))
            .thenAnswer((_) async => const Err(UnknownFailure('bad')));
        dayHolds(null);
        final kept = await record();
        expect(kept, hasLength(1));
        expect(kept.single.saved, isTrue);
        expect(kept.single.night.interrupted, isTrue);
        expect(kept.single.night.scored, isFalse);
      },
    );

    test('a log recovery ended as stopped is whole and scored', () async {
      when(() => capture.recover()).thenAnswer((_) async => const Ok([path]));
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(null);
      final night = (await record()).single.night;
      expect(night.interrupted, isFalse);
      expect(night.scored, isTrue);
    });

    test('keeps a recent ended log whose night was never kept', () async {
      when(() => capture.logs()).thenAnswer(
        (_) async => Ok([
          file(path, NightLogEnd.stopped, DateTime.utc(2026, 12, 5, 23)),
        ]),
      );
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(null);
      final kept = await record();
      expect(kept.single.night.day, day);
      verify(() => nights.save(kept.single.night)).called(1);
      verify(() => sounds(any())).called(1);
      final logged = keptOnce();
      expect((logged.before, logged.night.source), (null, NightSource.phone));
      expect(telemetry.of('night_recovered'), [
        {'kind': 'unsaved'},
      ]);
    });

    test('settles the sounds deleted nights left once the nights are '
        'kept', () async {
      when(() => capture.logs()).thenAnswer(
        (_) async => Ok([
          file(path, NightLogEnd.stopped, DateTime.utc(2026, 12, 5, 23)),
        ]),
      );
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(null);
      await record();
      verifyInOrder([
        () => sounds(any()),
        () => nights.save(any()),
        () => settleSounds(),
      ]);
    });

    test('sounds that cannot be settled fail nothing', () async {
      when(() => settleSounds())
          .thenAnswer((_) async => const Err(UnknownFailure('db')));
      expect((await run()).isOk, isTrue);
    });

    test('skips a log kept on its wake date before evening wakes moved to '
        'the next day', () async {
      when(() => capture.logs()).thenAnswer(
        (_) async => Ok([
          file(path, NightLogEnd.stopped, DateTime.utc(2026, 12, 5, 23)),
        ]),
      );
      // Waking at 19:00 on the 6th: filed on the 7th now, on the 6th then.
      final late = phoneNight(epochs: 2400);
      when(() => capture.readLog(path))
          .thenAnswer((_) async => Ok(nightLog(epochs: 2400)));
      dayHolds(null);
      when(() => nights.get(day)).thenAnswer((_) async => Ok(late));
      expect(await record(), isEmpty);
      verifyNever(() => nights.save(any()));
      verifyNever(() => capture.deleteLog(any()));
    });

    test("skips a log kept on its Stop's day when its last sleep is before "
        '18:00', () async {
      when(() => capture.logs()).thenAnswer(
        (_) async => Ok([
          file(path, NightLogEnd.stopped, DateTime.utc(2026, 12, 5, 23)),
        ]),
      );
      // Awake from 17:20, Stop at 19:00 on the 6th: filed on the 6th now,
      // on the 7th by the Stop.
      final log = nightLog(epochs: 2400, restlessFrom: 2200);
      final now = trackedNight(
        log,
        analyseNight(log, scoredTargets),
        DateTime.utc(2026, 12, 7),
      );
      expect(now.day, day);
      final next = DateTime.utc(2026, 12, 7);
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(log));
      dayHolds(null);
      when(() => nights.get(next)).thenAnswer((_) async => Ok(now));
      expect(await record(), isEmpty);
      verifyNever(() => nights.save(any()));
      verifyNever(() => capture.deleteLog(any()));
    });

    test('skips a log whose night is kept already', () async {
      when(() => capture.logs()).thenAnswer(
        (_) async => Ok([
          file(path, NightLogEnd.stopped, DateTime.utc(2026, 12, 5, 23)),
        ]),
      );
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(phoneNight());
      expect(await record(), isEmpty);
      verifyNever(() => nights.save(any()));
      verifyNever(() => sounds(any()));
      verifyNever(() => recordKept(any()));
      // Its clips are the kept night's.
      verifyNever(() => capture.deleteLog(any()));
    });

    for (final (phoneStart, own) in [
      (DateTime.utc(2026, 12, 5, 23), true),
      (DateTime.utc(2026, 12, 6, 1), false),
    ]) {
      test(
        own
            ? 'leaves the log a merged night was made from'
            : 'deletes another log on a merged day',
        () async {
          final log = nightLog(events: [soundLine('snoring', clip: 'a.m4a')]);
          when(() => capture.logs()).thenAnswer(
            (_) async => Ok([
              file(path, NightLogEnd.stopped, DateTime.utc(2026, 12, 5, 23)),
            ]),
          );
          when(() => capture.readLog(path)).thenAnswer((_) async => Ok(log));
          final manual = manualNight(day);
          dayHolds(
            Night(
              day: day,
              start: manual.start.subtract(const Duration(hours: 1)),
              startOffset: manual.startOffset,
              end: manual.end,
              endOffset: manual.endOffset,
              source: NightSource.merged,
              minutesAsleep: manual.minutesAsleep,
              score: manual.score,
              scoreVersion: manual.scoreVersion,
              phoneStart: phoneStart,
              updatedAt: manual.updatedAt,
            ),
          );
          expect(await record(), isEmpty);
          verifyNever(() => sounds(any()));
          verifyNever(() => nights.save(any()));
          if (own) {
            verifyNever(() => capture.deleteLog(any()));
          } else {
            verify(() => capture.deleteLog(path)).called(1);
          }
        },
      );
    }

    test('deletes a log whose day holds another night', () async {
      final log = nightLog(events: [soundLine('snoring', clip: 'a.m4a')]);
      when(() => capture.logs()).thenAnswer(
        (_) async => Ok([
          file(path, NightLogEnd.stopped, DateTime.utc(2026, 12, 5, 23)),
        ]),
      );
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(log));
      final manual = manualNight(day);
      dayHolds(
        Night(
          day: day,
          start: manual.start.subtract(const Duration(hours: 1)),
          startOffset: manual.startOffset,
          end: manual.end,
          endOffset: manual.endOffset,
          source: NightSource.phone,
          minutesAsleep: manual.minutesAsleep,
          score: manual.score,
          scoreVersion: manual.scoreVersion,
          updatedAt: manual.updatedAt,
        ),
      );
      expect(await record(), isEmpty);
      verifyNever(() => sounds(any()));
      verify(() => capture.deleteLog(path)).called(1);
    });

    group('on a day holding a manual night', () {
      setUp(() {
        when(() => capture.logs()).thenAnswer(
          (_) async => Ok([
            file(path, NightLogEnd.stopped, DateTime.utc(2026, 12, 5, 23)),
          ]),
        );
        when(() => capture.readLog(path))
            .thenAnswer((_) async => Ok(nightLog()));
      });

      test('keeps one written after the log ended and deletes the log: '
          'it may be over the tombstone of the log\'s night', () async {
        dayHolds(manualNight(day, updatedAt: DateTime.utc(2026, 12, 6, 10)));
        expect(await record(), isEmpty);
        verifyNever(() => nights.save(any()));
        verifyNever(() => sounds(any()));
        verify(() => capture.deleteLog(path)).called(1);
      });

      test('replaces one written before the log ended', () async {
        dayHolds(manualNight(day));
        final kept = await record();
        expect(kept.single.night.source, NightSource.phone);
        verify(() => nights.save(kept.single.night)).called(1);
      });
    });

    group('with the night store', () {
      late AppDatabase db;
      late DriftNightRepository store;
      final logStart = DateTime.utc(2026, 12, 5, 23);

      setUp(() async {
        db = AppDatabase(NativeDatabase.memory());
        store = DriftNightRepository(db);
        when(() => capture.logs()).thenAnswer(
          (_) async => Ok([file(path, NightLogEnd.stopped, logStart)]),
        );
        when(() => capture.logStarts())
            .thenAnswer((_) async => Ok({path: logStart}));
        when(() => capture.readLog(path))
            .thenAnswer((_) async => Ok(nightLog()));
        // The log stays, whatever deletes it.
        when(() => capture.deleteLog(path))
            .thenAnswer((_) async => const Err(UnknownFailure('disk')));
      });

      tearDown(() => db.close());

      Future<List<EndedNight>> recordInto() async =>
          (await RecordRecoveredNights(
            capture,
            store,
            targets,
            sounds,
            lock,
            PurgeDeletedNightLogs(capture, store),
            settleSounds,
            sun,
            tonightTags,
            plays,
            training,
            dropReplaced,
            recordKept,
            Analytics(telemetry),
            now: () => now,
          )()).valueOrNull!;

      /// A phone night of [day] from [from] to [to].
      Night tracked(DateTime from, DateTime to) {
        final manual = manualNight(day);
        return Night(
          day: day,
          start: from,
          startOffset: Duration.zero,
          end: to,
          endOffset: Duration.zero,
          source: NightSource.phone,
          minutesAsleep: to.difference(from).inMinutes,
          score: manual.score,
          scoreVersion: manual.scoreVersion,
          updatedAt: to,
        );
      }

      test('a manual night over a deleted night whose log stayed is not '
          'replaced by it', () async {
        await store.save(tracked(logStart, DateTime.utc(2026, 12, 6, 7)));
        await store.delete(day);
        final manual = manualNight(
          day,
          updatedAt: DateTime.utc(2026, 12, 6, 9),
        );
        await store.save(manual);
        expect(await recordInto(), isEmpty);
        expect((await store.get(day)).valueOrNull, manual);
        verify(() => capture.deleteLog(path)).called(1);
      });

      test('nor by a night not kept beside a deleted one', () async {
        // The kept night began first; the log's night was not kept beside
        // it.
        await store.save(
          tracked(DateTime.utc(2026, 12, 5, 21), DateTime.utc(2026, 12, 5, 22)),
        );
        await store.delete(day);
        final manual = manualNight(
          day,
          updatedAt: DateTime.utc(2026, 12, 6, 9),
        );
        await store.save(manual);
        expect(await recordInto(), isEmpty);
        expect((await store.get(day)).valueOrNull, manual);
      });

      test('a night a killed app left open takes the day of a mistaken Start '
          'before it', () async {
        final mistaken = tracked(
          DateTime.utc(2026, 12, 5, 22, 40),
          DateTime.utc(2026, 12, 5, 22, 40, 9),
        );
        await store.save(mistaken);
        final kept = await recordInto();
        expect(kept.single.saved, isTrue);
        expect((await store.get(day)).valueOrNull, kept.single.night);
        expect(kept.single.night.start, logStart);
        verify(() => dropReplaced.whileKeeping(mistaken)).called(1);
      });

      test('the log a replaced night left is deleted, never kept over the '
          'longer night', () async {
        final night = tracked(
          DateTime.utc(2026, 12, 6, 7, 10),
          DateTime.utc(2026, 12, 6, 16, 10),
        );
        await store.save(night);
        expect(await recordInto(), isEmpty);
        expect((await store.get(day)).valueOrNull, night);
        verify(() => capture.deleteLog(path)).called(1);
        verifyNever(() => dropReplaced.whileKeeping(any()));
      });

      test('a manual night written after the log ended stays, shorter or '
          'not', () async {
        final manual = manualNight(day);
        final nap = Night(
          day: day,
          start: DateTime.utc(2026, 12, 6, 13),
          startOffset: Duration.zero,
          end: DateTime.utc(2026, 12, 6, 13, 30),
          endOffset: Duration.zero,
          source: NightSource.manual,
          minutesAsleep: 30,
          score: manual.score,
          scoreVersion: manual.scoreVersion,
          updatedAt: DateTime.utc(2026, 12, 6, 14),
        );
        await store.save(nap);
        expect(await recordInto(), isEmpty);
        expect((await store.get(day)).valueOrNull, nap);
      });

      test('a night whose save failed is kept after a later tracked night of '
          'its day was kept and deleted', () async {
        await store.save(
          tracked(DateTime.utc(2026, 12, 6, 8), DateTime.utc(2026, 12, 6, 9)),
        );
        await store.delete(day);
        final kept = await recordInto();
        expect(kept.single.night.start, logStart);
        expect((await store.get(day)).valueOrNull?.start, logStart);
      });
    });

    test('leaves running and old logs alone', () async {
      when(() => capture.logs()).thenAnswer(
        (_) async => Ok([
          file(open, NightLogEnd.open, DateTime.utc(2026, 12, 6, 7)),
          file(other, NightLogEnd.stopped, DateTime.utc(2026, 12, 1, 23)),
        ]),
      );
      expect(await record(), isEmpty);
      verifyNever(() => capture.readLog(any()));
    });

    group('after a tracked night was deleted', () {
      setUp(() {
        when(() => capture.logs()).thenAnswer(
          (_) async => Ok([
            file(path, NightLogEnd.stopped, DateTime.utc(2026, 12, 5, 23)),
          ]),
        );
        when(() => capture.readLog(path))
            .thenAnswer((_) async => Ok(nightLog()));
        // The tombstone: no read returns the night.
        dayHolds(null);
        when(() => capture.logStarts())
            .thenAnswer((_) async => Ok({path: DateTime.utc(2026, 12, 5, 23)}));
        when(() => nights.deletedPhoneStarts())
            .thenAnswer((_) async => Ok([phoneNight().start]));
      });

      test('deletes its log and does not keep it again', () async {
        when(() => capture.deleteLog(path))
            .thenAnswer((_) async => const Ok(null));
        expect(await record(), isEmpty);
        verify(() => capture.deleteLog(path)).called(1);
        verifyNever(() => capture.readLog(any()));
        verifyNever(() => nights.save(any()));
        verifyNever(() => sounds(any()));
      });

      test('never keeps it again while its log stays', () async {
        when(() => capture.deleteLog(path))
            .thenAnswer((_) async => const Err(UnknownFailure('disk')));
        expect(await record(), isEmpty);
        verifyNever(() => nights.save(any()));
        verifyNever(() => sounds(any()));
      });

      test('keeps nothing when deleted nights cannot be read', () async {
        when(() => nights.deletedPhoneStarts())
            .thenAnswer((_) async => const Err(UnknownFailure('db')));
        expect((await run()).isOk, isFalse);
        verifyNever(() => nights.save(any()));
      });
    });

    group('on a day whose tracked night was deleted', () {
      // The log's night ends at 07:00.
      void deletedAt(
        DateTime at, {
        NightSource source = NightSource.phone,
        DateTime? start,
        DateTime? end,
      }) => when(() => nights.deletion(day)).thenAnswer(
        (_) async => Ok((
          source: source,
          at: at,
          start: start ?? DateTime.utc(2026, 12, 5, 23),
          end: end ?? DateTime.utc(2026, 12, 6, 7),
        )),
      );

      setUp(() {
        when(() => capture.logs()).thenAnswer(
          (_) async => Ok([
            file(path, NightLogEnd.stopped, DateTime.utc(2026, 12, 5, 23)),
          ]),
        );
        when(() => capture.readLog(path))
            .thenAnswer((_) async => Ok(nightLog()));
        dayHolds(null);
      });

      test('never keeps a log that ended before the deletion: a night not '
          'kept whose log stayed', () async {
        deletedAt(DateTime.utc(2026, 12, 6, 9));
        expect(await record(), isEmpty);
        verifyNever(() => nights.save(any()));
        verifyNever(() => sounds(any()));
        verify(() => capture.deleteLog(path)).called(1);
      });

      test('nor beside a deleted Health night', () async {
        deletedAt(DateTime.utc(2026, 12, 6, 9), source: NightSource.health);
        expect(await record(), isEmpty);
        verifyNever(() => nights.save(any()));
      });

      test('keeps a night recorded after the deletion', () async {
        deletedAt(DateTime.utc(2026, 12, 6, 1));
        final kept = await record();
        expect(kept.single.night.day, day);
        verify(() => nights.save(kept.single.night)).called(1);
        verifyNever(() => capture.deleteLog(any()));
      });

      test('keeps a night whose save failed before a later tracked night of '
          'its day was kept and deleted', () async {
        deletedAt(
          DateTime.utc(2026, 12, 6, 10),
          start: DateTime.utc(2026, 12, 6, 8),
          end: DateTime.utc(2026, 12, 6, 9),
        );
        final kept = await record();
        expect(kept.single.night.day, day);
        verify(() => nights.save(kept.single.night)).called(1);
        verifyNever(() => capture.deleteLog(any()));
      });

      test('but not before a later Health night was deleted', () async {
        deletedAt(
          DateTime.utc(2026, 12, 6, 10),
          source: NightSource.health,
          start: DateTime.utc(2026, 12, 6, 8),
          end: DateTime.utc(2026, 12, 6, 9),
        );
        expect(await record(), isEmpty);
        verify(() => capture.deleteLog(path)).called(1);
      });

      test('a deleted manual night holds nothing back', () async {
        deletedAt(DateTime.utc(2026, 12, 6, 9), source: NightSource.manual);
        expect(await record(), hasLength(1));
      });
    });

    test('reads each log once when recovery ended it', () async {
      when(() => capture.recover()).thenAnswer((_) async => const Ok([path]));
      when(() => capture.logs()).thenAnswer(
        (_) async => Ok([
          file(path, NightLogEnd.interrupted, DateTime.utc(2026, 12, 5, 23)),
        ]),
      );
      when(
        () => capture.readLog(path),
      ).thenAnswer((_) async => Ok(nightLog(epochs: 400, end: 'interrupted')));
      dayHolds(null);
      expect(await record(), hasLength(1));
      verify(() => capture.readLog(path)).called(1);
    });
  });

  group('CheckInAfterAlarm', () {
    late _MockEndNight endNight;
    late _MockRecover recover;
    // Local, as the alarm reports it: its day is the same in every zone.
    final at = DateTime(2026, 12, 6, 7);
    final stopped = AlarmInfo(
      phase: AlarmPhase.stopped,
      at: at,
      rangAt: at,
      snoozes: 1,
    );
    final wake = WakeAlarm(at: at.toUtc(), rangAt: at.toUtc(), snoozes: 1);

    Night phoneNight(DateTime day, {int? mood, WakeAlarm? alarm}) {
      final manual = manualNight(day);
      final night = Night(
        day: day,
        start: manual.start,
        startOffset: Duration.zero,
        end: manual.end,
        endOffset: Duration.zero,
        source: NightSource.phone,
        minutesAsleep: manual.minutesAsleep,
        score: manual.score,
        scoreVersion: manual.scoreVersion,
        updatedAt: manual.updatedAt,
      ).withAlarm(alarm);
      return mood == null
          ? night
          : night.withCheckIn(mood: mood, note: null, updatedAt: now);
    }

    setUp(() {
      endNight = _MockEndNight();
      recover = _MockRecover();
      when(() => alarm.status()).thenAnswer((_) async => Ok(stopped));
    });

    CheckInAfterAlarm checkIn() => CheckInAfterAlarm(
      alarm,
      capture,
      nights,
      endNight,
      recover,
      Analytics(telemetry),
    );

    test(
      'is null and touches nothing when the alarm was not stopped',
      () async {
        when(() => alarm.status()).thenAnswer(
          (_) async => Ok(AlarmInfo(phase: AlarmPhase.alerting, at: at)),
        );

        expect((await checkIn()()).valueOrNull, isNull);
        verifyNever(() => capture.session());
        verifyNever(() => alarm.cancel());
        verifyNever(() => endNight());
        verifyNever(() => recover());
      },
    );

    test('ends a running night and gives its day to check in on', () async {
      final night = phoneNight(day, alarm: wake);
      when(() => endNight())
          .thenAnswer((_) async => Ok(EndedNight(night, saved: true)));
      dayHolds(night);

      expect((await checkIn()()).valueOrNull, day);
      verify(() => endNight()).called(1);
      verifyNever(() => recover());
      expect(telemetry.of('night_end'), [
        {'how': 'ended_away', 'result': 'kept', 'snoozes': 1},
      ]);
    });

    test('is null when the ended night is checked in already', () async {
      final night = phoneNight(day, mood: 4);
      when(() => endNight())
          .thenAnswer((_) async => Ok(EndedNight(night, saved: false)));
      dayHolds(night);

      expect((await checkIn()()).valueOrNull, isNull);
    });

    test(
      'keeps the night a killed app left open with what its alarm did',
      () async {
        when(() => capture.session())
            .thenAnswer((_) async => const Ok(CaptureSession(running: false)));
        final recovered = phoneNight(day);
        when(() => recover()).thenAnswer(
          (_) async => Ok([
            EndedNight(phoneNight(DateTime.utc(2026, 12, 4)), saved: true),
            EndedNight(recovered, saved: true),
          ]),
        );
        dayHolds(recovered);

        expect((await checkIn()()).valueOrNull, day);
        verify(() => alarm.cancel()).called(1);
        verify(() => nights.save(recovered.withAlarm(wake))).called(1);
      },
    );

    test('falls back to the night of the alarm\'s day', () async {
      when(() => capture.session())
          .thenAnswer((_) async => const Ok(CaptureSession(running: false)));
      when(() => recover()).thenAnswer((_) async => const Ok([]));
      final kept = phoneNight(day, alarm: wake);
      dayHolds(kept);

      expect((await checkIn()()).valueOrNull, day);
      verify(() => nights.get(day)).called(2);
      verifyNever(() => nights.save(any()));
    });

    test('is null when no night holds the alarm\'s day', () async {
      when(() => capture.session())
          .thenAnswer((_) async => const Ok(CaptureSession(running: false)));
      when(() => recover()).thenAnswer((_) async => const Ok([]));
      dayHolds(null);

      expect((await checkIn()()).valueOrNull, isNull);
      verify(() => alarm.cancel()).called(1);
    });

    test('keeps the alarm stopped when recovery fails', () async {
      when(() => capture.session())
          .thenAnswer((_) async => const Ok(CaptureSession(running: false)));
      when(() => recover())
          .thenAnswer((_) async => const Err(UnknownFailure('disk')));

      expect(await checkIn()(), isA<Err<DateTime?>>());
      verifyNever(() => alarm.cancel());
    });

    test('fails when the night cannot be ended', () async {
      when(() => endNight())
          .thenAnswer((_) async => const Err(UnknownFailure('stop')));

      expect(await checkIn()(), isA<Err<DateTime?>>());
    });
  });

  group('CheckInNight', () {
    test('keeps the mood and the trimmed note', () async {
      dayHolds(manualNight(day));
      final night = (await CheckInNight(nights, now: () => now)((
        day: day,
        mood: 4,
        note: ' Coffee late ',
      ))).valueOrNull!;
      expect(night.mood, 4);
      expect(night.note, 'Coffee late');
      expect(night.updatedAt, now);
      verify(() => nights.save(night)).called(1);
    });

    test('an empty note is none', () async {
      dayHolds(
        manualNight(day).withCheckIn(mood: 2, note: 'x', updatedAt: now),
      );
      final night = (await CheckInNight(nights)((
        day: day,
        mood: 3,
        note: '  ',
      ))).valueOrNull!;
      expect(night.note, isNull);
    });

    test('a missing night is the failure', () async {
      dayHolds(null);
      expect(
        (await CheckInNight(nights)((day: day, mood: 3, note: null)))
            .failureOrNull,
        isA<NotFoundFailure>(),
      );
    });
  });

  test('MarkReportSeen flags the night', () async {
    dayHolds(manualNight(day));
    expect((await MarkReportSeen(nights)(day)).isOk, isTrue);
    final saved =
        verify(() => nights.save(captureAny())).captured.single as Night;
    expect(saved.reportSeen, isTrue);
  });

  test('score bands', () {
    expect(ScoreBand.of(59), ScoreBand.poor);
    expect(ScoreBand.of(60), ScoreBand.fair);
    expect(ScoreBand.of(79), ScoreBand.fair);
    expect(ScoreBand.of(80), ScoreBand.good);
    expect(ScoreBand.of(90), ScoreBand.great);
  });
}
