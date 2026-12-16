import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_sun/sun.dart';
import 'package:forge_core/forge_core.dart';
import 'package:mocktail/mocktail.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/alarm/data/drift_alarm_settings_repository.dart';
import 'package:good_night/features/alarm/domain/alarm_settings.dart';
import 'package:good_night/features/alarm/domain/alarm_usecases.dart';
import 'package:good_night/features/night/data/drift_first_night_repository.dart';
import 'package:good_night/features/night/data/drift_sleep_targets_repository.dart';
import 'package:good_night/features/night/data/drift_night_repository.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_events.dart';
import 'package:good_night/features/night/domain/night_tag.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/onboarding/data/drift_onboarding_repository.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/profile/domain/profile.dart';

import '../analytics/recording_telemetry.dart';
import '../sun/sun_fakes.dart';
import 'night_fixtures.dart';

import 'package:good_night/features/night/domain/sleep_targets.dart';

/// The DST tests need a zone that moves its clocks on the EU dates, such
/// as `TZ=Europe/Berlin flutter test`, which CI sets. Elsewhere they are
/// skipped, except on CI, where they then fail rather than go unrun.
final euDst =
    DateTime(2026, 3, 28, 23).timeZoneOffset !=
        DateTime(2026, 3, 29, 7).timeZoneOffset &&
    DateTime(2026, 10, 24, 23).timeZoneOffset !=
        DateTime(2026, 10, 25, 7).timeZoneOffset;
final needsEuDst = euDst || Platform.environment.containsKey('CI')
    ? false
    : 'needs a zone with EU daylight saving (TZ=Europe/Berlin)';

class _MockRecordNightKept extends Mock implements RecordNightKept {}

class _MockFirstNight extends Mock implements FirstNightRepository {}

