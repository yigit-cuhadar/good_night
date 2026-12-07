import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/features/alarm/domain/alarm_entities.dart';
import 'package:good_night/features/alarm/domain/alarm_plan.dart';
import 'package:good_night/features/alarm/domain/alarm_repository.dart';
import 'package:good_night/features/alarm/domain/alarm_usecases.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:good_night/features/capture/domain/night_capture_repository.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_repository.dart';
import 'package:good_night/features/night/domain/sleep_targets_repository.dart';
import 'package:good_night/features/sounds/domain/sound_usecases.dart';
import 'package:good_night/features/tracked_night/domain/ended_night.dart';
import 'package:good_night/features/tracked_night/domain/tracked_night_usecases.dart';
import 'package:mocktail/mocktail.dart';

import '../night/night_fixtures.dart';
import 'night_logs.dart';

import 'package:good_night/features/night/domain/sleep_targets.dart';

class _MockCapture extends Mock implements NightCaptureRepository {}

class _MockNights extends Mock implements NightRepository {}

class _MockTargets extends Mock implements SleepTargetsRepository {}

class _MockAlarm extends Mock implements AlarmRepository {}

class _MockSetAlarm extends Mock implements SetNightAlarm {}

class _MockEndNight extends Mock implements EndNight {}

class _MockRecover extends Mock implements RecordRecoveredNights {}

class _MockKeepSounds extends Mock implements KeepNightSounds {}

class _MockDropClips extends Mock implements DropNightClips {}

