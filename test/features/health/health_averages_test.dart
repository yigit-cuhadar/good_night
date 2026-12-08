import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/features/health/domain/health_averages.dart';
import 'package:good_night/features/health/domain/health_usecases.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockNights extends Mock implements NightRepository {}

final today = DateTime.utc(2026, 12, 7);

DateTime _day(int back) => DateTime.utc(2026, 12, 7 - back);

/// A night waking [back] days before today at [wake], in bed from [bed] the
/// evening before (from noon on) or that morning, in UTC+1; minutes after
/// local midnight. [staged] gives it light, deep and REM minutes.
Night night(
  int back, {
  int bed = 23 * 60,
  int wake = 7 * 60,
  NightSource source = NightSource.health,
  bool staged = true,
  String? sourceName = 'Apple Watch',
}) {
  const offset = Duration(hours: 1);
  final day = _day(back);
  final localBed = DateTime.utc(
    day.year,
    day.month,
    day.day - (bed >= 12 * 60 ? 1 : 0),
  ).add(Duration(minutes: bed));
  final start = localBed.subtract(offset);
  final end = day.add(Duration(minutes: wake)).subtract(offset);
  return Night(
    day: day,
    start: start,
    startOffset: offset,
    end: end,
    endOffset: offset,
    source: source,
    minutesAsleep: end.difference(start).inMinutes,
    awakeMinutes: staged ? 20 : null,
    lightMinutes: staged ? 280 : null,
    deepMinutes: staged ? 70 : null,
    remMinutes: staged ? 90 : null,
    score: const SleepScore(
      total: 80,
      partial: false,
      duration: 40,
      efficiency: null,
      continuity: null,
      latency: null,
      regularity: 15,
    ),
    scoreVersion: SleepConstants.scoreVersion,
    sourceName: sourceName,
    updatedAt: DateTime.utc(2026, 12, 7),
  );
}

void main() {
  group('healthAverages', () {
    test('bed and wake are circular means, across midnight', () {
      final averages = healthAverages([
        night(1, bed: 23 * 60 + 30, wake: 7 * 60 + 30),
        night(2, bed: 30, wake: 6 * 60 + 30),
        night(3, bed: 0, wake: 7 * 60),
      ], today)!;
      expect(averages.bedMinute, 0);
      expect(averages.wakeMinute, 7 * 60);
    });

    test('an evening that leans late averages before midnight', () {
      final averages = healthAverages([
        night(1, bed: 22 * 60 + 30),
        night(2, bed: 23 * 60 + 30),
        night(3, bed: 23 * 60 + 45),
        night(4, bed: 15),
      ], today)!;
      expect(averages.bedMinute, 23 * 60 + 30);
    });

    test('times are rounded to the wheels\' five minutes', () {
      final averages = healthAverages([
        night(1, bed: 23 * 60 + 6, wake: 6 * 60 + 58),
        night(2, bed: 23 * 60 + 6, wake: 6 * 60 + 58),
        night(3, bed: 23 * 60 + 6, wake: 6 * 60 + 58),
      ], today)!;
      expect(averages.bedMinute, 23 * 60 + 5);
      expect(averages.wakeMinute, 7 * 60);
    });

    test('the nights counted and their mean time asleep', () {
      final averages = healthAverages([
        night(1, bed: 23 * 60, wake: 7 * 60),
        night(2, bed: 23 * 60 + 30, wake: 6 * 60),
        night(3, bed: 0, wake: 6 * 60 + 41),
      ], today)!;
      expect(averages.nights, 3);
      // 480, 390 and 401 minutes.
      expect(averages.asleepMinutes, 424);
    });

    test('too few nights give none', () {
      expect(healthAverages([night(1), night(2)], today), isNull);
      expect(healthAverages(const [], today), isNull);
    });

    test('only Health\'s nights count, merged ones too, within 30 days', () {
      final nights = [
        night(1, source: NightSource.phone),
        night(2, source: NightSource.manual),
        night(3),
        night(4, source: NightSource.merged),
        night(30),
      ];
      expect(healthAverages(nights, today), isNull);
      expect(healthAverages([...nights, night(29)], today), isNotNull);
    });

    test('a night with stages is a watch', () {
      expect(
        healthAverages([
          night(1, staged: false),
          night(2, staged: false),
          night(3),
        ], today)!.watchFound,
        isTrue,
      );
      expect(
        healthAverages([
          for (final back in [1, 2, 3])
            night(back, staged: false, sourceName: 'iPhone'),
        ], today)!.watchFound,
        isFalse,
      );
    });

    test('the newest night names the source', () {
      final averages = healthAverages([
        night(3, sourceName: 'iPhone'),
        night(1, sourceName: 'Apple Watch'),
        night(2, sourceName: 'Oura'),
      ], today)!;
      expect(averages.sourceName, 'Apple Watch');
    });

    test('the last 14 days are drawn oldest first, gaps as none', () {
      final averages = healthAverages([
        night(0, bed: 23 * 60, wake: 7 * 60),
        night(2, bed: 22 * 60 + 40, wake: 6 * 60 + 15),
        night(13),
        night(20),
      ], today)!;
      expect(averages.recent, hasLength(HealthAverages.chartDays));
      expect(averages.recent.first, (bed: 23 * 60, wake: 7 * 60));
      expect(averages.recent[11], (bed: 22 * 60 + 40, wake: 6 * 60 + 15));
      expect(averages.recent[12], isNull);
      expect(averages.recent.last, (bed: 23 * 60, wake: 7 * 60));
      expect(averages.recent.nonNulls, hasLength(3));
    });
  });

  group('GetHealthAverages', () {
    late _MockNights nights;

    setUpAll(() => registerFallbackValue(DateTime(0)));

    setUp(() => nights = _MockNights());

    GetHealthAverages build() =>
        GetHealthAverages(nights, now: () => DateTime(2026, 12, 7, 21));

    test('reads the nights of the last 30 wake days', () async {
      when(() => nights.watchSince(any()))
          .thenAnswer((_) => Stream.value([night(1), night(2), night(3)]));
      final read = await build()();
      expect(read.valueOrNull?.bedMinute, 23 * 60);
      verify(() => nights.watchSince(DateTime.utc(2026, 11, 8))).called(1);
    });

    test('a failed read is a failure', () async {
      when(() => nights.watchSince(any()))
          .thenAnswer((_) => Stream.error(const UnknownFailure('disk')));
      expect((await build()()).failureOrNull, isA<UnknownFailure>());
    });
  });
}
