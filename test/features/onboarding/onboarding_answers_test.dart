import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/profile/domain/profile.dart';

void main() {
  group('targetsFrom', () {
    test('the goal is wake minus bed, across midnight', () {
      expect(
        targetsFrom(bedMinute: 23 * 60, wakeMinute: 7 * 60),
        const UserTargets(goalMinutes: 8 * 60, wakeTime: 7 * 60),
      );
      expect(
        targetsFrom(bedMinute: 60 + 30, wakeMinute: 9 * 60).goalMinutes,
        7 * 60 + 30,
      );
    });

    test('held to the goals offered at both ends', () {
      expect(
        targetsFrom(bedMinute: 3 * 60, wakeMinute: 4 * 60).goalMinutes,
        UserTargets.shortestGoal,
      );
      expect(
        targetsFrom(bedMinute: 20 * 60, wakeMinute: 12 * 60).goalMinutes,
        UserTargets.longestGoal,
      );
    });
  });

  test('the bed wheel offers 20:00 to 03:00, else the nearer end', () {
    for (final offered in [20 * 60, 23 * 60 + 55, 0, 3 * 60]) {
      expect(offeredBed(offered), offered);
    }
    expect(offeredBed(19 * 60 + 55), 20 * 60);
    expect(offeredBed(14 * 60), 20 * 60);
    expect(offeredBed(3 * 60 + 5), 3 * 60);
    expect(offeredBed(10 * 60), 3 * 60);
  });

  test('the wake wheel offers 04:00 to 12:00, else the nearer end', () {
    expect(offeredWake(6 * 60 + 45), 6 * 60 + 45);
    expect(offeredWake(3 * 60 + 55), 4 * 60);
    expect(offeredWake(12 * 60 + 5), 12 * 60);
  });

  test('the wheels start at 23:00 and 07:00', () {
    expect(defaultBed, 23 * 60);
    expect(defaultWake, 7 * 60);
  });

  test('age and birth year', () {
    expect(birthYearFor(36, 2026), 1990);
    expect(ageFor(1990, 2026), 36);
    expect(ageFor(null, 2026), defaultAge);
    expect(ageFor(2020, 2026), youngestAge);
  });

  test('the wheel offers 16 to 99, the terms\' minimum age', () {
    expect(youngestAge, 16);
    expect(oldestAge, 99);
    expect(ageFor(2010, 2026), 16);
    expect(birthYearFor(youngestAge, 2026), 2010);
  });

  group('profile', () {
    const asked = OnboardingAnswers(
      bedMinute: 23 * 60,
      wakeMinute: 7 * 60,
      sex: SexAnswer.male,
      birthYear: 1980,
    );

    test('none until bed, wake and the watch are known', () {
      expect(const OnboardingAnswers().profile, isNull);
      expect(asked.profile, isNull);
      expect(asked.copyWith(watch: WatchAnswer.other).profile, isNotNull);
    });

    test('"Prefer not to say" leaves sex out', () {
      final profile = asked
          .copyWith(sex: SexAnswer.notSaid, watch: WatchAnswer.phoneOnly)
          .profile!;
      expect(profile.sex, isNull);
      expect(profile.birthYear, 1980);
      expect(profile.wearable, isFalse);
      expect(
        asked.copyWith(watch: WatchAnswer.phoneOnly).profile!.sex,
        Sex.male,
      );
    });

    test('a watch found in Health is a wearable', () {
      const found = OnboardingAnswers(
        bedMinute: 23 * 60,
        wakeMinute: 7 * 60,
        watchFound: true,
      );
      expect(found.wearable, isTrue);
      expect(found.profile!.sleepGoalMinutes, 8 * 60);
    });
  });
}
