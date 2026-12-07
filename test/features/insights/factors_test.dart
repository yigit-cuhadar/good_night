import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/features/health/domain/day_activity.dart';
import 'package:good_night/features/insights/domain/factors.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_tag.dart';

import 'insights_fixtures.dart';

void main() {
  final today = DateTime.utc(2026, 12, 7);
  DateTime ago(int days) => DateTime.utc(2026, 12, 7 - days);

  /// [withIt] nights tagged [tag] (score 70, 400 minutes), then [without]
  /// untagged ones (score 80, 460 minutes), one a day back from today.
  ({List<Night> nights, Map<DateTime, Set<NightTag>> tags}) split(
    int withIt,
    int without, {
    NightTag tag = NightTag.alcohol,
  }) {
    final nights = [
      for (var i = 0; i < withIt; i++)
        insightsNight(ago(i), score: 70, minutesAsleep: 400),
      for (var i = withIt; i < withIt + without; i++)
        insightsNight(ago(i), score: 80, minutesAsleep: 460),
    ];
    return (
      nights: nights,
      tags: {
        for (var i = 0; i < withIt; i++) ago(i): {tag},
      },
    );
  }

  /// [nights] with the [tags] of their days.
  List<Night> tagged(List<Night> nights, Map<DateTime, Set<NightTag>> tags) => [
    for (final n in nights)
      n.withTags(tags[n.day] ?? const {}, updatedAt: n.updatedAt),
  ];

  FactorsSummary summary(
    List<Night> nights, {
    Map<DateTime, Set<NightTag>> tags = const {},
    List<DayActivity> activity = const [],
    Set<NightTag> picked = const {},
  }) => factorsSummary(
    tagged(nights, tags),
    activity: activity,
    today: today,
    picked: picked,
  );

  List<FactorResult> results(
    List<Night> nights, {
    Map<DateTime, Set<NightTag>> tags = const {},
    List<DayActivity> activity = const [],
  }) => summary(nights, tags: tags, activity: activity).ready;

  group('thresholds', () {
    test('four nights with a tag are too few, five are enough', () {
      final four = split(4, 5);
      expect(results(four.nights, tags: four.tags), isEmpty);
      final five = split(5, 5);
      expect(
        results(five.nights, tags: five.tags).single.factor,
        const TagFactor(NightTag.alcohol),
      );
    });

    test('four nights without a tag are too few, five are enough', () {
      final four = split(5, 4);
      expect(results(four.nights, tags: four.tags), isEmpty);
      final five = split(5, 5);
      expect(results(five.nights, tags: five.tags), hasLength(1));
    });

    test('only the last 90 days count, today included', () {
      final nights = [
        for (var i = 0; i < 5; i++) insightsNight(ago(i)),
        for (var i = 85; i < 90; i++) insightsNight(ago(i)),
        insightsNight(ago(90)),
      ];
      final tags = {
        for (var i = 85; i <= 90; i++) ago(i): {NightTag.stress},
      };
      expect(results(nights, tags: tags).single.nightsWith, 5);
    });

    test('a night after today does not count', () {
      final s = split(5, 5);
      final tomorrow = DateTime.utc(2026, 12, 8);
      final nights = [...s.nights, insightsNight(tomorrow)];
      final tags = {
        ...s.tags,
        tomorrow: {NightTag.alcohol},
      };
      expect(results(nights, tags: tags).single.nightsWith, 5);
    });

    test('interrupted nights do not count', () {
      final s = split(5, 5);
      final nights = [...s.nights, insightsNight(ago(20), interrupted: true)];
      final tags = {
        ...s.tags,
        ago(20): {NightTag.alcohol},
      };
      expect(results(nights, tags: tags).single.nightsWith, 5);
    });

    test('no nights give no factors', () {
      expect(results([]), isEmpty);
    });
  });

  test('gives the mean differences, with minus without', () {
    final nights = [
      for (var i = 0; i < 5; i++)
        insightsNight(ago(i), score: 60 + i, minutesAsleep: 400 + i * 10),
      for (var i = 5; i < 11; i++)
        insightsNight(ago(i), score: 80, minutesAsleep: 480),
    ];
    final tags = {
      for (var i = 0; i < 5; i++) ago(i): {NightTag.caffeineLate, NightTag.nap},
    };
    final r = results(nights, tags: tags);
    expect(r.map((f) => f.factor), const [
      TagFactor(NightTag.caffeineLate),
      TagFactor(NightTag.nap),
    ]);
    expect(r.first.nightsWith, 5);
    expect(r.first.nightsWithout, 6);
    expect(r.first.scoreDifference, closeTo(62 - 80, 1e-9));
    expect(r.first.minutesAsleepDifference, closeTo(420 - 480, 1e-9));
  });

  group('activity', () {
    final night = insightsNight(today, bed: 23 * 60);
    DayActivity day({int steps = 3000, List<Workout> workouts = const []}) =>
        DayActivity(day: ago(1), steps: steps, workouts: workouts);
    Workout endingBeforeBed(Duration gap) => Workout(
      start: night.start.subtract(gap + const Duration(hours: 1)),
      end: night.start.subtract(gap),
    );

    test('an active day has at least 10,000 steps', () {
      expect(activityFactors(night, day(steps: 9999)), isEmpty);
      expect(activityFactors(night, day(steps: 10000)), {
        ActivityFactor.activeDay,
      });
    });

    test('a workout ending within three hours of bed is late', () {
      expect(
        activityFactors(
          night,
          day(workouts: [endingBeforeBed(const Duration(hours: 2))]),
        ),
        {ActivityFactor.workout, ActivityFactor.lateWorkout},
      );
      expect(
        activityFactors(
          night,
          day(workouts: [endingBeforeBed(const Duration(hours: 3))]),
        ),
        {ActivityFactor.workout},
      );
    });

    test('a workout reaches the results', () {
      final nights = [
        for (var i = 0; i < 10; i++)
          insightsNight(ago(i), score: i < 5 ? 75 : 85),
      ];
      final activity = [
        for (var i = 0; i < 10; i++)
          DayActivity(
            day: ago(i + 1),
            steps: 2000,
            workouts: [
              if (i < 5)
                Workout(
                  start: nights[i].start.subtract(const Duration(hours: 6)),
                  end: nights[i].start.subtract(const Duration(hours: 5)),
                ),
            ],
          ),
      ];
      final r = results(nights, activity: activity);
      expect(r.single.factor, ActivityFactor.workout);
      expect(r.single.scoreDifference, closeTo(-10, 1e-9));
    });

    test('nights without activity count neither with nor without', () {
      final nights = [for (var i = 0; i < 14; i++) insightsNight(ago(i))];
      // Activity is the day before each night; only ten nights have it.
      final activity = [
        for (var i = 0; i < 10; i++)
          DayActivity(day: ago(i + 1), steps: i < 5 ? 12000 : 2000),
      ];
      final r = results(nights, activity: activity);
      expect(r.single.factor, ActivityFactor.activeDay);
      expect(r.single.nightsWith, 5);
      expect(r.single.nightsWithout, 5);
    });
  });

  group('order', () {
    test('ready factors go by the size of their score difference', () {
      // Nap nights score 70, alcohol nights 60 against 80 without.
      final nights = [
        for (var i = 0; i < 5; i++) insightsNight(ago(i), score: 70),
        for (var i = 5; i < 10; i++) insightsNight(ago(i), score: 60),
        for (var i = 10; i < 20; i++) insightsNight(ago(i), score: 80),
      ];
      final tags = {
        for (var i = 0; i < 5; i++) ago(i): {NightTag.nap},
        for (var i = 5; i < 10; i++) ago(i): {NightTag.alcohol},
      };
      expect(results(nights, tags: tags).map((r) => r.factor), const [
        TagFactor(NightTag.alcohol),
        TagFactor(NightTag.nap),
      ]);
    });

    test('the picked tags come first', () {
      final nights = [
        for (var i = 0; i < 5; i++) insightsNight(ago(i), score: 70),
        for (var i = 5; i < 10; i++) insightsNight(ago(i), score: 60),
        for (var i = 10; i < 20; i++) insightsNight(ago(i), score: 80),
      ];
      final tags = {
        for (var i = 0; i < 5; i++) ago(i): {NightTag.nap},
        for (var i = 5; i < 10; i++) ago(i): {NightTag.alcohol},
      };
      expect(
        summary(
          nights,
          tags: tags,
          picked: {NightTag.nap},
        ).ready.map((r) => r.factor),
        const [TagFactor(NightTag.nap), TagFactor(NightTag.alcohol)],
      );
    });
  });

  group('gathering', () {
    test('lists the factors with a night, nearest to ready first', () {
      // 12 nights: stress on 2, alcohol on 4, screen in bed on 11.
      final nights = [for (var i = 0; i < 12; i++) insightsNight(ago(i))];
      final tags = {
        for (var i = 0; i < 12; i++)
          ago(i): {
            if (i < 2) NightTag.stress,
            if (i < 4) NightTag.alcohol,
            if (i < 11) NightTag.screenInBed,
          },
      };
      final s = summary(nights, tags: tags);
      expect(s.ready, isEmpty);
      expect(s.gathering, const [
        FactorProgress(
          factor: TagFactor(NightTag.alcohol),
          nightsWith: 4,
          nightsWithout: 8,
        ),
        FactorProgress(
          factor: TagFactor(NightTag.stress),
          nightsWith: 2,
          nightsWithout: 10,
        ),
        FactorProgress(
          factor: TagFactor(NightTag.screenInBed),
          nightsWith: 11,
          nightsWithout: 1,
        ),
      ]);
      expect(s.gathering.last.missing, (withIt: false, nights: 1));
      expect(s.gatheringTags, NightTag.values);
    });

    test('a ready tag is not among the gathering tags', () {
      final s = split(5, 5);
      final result = summary(s.nights, tags: s.tags);
      expect(result.gatheringTags, isNot(contains(NightTag.alcohol)));
      expect(result.gatheringTags, hasLength(NightTag.values.length - 1));
      expect(result.gathering, isEmpty);
    });
  });
}
