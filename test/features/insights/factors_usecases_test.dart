import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/health/domain/day_activity.dart';
import 'package:good_night/features/health/domain/health_usecases.dart';
import 'package:good_night/features/insights/domain/factors.dart';
import 'package:good_night/features/insights/domain/factors_usecases.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_repository.dart';
import 'package:good_night/features/night/domain/night_tag.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:mocktail/mocktail.dart';

import 'insights_fixtures.dart';

class _MockNights extends Mock implements NightRepository {}

class _MockActivity extends Mock implements ReadDayActivity {}

class _MockPicked extends Mock implements GetPickedTags {}

void main() {
  DateTime d(int month, int day) => DateTime.utc(2026, month, day);
  // A local time, so its date is 7 December in any zone.
  final now = DateTime(2026, 12, 7, 12);
  late _MockNights nights;
  late _MockActivity activity;
  late _MockPicked picked;
  late StreamController<List<Night>> stored;

  setUpAll(() => registerFallbackValue((first: d(1, 1), last: d(1, 1))));

  setUp(() {
    nights = _MockNights();
    activity = _MockActivity();
    picked = _MockPicked();
    stored = StreamController();
    when(() => nights.watchSince(any())).thenAnswer((_) => stored.stream);
    when(() => activity(any())).thenAnswer((_) async => const Ok([]));
    when(() => picked()).thenAnswer((_) async => const Ok({}));
  });

  tearDown(() => stored.close());

  WatchFactors watch() =>
      WatchFactors(nights, activity, picked, now: () => now);

  /// Five nights tagged [tag], waking 3 to 7 December, and five without.
  List<Night> split(NightTag tag) => [
    for (var day = 7; day > 2; day--)
      insightsNight(d(12, day), score: 70).withTags({tag}, updatedAt: now),
    for (var day = 2; day > 0; day--) insightsNight(d(12, day)),
    for (var day = 30; day > 27; day--) insightsNight(d(11, day)),
  ];

  test('reads 90 days of nights and their days before once', () async {
    final out = watch()();
    final first = out.first;
    await pumpEventQueue();
    stored.add(const []);
    await first;

    verify(() => nights.watchSince(d(9, 9))).called(1);
    verify(() => activity((first: d(9, 8), last: d(12, 7)))).called(1);
  });

  test('a summary each time the nights change, picked tags first', () async {
    when(() => picked()).thenAnswer((_) async => const Ok({NightTag.stress}));
    final summaries = <FactorsSummary>[];
    final subscription = watch()().listen(summaries.add);
    await pumpEventQueue();

    stored
      ..add(const [])
      ..add(split(NightTag.alcohol));
    await pumpEventQueue();

    expect(summaries, hasLength(2));
    expect(summaries[0].ready, isEmpty);
    expect(summaries[0].gatheringTags.first, NightTag.stress);
    expect(summaries[1].ready.single.factor, const TagFactor(NightTag.alcohol));
    expect(summaries[1].gatheringTags.first, NightTag.stress);
    verify(() => activity(any())).called(1);
    await subscription.cancel();
  });

  test('goes on without the activity when it is not read', () async {
    when(() => activity(any()))
        .thenAnswer((_) async => const Err(UnknownFailure()));
    final out = watch()();
    final first = out.first;
    await pumpEventQueue();
    stored.add(split(NightTag.alcohol));

    expect((await first).ready, hasLength(1));
  });

  test('activity of the day before counts as a factor', () async {
    // Active days before the December nights, quiet ones before November's.
    final stepsBefore = [
      for (var day = 6; day > 1; day--)
        DayActivity(day: d(12, day), steps: 12000),
      for (var day = 29; day > 24; day--)
        DayActivity(day: d(11, day), steps: 3000),
    ];
    when(() => activity(any())).thenAnswer((_) async => Ok(stepsBefore));
    final out = watch()();
    final first = out.first;
    await pumpEventQueue();
    stored.add([
      for (var day = 7; day > 2; day--) insightsNight(d(12, day)),
      for (var day = 30; day > 25; day--) insightsNight(d(11, day)),
    ]);

    expect((await first).ready.single.factor, ActivityFactor.activeDay);
  });

  test('passes on the nights store failing', () async {
    final out = watch()();
    final error = expectLater(out, emitsError(isA<StateError>()));
    await pumpEventQueue();
    stored.addError(StateError('closed'));
    await error;
  });
}