void main() {
  final now = DateTime.utc(2026, 12, 5, 12);
  late AppDatabase db;
  late DriftNightRepository nights;
  late AddManualNight add;
  late EditManualNight edit;
  late GetScoringTargets targets;
  late _MockRecordNightKept kept;

  setUpAll(() {
    registerFallbackValue((
      before: null,
      night: manualNight(DateTime.utc(2026, 12, 4)),
      heard: null,
    ));
    registerFallbackValue(NightSource.phone);
  });

  setUp(() {
    kept = _MockRecordNightKept();
    when(() => kept(any())).thenAnswer((_) async {});
    db = AppDatabase(NativeDatabase.memory());
    nights = DriftNightRepository(db);
    targets = GetScoringTargets(
      DriftSleepTargetsRepository(db),
      DriftAlarmSettingsRepository(db),
    );
    add = AddManualNight(nights, targets, noSun(), kept, now: () => now);
    edit = EditManualNight(nights, targets, noSun(), now: () => now);
  });

  tearDown(() => db.close());

  NightInvalid? invalid(Result<Object?> result) =>
      NightInvalid.of(result.failureOrNull!);

  group('AddManualNight', () {
    List<NightSource> keptSources() => [
      for (final k in verify(() => kept(captureAny())).captured)
        (k as KeptNight).night.source,
    ];

    test('keeps the sunrise and sunset of the wake day', () async {
      final sun = sunAt(lisbon);
      final withSun = AddManualNight(
        nights,
        targets,
        sun,
        kept,
        now: () => now,
      );
      final night = (await withSun((
        bed: DateTime(2026, 12, 3, 23, 30),
        wake: DateTime(2026, 12, 4, 6, 45),
      ))).valueOrNull!;

      verify(() => sun(DateTime.utc(2026, 12, 4))).called(1);
      final day = (await sun(DateTime.utc(2026, 12, 4))).valueOrNull!;
      expect(night.sunrise, day.sunrise);
      expect(night.sunset, day.sunset);
      expect(
        (night.civilDawn, night.civilDusk),
        (day.civilDawn, day.civilDusk),
      );
      expect(night.civilDawn, isNotNull);
      expect((await nights.get(night.day)).valueOrNull, night);
    });

    test('is kept without the sun when it cannot be read', () async {
      final sun = MockSunOfDay();
      when(() => sun(any()))
          .thenAnswer((_) async => const Err(UnknownFailure('disk')));
      final night =
          (await AddManualNight(nights, targets, sun, kept, now: () => now)((
            bed: DateTime(2026, 12, 3, 23, 30),
            wake: DateTime(2026, 12, 4, 6, 45),
          ))).valueOrNull!;
      expect(night.sunrise, isNull);
      expect((await nights.get(night.day)).isOk, isTrue);
    });

    test('a night across midnight belongs to the day of the wake', () async {
      final bed = DateTime(2026, 12, 3, 23, 30);
      final wake = DateTime(2026, 12, 4, 6, 45);
      final result = await add((bed: bed, wake: wake));

      final night = result.valueOrNull!;
      expect(night.day, DateTime.utc(2026, 12, 4));
      expect(night.start, bed.toUtc());
      expect(night.startOffset, bed.timeZoneOffset);
      expect(night.end, wake.toUtc());
      expect(night.endOffset, wake.timeZoneOffset);
      expect(night.localStart, DateTime.utc(2026, 12, 3, 23, 30));
      expect(night.localEnd, DateTime.utc(2026, 12, 4, 6, 45));
      expect(night.minutesAsleep, 435);
      expect(night.source, NightSource.manual);
      expect(night.edited, isFalse);
      expect(night.updatedAt, now);
      expect(night.timeline, isEmpty);
      expect((await nights.get(night.day)).valueOrNull, night);
    });

    test('scores on duration and regularity against the targets', () async {
      final result = await add((
        bed: DateTime(2026, 12, 3, 23, 30),
        wake: DateTime(2026, 12, 4, 6, 45),
      ));

      // Duration: 435 of 480 minutes, zero at 240: 195 / 240 * 40 = 32.5.
      // Regularity, against the target bed 22:30 (07:00 less the 30-minute
      // window and 8 h): bed 60 and wake 15 minutes off, mean 37.5, full
      // at 15 and zero at 120: 82.5 / 105 * 15 = 11.79. Partial: 44.29 / 55.
      final score = result.valueOrNull!.score;
      expect(score.partial, isTrue);
      expect(score.duration, 32.5);
      expect(score.regularity, closeTo(11.79, 0.01));
      expect(score.efficiency, isNull);
      expect(score.total, 81);
    });

    test('regularity measures against the target bed of the stored targets '
        'and window', () async {
      await db
          .into(db.settings)
          .insert(
            SettingsCompanion.insert(
              key: DriftSleepTargetsRepository.key,
              value: '{"goalMinutes": 420, "wakeTime": 405}',
            ),
          );
      await DriftAlarmSettingsRepository(db)
          .save(const AlarmSettings(window: Duration(minutes: 45)));
      // 06:45 less 45 minutes and 7 h: 23:00.
      final result = await add((
        bed: DateTime(2026, 12, 3, 23),
        wake: DateTime(2026, 12, 4, 6, 45),
      ));

      expect(result.valueOrNull!.score.regularity, 15);
    });

    test('an afternoon nap stays on its own day', () async {
      final result = await add((
        bed: DateTime(2026, 12, 4, 13),
        wake: DateTime(2026, 12, 4, 15),
      ));

      expect(result.valueOrNull!.day, DateTime.utc(2026, 12, 4));
      expect(result.valueOrNull!.minutesAsleep, 120);
    });

    test(
      'a night over the spring change is an hour shorter',
      skip: needsEuDst,
      () async {
        final result = await add((
          bed: DateTime(2026, 3, 28, 23),
          wake: DateTime(2026, 3, 29, 7),
        ));

        final night = result.valueOrNull!;
        expect(night.day, DateTime.utc(2026, 3, 29));
        expect(night.minutesAsleep, 420);
        expect(night.endOffset - night.startOffset, const Duration(hours: 1));
        expect(night.localStart, DateTime.utc(2026, 3, 28, 23));
        expect(night.localEnd, DateTime.utc(2026, 3, 29, 7));
        // Duration 30 of 40 and regularity 15 of 15: 45 / 55.
        expect(night.score.total, 82);
      },
    );

    test(
      'a night over the autumn change is an hour longer',
      skip: needsEuDst,
      () async {
        final result = await add((
          bed: DateTime(2026, 10, 24, 23),
          wake: DateTime(2026, 10, 25, 7),
        ));

        expect(result.valueOrNull!.minutesAsleep, 540);
        expect(result.valueOrNull!.day, DateTime.utc(2026, 10, 25));
      },
    );

    test('refuses a wake not after the bed', () async {
      final same = await add((
        bed: DateTime(2026, 12, 4, 7),
        wake: DateTime(2026, 12, 4, 7),
      ));
      final before = await add((
        bed: DateTime(2026, 12, 4, 7),
        wake: DateTime(2026, 12, 4, 6),
      ));

      expect(invalid(same), NightInvalid.wakeNotAfterBed);
      expect(invalid(before), NightInvalid.wakeNotAfterBed);
    });

    test('takes 16 hours and refuses more', () async {
      final sixteen = await add((
        bed: DateTime(2026, 12, 3, 15),
        wake: DateTime(2026, 12, 4, 7),
      ));
      final longer = await add((
        bed: DateTime(2026, 12, 2, 14, 59),
        wake: DateTime(2026, 12, 3, 7),
      ));

      expect(sixteen.isOk, isTrue);
      expect(invalid(longer), NightInvalid.tooLong);
    });

    test('refuses a wake in the future', () async {
      final wake = now.toLocal().add(const Duration(minutes: 1));
      final result = await add((
        bed: wake.subtract(const Duration(hours: 2)),
        wake: wake,
      ));

      expect(invalid(result), NightInvalid.inFuture);
    });

    test('refuses a second night on the same day', () async {
      await add((
        bed: DateTime(2026, 12, 3, 23),
        wake: DateTime(2026, 12, 4, 7),
      ));
      final nap = await add((
        bed: DateTime(2026, 12, 4, 13),
        wake: DateTime(2026, 12, 4, 14),
      ));

      expect(invalid(nap), NightInvalid.dayTaken);
      expect(keptSources(), [NightSource.manual]);
    });

    test('logs a manual night kept', () async {
      await add((
        bed: DateTime(2026, 12, 3, 23),
        wake: DateTime(2026, 12, 4, 7),
      ));

      expect(keptSources(), [NightSource.manual]);
    });

    test('logs nothing for a night refused', () async {
      await add((
        bed: DateTime(2026, 12, 4, 7),
        wake: DateTime(2026, 12, 3, 23),
      ));

      verifyNever(() => kept(any()));
    });

    test('may add on a day whose night was deleted', () async {
      await add((
        bed: DateTime(2026, 12, 3, 23),
        wake: DateTime(2026, 12, 4, 7),
      ));
      await DeleteNight(nights)(DateTime.utc(2026, 12, 4));

      final again = await add((
        bed: DateTime(2026, 12, 3, 22),
        wake: DateTime(2026, 12, 4, 6),
      ));

      expect(again.isOk, isTrue);
    });
  });

  group('RecordNightKept', () {
    late RecordingTelemetry telemetry;
    late RecordNightKept record;
    final day = DateTime.utc(2026, 12, 4);
    Night of(NightSource source) => _withSource(manualNight(day), source);
    KeptNight keptAs(NightSource source, {NightSource? before}) =>
        (before: before, night: of(source), heard: null);
    List<String> keptSources() => [
      for (final p in telemetry.of('night_kept')) p['source']! as String,
    ];

    setUp(() {
      telemetry = RecordingTelemetry();
      record = RecordNightKept(
        Analytics(telemetry),
        DriftFirstNightRepository(db),
      );
    });

    test('logs a new night with its source', () async {
      await record(keptAs(NightSource.health));

      expect(keptSources(), ['health']);
    });

    test('logs a night whose source changed: replaced or merged', () async {
      await record(keptAs(NightSource.phone, before: NightSource.manual));
      await record(keptAs(NightSource.merged, before: NightSource.phone));

      expect(keptSources(), ['phone', 'merged']);
    });

    test('logs nothing for a night written again with its source', () async {
      await record(keptAs(NightSource.health, before: NightSource.health));

      expect(telemetry.events, isEmpty);
    });

    test('logs first_night once, for the first night the phone measured; '
        'never for a manual night or a Health import', () async {
      await record(keptAs(NightSource.manual));
      await record(keptAs(NightSource.health));
      await record(keptAs(NightSource.merged, before: NightSource.phone));
      expect(telemetry.of('first_night'), isEmpty);

      await record(keptAs(NightSource.phone));
      // Another launch, the flag read from the database.
      await RecordNightKept(
        Analytics(telemetry),
        DriftFirstNightRepository(db),
      )(keptAs(NightSource.phone));

      expect(telemetry.of('first_night'), hasLength(1));
      expect(keptSources().where((s) => s == 'phone'), hasLength(2));
    });

    test(
      'logs first_night for a tracked night merged into a Health night',
      () async {
        await record(keptAs(NightSource.merged, before: NightSource.health));

        expect(telemetry.of('first_night'), hasLength(1));
      },
    );

    test('logs first_night once when two nights are kept at once', () async {
      await Future.wait([
        record(keptAs(NightSource.phone)),
        record(keptAs(NightSource.merged, before: NightSource.health)),
      ]);

      expect(telemetry.of('first_night'), hasLength(1));
    });

    test('logs no first_night when the flag cannot be read', () async {
      final flag = _MockFirstNight();
      when(() => flag.logged())
          .thenAnswer((_) async => const Err(UnknownFailure('disk')));

      await RecordNightKept(Analytics(telemetry), flag)(
        keptAs(NightSource.phone),
      );

      expect(keptSources(), ['phone']);
      expect(telemetry.of('first_night'), isEmpty);
      verifyNever(() => flag.markLogged());
    });

    test('logs no first_night when the flag cannot be kept', () async {
      final flag = _MockFirstNight();
      when(() => flag.logged()).thenAnswer((_) async => const Ok(false));
      when(() => flag.markLogged())
          .thenAnswer((_) async => const Err(UnknownFailure('disk')));

      await RecordNightKept(Analytics(telemetry), flag)(
        keptAs(NightSource.phone),
      );

      expect(telemetry.of('first_night'), isEmpty);
    });
  });

  group('EditManualNight', () {
    final day = DateTime.utc(2026, 12, 4);

    setUp(
      () =>
          add((bed: DateTime(2026, 12, 3, 23), wake: DateTime(2026, 12, 4, 7))),
    );

    test('gives the night new times on its day', () async {
      final result = await edit((
        day: day,
        bed: DateTime(2026, 12, 4, 0, 30),
        wake: DateTime(2026, 12, 4, 8),
      ));

      final night = result.valueOrNull!;
      expect(night.day, day);
      expect(night.minutesAsleep, 450);
      expect(night.edited, isTrue);
      expect((await nights.get(day)).valueOrNull, night);
    });

    test(
      'keeps its sun on its day, and takes the new day\'s on a move',
      () async {
        final sunny = (await nights.get(day)).valueOrNull!.withSun(
          SunDay(
            sunrise: DateTime.utc(2026, 12, 4, 7, 39),
            sunset: DateTime.utc(2026, 12, 4, 17, 14),
            civilDawn: DateTime.utc(2026, 12, 4, 7, 8),
            civilDusk: DateTime.utc(2026, 12, 4, 17, 45),
          ),
        );
        await nights.save(sunny);
        final sun = sunAt(lisbon);
        final editing = EditManualNight(nights, targets, sun, now: () => now);

        final same = (await editing((
          day: day,
          bed: DateTime(2026, 12, 4, 0, 30),
          wake: DateTime(2026, 12, 4, 8),
        ))).valueOrNull!;
        expect((same.sunrise, same.sunset), (sunny.sunrise, sunny.sunset));
        expect(
          (same.civilDawn, same.civilDusk),
          (sunny.civilDawn, sunny.civilDusk),
        );
        verifyNever(() => sun(any()));

        final moved = (await editing((
          day: day,
          bed: DateTime(2026, 12, 2, 23),
          wake: DateTime(2026, 12, 3, 7),
        ))).valueOrNull!;
        final there = (await sun(DateTime.utc(2026, 12, 3))).valueOrNull!;
        expect((moved.sunrise, moved.sunset), (there.sunrise, there.sunset));
        expect(moved.civilDusk, there.civilDusk);
      },
    );

    test('moves the night to a free day and tombstones the old', () async {
      final result = await edit((
        day: day,
        bed: DateTime(2026, 12, 2, 23),
        wake: DateTime(2026, 12, 3, 7),
      ));

      expect(result.valueOrNull!.day, DateTime.utc(2026, 12, 3));
      expect((await nights.get(day)).failureOrNull, isA<NotFoundFailure>());
      expect(
        (await nights.get(DateTime.utc(2026, 12, 3))).valueOrNull,
        result.valueOrNull,
      );
      expect(await db.select(db.nights).get(), hasLength(2));
    });

    test('refuses a move onto a taken day and keeps both', () async {
      await add((
        bed: DateTime(2026, 12, 2, 23),
        wake: DateTime(2026, 12, 3, 7),
      ));

      final result = await edit((
        day: day,
        bed: DateTime(2026, 12, 2, 22),
        wake: DateTime(2026, 12, 3, 6),
      ));

      expect(invalid(result), NightInvalid.dayTaken);
      expect((await nights.get(day)).valueOrNull!.edited, isFalse);
      expect(
        (await nights.get(DateTime.utc(2026, 12, 3))).valueOrNull!.localEnd,
        DateTime.utc(2026, 12, 3, 7),
      );
    });

    test('validates the new times', () async {
      final result = await edit((
        day: day,
        bed: DateTime(2026, 12, 4, 8),
        wake: DateTime(2026, 12, 4, 7),
      ));

      expect(invalid(result), NightInvalid.wakeNotAfterBed);
    });

    test('a missing day is NotFound', () async {
      final result = await edit((
        day: DateTime.utc(2026, 11, 1),
        bed: DateTime(2026, 10, 31, 23),
        wake: DateTime(2026, 11, 1, 7),
      ));

      expect(result.failureOrNull, isA<NotFoundFailure>());
    });

    test('refuses a night that was not entered by hand', () async {
      final tracked = manualNight(DateTime.utc(2026, 11, 20));
      await nights.save(
        Night(
          day: tracked.day,
          start: tracked.start,
          startOffset: tracked.startOffset,
          end: tracked.end,
          endOffset: tracked.endOffset,
          source: NightSource.phone,
          minutesAsleep: tracked.minutesAsleep,
          score: tracked.score,
          scoreVersion: tracked.scoreVersion,
          updatedAt: tracked.updatedAt,
        ),
      );

      final result = await edit((
        day: tracked.day,
        bed: DateTime(2026, 11, 19, 23),
        wake: DateTime(2026, 11, 20, 7),
      ));

      expect(invalid(result), NightInvalid.notManual);
    });
  });

  test('EditManualNight keeps the night\'s tags', () async {
    final day = DateTime.utc(2026, 12, 4);
    await add((bed: DateTime(2026, 12, 3, 23), wake: DateTime(2026, 12, 4, 7)));
    await SetNightTags(nights, now: () => now)((
      day: day,
      tags: {NightTag.nap},
    ));
    final edited = await edit((
      day: day,
      bed: DateTime(2026, 12, 4, 0, 30),
      wake: DateTime(2026, 12, 4, 8),
    ));
    expect(edited.valueOrNull!.tags, {NightTag.nap});
  });

  group('SetNightTags', () {
    test('sets the tags of a day\'s night', () async {
      final day = DateTime.utc(2026, 12, 4);
      await add((
        bed: DateTime(2026, 12, 3, 23),
        wake: DateTime(2026, 12, 4, 7),
      ));
      final later = now.add(const Duration(hours: 1));
      final set = await SetNightTags(nights, now: () => later)((
        day: day,
        tags: {NightTag.alcohol, NightTag.stress},
      ));
      expect(set.valueOrNull!.tags, {NightTag.alcohol, NightTag.stress});
      expect(set.valueOrNull!.updatedAt, later);
      expect((await nights.get(day)).valueOrNull, set.valueOrNull);
    });

    test('a day without a night is NotFound', () async {
      final set = await SetNightTags(nights)((
        day: DateTime.utc(2026, 12, 4),
        tags: {NightTag.nap},
      ));
      expect(set.failureOrNull, isA<NotFoundFailure>());
    });
  });

  test("GetPickedTags gives the tags of onboarding's answers", () async {
    final onboarding = DriftOnboardingRepository(db);
    final picked = GetPickedTags(onboarding);
    expect((await picked()).valueOrNull, isEmpty);
    await onboarding.save(
      const Onboarding(
        answers: OnboardingAnswers(
          factors: {
            SleepFactor.caffeine,
            SleepFactor.lateScreens,
            SleepFactor.noise,
          },
        ),
      ),
    );
    expect((await picked()).valueOrNull, {
      NightTag.caffeineLate,
      NightTag.screenInBed,
    });
  });

  test('tagOrder puts the picked tags first', () {
    expect(tagOrder({NightTag.unwell, NightTag.alcohol}), [
      NightTag.alcohol,
      NightTag.unwell,
      NightTag.caffeineLate,
      NightTag.lateMeal,
      NightTag.exercise,
      NightTag.stress,
      NightTag.screenInBed,
      NightTag.nap,
    ]);
  });

  test('NightInvalid.of ignores other failures', () {
    expect(NightInvalid.of(const NotFoundFailure()), isNull);
    expect(NightInvalid.of(const ValidationFailure('other')), isNull);
    expect(NightInvalid.of(NightInvalid.tooLong.failure), NightInvalid.tooLong);
  });

  test('WatchMonth and WatchMonths read the store', () async {
    await add((bed: DateTime(2026, 12, 3, 23), wake: DateTime(2026, 12, 4, 7)));

    expect(await WatchMonth(nights)(2026, 12).first, hasLength(1));
    expect(await WatchMonths(nights)().first, [(year: 2026, month: 12)]);
  });

  group('manualNightTimes', () {
    ManualNightTimes on13(int bed, int wake) => manualNightTimes(
      DateTime(2026, 12, 13),
      bedMinute: bed,
      wakeMinute: wake,
    );

    test('a bed from noon is the evening before the wake day', () {
      expect(on13(23 * 60, 7 * 60), (
        bed: DateTime(2026, 12, 12, 23),
        wake: DateTime(2026, 12, 13, 7),
      ));
      expect(on13(12 * 60, 7 * 60).bed, DateTime(2026, 12, 12, 12));
    });

    test('a bed before noon is the same day, even after the wake', () {
      expect(on13(1 * 60 + 10, 7 * 60).bed, DateTime(2026, 12, 13, 1, 10));
      expect(on13(8 * 60, 7 * 60).bed, DateTime(2026, 12, 13, 8));
    });

    test('the evening before the first of a month is in the month before', () {
      final times = manualNightTimes(
        DateTime(2027, 1, 1),
        bedMinute: 23 * 60,
        wakeMinute: 7 * 60,
      );
      expect(times.bed, DateTime(2026, 12, 31, 23));
    });
  });

  test('checkManualNight finds what the use cases refuse', () {
    final at = DateTime(2026, 12, 13, 8, 12);
    NightInvalid? check(DateTime bed, DateTime wake) =>
        checkManualNight((bed: bed, wake: wake), at);

    expect(
      check(DateTime(2026, 12, 12, 23), DateTime(2026, 12, 13, 7)),
      isNull,
    );
    expect(
      check(DateTime(2026, 12, 13, 7), DateTime(2026, 12, 13, 7)),
      NightInvalid.wakeNotAfterBed,
    );
    expect(
      check(DateTime(2026, 12, 12, 15), DateTime(2026, 12, 13, 7, 5)),
      NightInvalid.tooLong,
    );
    expect(
      check(DateTime(2026, 12, 12, 15), DateTime(2026, 12, 13, 7)),
      isNull,
      reason: 'exactly 16 h is allowed',
    );
    expect(
      check(DateTime(2026, 12, 13, 1), DateTime(2026, 12, 13, 8, 15)),
      NightInvalid.inFuture,
    );
  });

  test('GetNight reads a day and GetSleepTargets the targets', () async {
    final night = (await add((
      bed: DateTime(2026, 12, 3, 23),
      wake: DateTime(2026, 12, 4, 7),
    ))).valueOrNull!;

    expect((await GetNight(nights)(night.day)).valueOrNull, night);
    expect(
      (await GetNight(nights)(DateTime.utc(2026, 12, 5))).failureOrNull,
      isA<NotFoundFailure>(),
    );
    expect(
      (await GetSleepTargets(DriftSleepTargetsRepository(db))()).valueOrNull,
      defaultTargets,
    );
  });

  group('SaveSleepTargets', () {
    late DriftSleepTargetsRepository targets;
    late SaveSleepTargets save;

    setUp(() {
      targets = DriftSleepTargetsRepository(db);
      save = SaveSleepTargets(targets);
    });

    test('saves a goal and wake the wheels offer, ends included', () async {
      for (final offered in const [
        UserTargets(goalMinutes: 4 * 60, wakeTime: 4 * 60),
        UserTargets(goalMinutes: 12 * 60, wakeTime: 12 * 60),
        UserTargets(goalMinutes: 7 * 60 + 35, wakeTime: 6 * 60 + 45),
      ]) {
        expect((await save(offered)).isOk, isTrue);
        expect((await targets.get()).valueOrNull, offered);
      }
    });

    test('refuses a goal or wake the wheels do not offer', () async {
      for (final refused in const [
        UserTargets(goalMinutes: 4 * 60 - 5, wakeTime: 7 * 60),
        UserTargets(goalMinutes: 12 * 60 + 5, wakeTime: 7 * 60),
        UserTargets(goalMinutes: 8 * 60, wakeTime: 4 * 60 - 5),
        UserTargets(goalMinutes: 8 * 60, wakeTime: 12 * 60 + 5),
      ]) {
        expect(
          (await save(refused)).failureOrNull,
          same(SaveSleepTargets.outOfRange),
        );
      }
      expect((await targets.get()).valueOrNull, defaultTargets);
    });
  });
}

/// [night] as one of [source].
Night _withSource(Night night, NightSource source) => Night(
  day: night.day,
  start: night.start,
  startOffset: night.startOffset,
  end: night.end,
  endOffset: night.endOffset,
  source: source,
  minutesAsleep: night.minutesAsleep,
  score: night.score,
  scoreVersion: night.scoreVersion,
  updatedAt: night.updatedAt,
);
