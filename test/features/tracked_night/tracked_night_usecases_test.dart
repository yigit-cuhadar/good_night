import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:good_night/features/capture/domain/night_capture_repository.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_repository.dart';
import 'package:good_night/features/night/domain/sleep_targets_repository.dart';
import 'package:good_night/features/tracked_night/domain/ended_night.dart';
import 'package:good_night/features/tracked_night/domain/tracked_night_usecases.dart';
import 'package:mocktail/mocktail.dart';

import '../night/night_fixtures.dart';
import 'night_logs.dart';

class _MockCapture extends Mock implements NightCaptureRepository {}

class _MockNights extends Mock implements NightRepository {}

class _MockTargets extends Mock implements SleepTargetsRepository {}

void main() {
  late _MockCapture capture;
  late _MockNights nights;
  late _MockTargets targets;
  final now = DateTime.utc(2026, 12, 6, 7, 30);
  final day = DateTime.utc(2026, 12, 6);
  const path = '/nights/night-20261205-230000.jsonl';
  const running = CaptureSession(running: true, logPath: path);

  setUpAll(() {
    registerFallbackValue(manualNight(DateTime.utc(2026)));
    registerFallbackValue(DateTime.utc(2026));
  });

  setUp(() {
    capture = _MockCapture();
    nights = _MockNights();
    targets = _MockTargets();
    when(() => targets.get())
        .thenAnswer((_) async => const Ok(defaultSleepTargets));
    when(() => nights.save(any())).thenAnswer((_) async => const Ok(null));
    when(() => capture.session()).thenAnswer((_) async => const Ok(running));
    when(() => capture.stop()).thenAnswer((_) async => const Ok(null));
  });

  void dayHolds(Night? night) => when(() => nights.get(any())).thenAnswer(
    (_) async => night == null ? const Err(NotFoundFailure('none')) : Ok(night),
  );

  group('StartNight', () {
    test('starts once the microphone is granted', () async {
      when(() => capture.requestMicrophone())
          .thenAnswer((_) async => const Ok(true));
      when(() => capture.start()).thenAnswer((_) async => const Ok(null));
      expect((await StartNight(capture)()).isOk, isTrue);
      verify(() => capture.start()).called(1);
    });

    test('a refused microphone does not start', () async {
      when(() => capture.requestMicrophone())
          .thenAnswer((_) async => const Ok(false));
      final failure = (await StartNight(capture)()).failureOrNull;
      expect(
        failure,
        isA<CaptureFailure>().having(
          (f) => f.reason,
          'reason',
          CaptureFailureReason.microphoneDenied,
        ),
      );
      verifyNever(() => capture.start());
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

  group('EndNight', () {
    EndNight endNight() => EndNight(capture, nights, targets, now: () => now);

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

    test('replaces a manual night of the same day', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      dayHolds(manualNight(day));
      expect((await endNight()()).valueOrNull!.saved, isTrue);
      verify(() => nights.save(any())).called(1);
    });

    test('keeps a tracked night already on the day and is not saved', () async {
      when(() => capture.readLog(path)).thenAnswer((_) async => Ok(nightLog()));
      final first = trackedNight(
        nightLog(),
        analyseNight(nightLog(), defaultSleepTargets),
        now,
      );
      dayHolds(first);
      final ended = (await endNight()()).valueOrNull!;
      expect(ended.saved, isFalse);
      verifyNever(() => nights.save(any()));
    });

    for (final source in [NightSource.health, NightSource.merged]) {
      test('keeps a ${source.name} night already on the day', () async {
        when(() => capture.readLog(path))
            .thenAnswer((_) async => Ok(nightLog()));
        final manual = manualNight(day);
        dayHolds(
          Night(
            day: day,
            start: manual.start,
            startOffset: manual.startOffset,
            end: manual.end,
            endOffset: manual.endOffset,
            source: source,
            minutesAsleep: manual.minutesAsleep,
            score: manual.score,
            scoreVersion: manual.scoreVersion,
            updatedAt: manual.updatedAt,
          ),
        );
        expect((await endNight()()).valueOrNull!.saved, isFalse);
        verifyNever(() => nights.save(any()));
      });
    }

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

    test('no session log is NotFoundFailure and stops nothing', () async {
      when(() => capture.session())
          .thenAnswer((_) async => const Ok(CaptureSession(running: false)));
      expect((await endNight()()).failureOrNull, isA<NotFoundFailure>());
      verifyNever(() => capture.stop());
    });

    test('a failed stop is the failure', () async {
      when(() => capture.stop())
          .thenAnswer((_) async => const Err(UnknownFailure('x')));
      expect((await endNight()()).failureOrNull, isA<UnknownFailure>());
      verifyNever(() => capture.readLog(any()));
    });
  });

  test('DiscardNight stops and deletes the log', () async {
    when(() => capture.deleteLog(path)).thenAnswer((_) async => const Ok(null));
    expect((await DiscardNight(capture)()).isOk, isTrue);
    verifyInOrder([() => capture.stop(), () => capture.deleteLog(path)]);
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