void main() {
  late _MockCapture capture;
  late _MockNights nights;
  late _MockTargets targets;
  late _MockAlarm alarm;
  late _MockKeepSounds sounds;
  late _MockDropClips dropClips;
  final now = DateTime.utc(2026, 12, 6, 7, 30);
  final day = DateTime.utc(2026, 12, 6);
  const path = '/nights/night-20261205-230000.jsonl';
  const running = CaptureSession(running: true, logPath: path);

  setUpAll(() {
    registerFallbackValue(manualNight(DateTime.utc(2026)));
    registerFallbackValue(DateTime.utc(2026));
    registerFallbackValue(const AlarmPlan(wake: 0));
    registerFallbackValue((day: DateTime.utc(2026), log: nightLog()));
    registerFallbackValue(nightLog());
    registerFallbackValue((Night? night) => night);
  });

  setUp(() {
    capture = _MockCapture();
    nights = _MockNights();
    targets = _MockTargets();
    alarm = _MockAlarm();
    sounds = _MockKeepSounds();
    when(() => sounds(any())).thenAnswer((_) async => const Ok(null));
    dropClips = _MockDropClips();
    when(() => dropClips(any())).thenAnswer((_) async => const Ok(null));
    when(() => alarm.status())
        .thenAnswer((_) async => const Ok(AlarmInfo.none));
    when(() => alarm.cancel()).thenAnswer((_) async => const Ok(null));
    when(() => targets.get())
        .thenAnswer((_) async => const Ok(defaultSleepTargets));
    when(() => nights.save(any())).thenAnswer((_) async => const Ok(null));
    // The change over what the day holds, written through save.
    when(() => nights.upsert(any(), any())).thenAnswer((call) async {
      final [day as DateTime, change as Night? Function(Night?)] =
          call.positionalArguments;
      final night = change((await nights.get(day)).valueOrNull);
      if (night == null) return const Ok(null);
      return (await nights.save(night)).map((_) => night);
    });
    when(() => capture.session()).thenAnswer((_) async => const Ok(running));
    when(() => capture.stop()).thenAnswer((_) async => const Ok(null));
  });

  void dayHolds(Night? night) => when(() => nights.get(any())).thenAnswer(
    (_) async => night == null ? const Err(NotFoundFailure('none')) : Ok(night),
  );

  group('StartNight', () {
    late _MockSetAlarm setAlarm;
    const plan = AlarmPlan(wake: 7 * 60, window: Duration(minutes: 30));

    setUp(() {
      setAlarm = _MockSetAlarm();
      when(() => setAlarm(any())).thenAnswer((_) async => const Ok(true));
      when(() => capture.requestMicrophone())
          .thenAnswer((_) async => const Ok(true));
      when(() => capture.start()).thenAnswer((_) async => const Ok(null));
    });

    StartNight startNight() => StartNight(capture, setAlarm, alarm);

    test('sets the alarm, then starts capture', () async {
      expect((await startNight()(plan)).valueOrNull, isTrue);
      verifyInOrder([() => setAlarm(plan), () => capture.start()]);
      verifyNever(() => alarm.cancel());
    });

    test('a refused microphone does not start', () async {
      when(() => capture.requestMicrophone())
          .thenAnswer((_) async => const Ok(false));
      final failure = (await startNight()(plan)).failureOrNull;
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

    test('says when the locked phone shows no notification', () async {
      when(() => setAlarm(any())).thenAnswer((_) async => const Ok(false));
      expect((await startNight()(plan)).valueOrNull, isFalse);
      verify(() => capture.start()).called(1);
    });

    test('an alarm that cannot be set does not start', () async {
      const refused = AlarmFailure(AlarmFailureReason.unsupported);
      when(() => setAlarm(any())).thenAnswer((_) async => const Err(refused));
      expect((await startNight()(plan)).failureOrNull, refused);
      verifyNever(() => capture.start());
    });

    test('a capture that fails takes the alarm back', () async {
      when(() => capture.start())
          .thenAnswer((_) async => const Err(UnknownFailure('audio')));
      expect((await startNight()(plan)).failureOrNull, isA<UnknownFailure>());
      verify(() => alarm.cancel()).called(1);
    });

    test('with the alarm off, a failed capture cancels nothing more', () async {
      when(() => capture.start())
          .thenAnswer((_) async => const Err(UnknownFailure('audio')));
      await startNight()(plan.copyWith(on: false));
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
      dropClips,
      now: () => now,
    );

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

    test('a night whose sounds cannot be kept is kept', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      when(() => sounds(any()))
          .thenAnswer((_) async => const Err(UnknownFailure('disk')));
      dayHolds(null);
      expect((await endNight()()).valueOrNull!.saved, isTrue);
      verify(() => nights.save(any())).called(1);
      verifyNever(() => dropClips(any()));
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

    test('keeps a tracked night already on the day and is not saved, '
        'dropping its clips', () async {
      final log = nightLog(events: [soundLine('snoring', clip: 'a.m4a')]);
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(log));
      final first = trackedNight(
        nightLog(),
        analyseNight(nightLog(), defaultSleepTargets),
        now,
      );
      dayHolds(first);
      final ended = (await endNight()()).valueOrNull!;
      expect(ended.saved, isFalse);
      verifyNever(() => nights.save(any()));
      verifyNever(() => sounds(any()));
      verify(() => dropClips(log)).called(1);
    });

    test('a night whose clips cannot be dropped still ends', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      when(() => dropClips(any()))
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
      verifyNever(() => dropClips(any()));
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

    test(
      "keeps a wearable's nap of the same day, dropping the phone's clips",
      () async {
        when(() => capture.readLog(path))
            .thenAnswer((_) async => Ok(nightLog()));
        final nap = wearableOn(NightSource.health);
        dayHolds(
          Night(
            day: day,
            start: day.add(const Duration(hours: 13)),
            startOffset: Duration.zero,
            end: day.add(const Duration(hours: 14)),
            endOffset: Duration.zero,
            source: NightSource.health,
            minutesAsleep: 60,
            score: nap.score,
            scoreVersion: nap.scoreVersion,
            updatedAt: nap.updatedAt,
          ),
        );
        expect((await endNight()()).valueOrNull!.saved, isFalse);
        verifyNever(() => nights.save(any()));
        verifyNever(() => sounds(any()));
        verify(() => dropClips(any())).called(1);
      },
    );

    test("keeps a merged night already on the day", () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(wearableOn(NightSource.merged));
      expect((await endNight()()).valueOrNull!.saved, isFalse);
      verifyNever(() => nights.save(any()));
      verify(() => dropClips(any())).called(1);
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
        verifyNever(() => dropClips(any()));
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
    });
  });

  test('DiscardNight cancels the alarm, stops and deletes the log', () async {
    when(() => capture.deleteLog(path)).thenAnswer((_) async => const Ok(null));
    expect((await DiscardNight(capture, alarm)()).isOk, isTrue);
    verifyInOrder([
      () => alarm.cancel(),
      () => capture.stop(),
      () => capture.deleteLog(path),
    ]);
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
    });

    Future<List<EndedNight>> record() async => (await RecordRecoveredNights(
      capture,
      nights,
      targets,
      sounds,
      dropClips,
      now: () => now,
    )()).valueOrNull!;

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
      // Its clips are the kept night's.
      verifyNever(() => dropClips(any()));
    });

    for (final (phoneStart, own) in [
      (DateTime.utc(2026, 12, 5, 23), true),
      (DateTime.utc(2026, 12, 6, 1), false),
    ]) {
      test(
        own
            ? 'leaves the log a merged night was made from'
            : 'drops the clips of another log on a merged day',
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
            verifyNever(() => dropClips(any()));
          } else {
            verify(() => dropClips(log)).called(1);
          }
        },
      );
    }

    test('drops the clips of a log whose day holds another night', () async {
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
      verify(() => dropClips(log)).called(1);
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

    CheckInAfterAlarm checkIn() =>
        CheckInAfterAlarm(alarm, capture, nights, endNight, recover);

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
