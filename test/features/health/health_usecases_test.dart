import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_health/forge_health.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/health/data/drift_health_import_state_repository.dart';
import 'package:good_night/features/health/domain/day_activity.dart';
import 'package:good_night/features/health/domain/health_import_state.dart';
import 'package:good_night/features/health/domain/health_usecases.dart';
import 'package:good_night/features/night/data/drift_sleep_targets_repository.dart';
import 'package:good_night/features/alarm/data/drift_alarm_settings_repository.dart';
import 'package:good_night/features/alarm/domain/alarm_usecases.dart';
import 'package:good_night/features/night/data/drift_first_night_repository.dart';
import 'package:good_night/features/night/data/drift_night_repository.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/tracked_night/domain/replaced_night.dart';
import 'package:mocktail/mocktail.dart';

import '../analytics/recording_telemetry.dart';
import '../night/night_fixtures.dart';
import '../sun/sun_fakes.dart';
import '../tracked_night/night_logs.dart';
import 'health_fixtures.dart';

class _MockDropReplaced extends Mock implements DropReplacedNight {}

void main() {
  final day = DateTime.utc(2026, 12, 6);
  final now = DateTime(2026, 12, 6, 8);
  const vitals = SleepVitals(lowestHeartRate: 52, hrvSdnn: 46);

  late AppDatabase db;
  late DriftNightRepository nights;
  late DriftHealthImportStateRepository state;
  late FakeHealthSteps store;
  late int vitalsRead;
  late MockSunOfDay sun;
  late RecordingTelemetry telemetry;
  late _MockDropReplaced dropReplaced;

  GetHealthStatus status() => GetHealthStatus(
    GetHealthAvailability(store),
    GetSleepPermission(store),
    state,
  );

  ImportHealthNights import() => ImportHealthNights(
    GetHealthAvailability(store),
    GetSleepNights(store),
    GetSleepVitals(store),
    state,
    nights,
    GetScoringTargets(
      DriftSleepTargetsRepository(db),
      DriftAlarmSettingsRepository(db),
    ),
    sun,
    dropReplaced,
    RecordNightKept(Analytics(telemetry), DriftFirstNightRepository(db)),
    now: () => now,
  );

  Future<void> connected() =>
      state.save(const HealthImportState(connected: true));

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    nights = DriftNightRepository(db);
    state = DriftHealthImportStateRepository(db);
    vitalsRead = 0;
    sun = noSun();
    telemetry = RecordingTelemetry();
    dropReplaced = _MockDropReplaced();
    when(() => dropReplaced(any())).thenAnswer((_) async {});
    store = FakeHealthSteps(
      readsSleep: true,
      sleepPermissionStatus: HealthPermission.undetermined,
      sleepList: watchNight(),
      vitalsFor: (_, _) {
        vitalsRead++;
        return vitals;
      },
      clock: () => now,
    );
  });

  setUpAll(() {
    registerFallbackValue(NightSource.health);
    registerFallbackValue(manualNight(day));
  });

  tearDown(() => db.close());

  group('ImportHealthNights', () {
    test('reads nothing before the user connected the store', () async {
      expect((await import()()).valueOrNull, 0);
      expect((await nights.get(day)).failureOrNull, isA<NotFoundFailure>());
    });

    test("saves a watch's night with its vitals and notes the read", () async {
      await connected();
      expect((await import()()).valueOrNull, 1);
      final night = (await nights.get(day)).valueOrNull!;
      expect(night.source, NightSource.health);
      expect(night.sourceName, 'Apple Watch');
      expect(night.remMinutes, 170);
      expect((await nights.vitals(day)).valueOrNull, vitals);
      expect(
        (await state.get()).valueOrNull,
        HealthImportState(
          connected: true,
          lastSource: 'Apple Watch',
          lastReadAt: now.toUtc(),
        ),
      );
    });

    test("keeps a watch's night with its day's sun", () async {
      await connected();
      sun = sunAt(lisbon);
      await import()();
      final night = (await nights.get(day)).valueOrNull!;
      final today = (await sun(day)).valueOrNull!;
      expect((night.sunrise, night.sunset), (today.sunrise, today.sunset));
    });

    test('leaves a night it holds already as it was', () async {
      await connected();
      await import()();
      expect((await import()()).valueOrNull, 0);
      expect(vitalsRead, 1);
    });

    test('logs a night it keeps once, with only its source, no value read from '
        'the store, '
        'and never as the first night', () async {
      await connected();
      await import()();
      await import()();
      expect(telemetry.of('night_kept'), [
        {'source': 'health'},
      ]);
      expect(telemetry.of('first_night'), isEmpty);
    });

    test("takes a phone night's sounds, alarm and check-in into a merged "
        'night', () async {
      await connected();
      final tracked = phoneNight()
          .withAlarm(WakeAlarm(at: DateTime.utc(2026, 12, 6, 6)))
          .withCheckIn(mood: 4, note: 'Late tea', updatedAt: now.toUtc());
      expect(tracked.day, day);
      await nights.save(tracked);
      await import()();
      final night = (await nights.get(day)).valueOrNull!;
      expect(night.source, NightSource.merged);
      expect(night.remMinutes, 170);
      expect(night.sounds, tracked.sounds);
      expect(night.alarm, tracked.alarm);
      expect((night.mood, night.note), (4, 'Late tea'));
      // A merged night's values come from the store: none are sent.
      expect(telemetry.of('night_kept'), [
        {'source': 'merged'},
      ]);
      expect(telemetry.of('first_night'), isEmpty);
    });

    test('never brings back a night deleted after it ended', () async {
      await connected();
      await import()();
      await nights.delete(day);
      expect((await import()()).valueOrNull, 0);
      expect((await nights.get(day)).failureOrNull, isA<NotFoundFailure>());
      expect((await nights.vitals(day)).valueOrNull, isNull);
      expect(vitalsRead, 1);
    });

    test('never brings back a night deleted while it was read', () async {
      await connected();
      await nights.save(phoneNight());
      store.vitalsFor = (_, _) {
        // Queued before the import's write.
        unawaited(nights.delete(day));
        return vitals;
      };
      expect((await import()()).valueOrNull, 0);
      expect((await nights.get(day)).failureOrNull, isA<NotFoundFailure>());
      expect(
        (await nights.deletion(day)).valueOrNull?.source,
        NightSource.phone,
      );
    });

    test('a night whose vitals cannot be read is kept without them, and '
        'a later run reads them', () async {
      await connected();
      var failing = true;
      store.vitalsFor = (_, _) {
        vitalsRead++;
        if (failing) throw StateError('no heart rate');
        return vitals;
      };
      final tracked = phoneNight();
      await nights.save(tracked);
      expect((await import()()).valueOrNull, 1);
      final merged = (await nights.get(day)).valueOrNull!;
      expect(merged.source, NightSource.merged);
      expect((await nights.vitals(day)).valueOrNull, isNull);

      // Failing again changes nothing.
      expect((await import()()).valueOrNull, 0);
      expect((await nights.get(day)).valueOrNull, merged);

      failing = false;
      expect((await import()()).valueOrNull, 0);
      expect((await nights.get(day)).valueOrNull, merged);
      expect((await nights.vitals(day)).valueOrNull, vitals);
      expect(vitalsRead, 3);

      // Read, they are not read again.
      await import()();
      expect(vitalsRead, 3);
    });

    test(
      "a changed night whose vitals cannot be read drops the old span's",
      () async {
        await connected();
        await import()();
        store
          ..sleepList = [
            ...watchNight(),
            sample(SleepStage.light, at(29), at(29, 10)),
          ]
          ..vitalsFor = (_, _) => throw StateError('no heart rate');
        expect((await import()()).valueOrNull, 1);
        expect((await nights.vitals(day)).valueOrNull, isNull);

        const later = SleepVitals(lowestHeartRate: 50);
        store.vitalsFor = (_, _) => later;
        expect((await import()()).valueOrNull, 0);
        expect((await nights.vitals(day)).valueOrNull, later);
        // The night changed in the store, not a new one.
        expect(telemetry.of('night_kept'), [
          {'source': 'health'},
        ]);
      },
    );

    test('imports over a deleted manual night', () async {
      await connected();
      await nights.save(manualNight(day));
      await nights.delete(day);
      expect((await import()()).valueOrNull, 1);
      expect((await nights.get(day)).valueOrNull!.source, NightSource.health);
    });

    test('replaces a manual night but never an edited one', () async {
      await connected();
      await nights.save(manualNight(day));
      await import()();
      expect((await nights.get(day)).valueOrNull!.source, NightSource.health);
      expect(telemetry.of('night_kept'), [
        {'source': 'health'},
      ]);

      final edited = Night(
        day: day,
        start: manualNight(day).start,
        startOffset: Duration.zero,
        end: manualNight(day).end,
        endOffset: Duration.zero,
        source: NightSource.manual,
        minutesAsleep: 480,
        score: manualNight(day).score,
        scoreVersion: manualNight(day).scoreVersion,
        edited: true,
        updatedAt: now.toUtc(),
      );
      await nights.save(edited);
      expect((await import()()).valueOrNull, 0);
      expect((await nights.get(day)).valueOrNull, edited);
    });

    test(
      'a night the store changed is read again, keeping its check-in',
      () async {
        await connected();
        await import()();
        final first = (await nights.get(day)).valueOrNull!;
        await nights.save(
          first.withCheckIn(mood: 2, note: null, updatedAt: now.toUtc()),
        );
        store.sleepList = [
          ...watchNight(),
          sample(SleepStage.light, at(29), at(29, 10)),
        ];
        expect((await import()()).valueOrNull, 1);
        final night = (await nights.get(day)).valueOrNull!;
        expect(night.lightMinutes, first.lightMinutes! + 10);
        expect(night.mood, 2);
        expect(night.source, NightSource.health);
      },
    );

    /// A phone night of [day] from [from] to [to].
    Night tracked(DateTime from, DateTime to) {
      final manual = manualNight(day);
      return Night(
        day: day,
        start: from.toUtc(),
        startOffset: manual.startOffset,
        end: to.toUtc(),
        endOffset: manual.endOffset,
        source: NightSource.phone,
        minutesAsleep: to.difference(from).inMinutes,
        score: manual.score,
        scoreVersion: manual.scoreVersion,
        sounds: const SoundSummary(
          snoringMinutes: 3,
          coughs: 0,
          talking: 0,
          meanNoise: -60,
        ),
        updatedAt: to.toUtc(),
      );
    }

    test('takes the day of a shorter phone night of other sleep, whole, and '
        'drops what the phone holds of it', () async {
      await connected();
      final nap = tracked(
        DateTime(2026, 12, 6, 13),
        DateTime(2026, 12, 6, 14),
      ).withCheckIn(mood: 2, note: 'Nap', updatedAt: now.toUtc());
      await nights.save(nap);
      expect((await import()()).valueOrNull, 1);
      final night = (await nights.get(day)).valueOrNull!;
      expect(night.source, NightSource.health);
      expect((night.mood, night.note, night.phoneStart), (null, null, null));
      expect((await nights.vitals(day)).valueOrNull, vitals);
      verify(() => dropReplaced(nap)).called(1);
      // A new night, not the nap merged.
      expect(telemetry.of('night_kept'), [
        {'source': 'health'},
      ]);
    });

    test('leaves a longer phone night of other sleep on the day '
        'alone', () async {
      await connected();
      final night = tracked(
        DateTime(2026, 12, 6, 8),
        DateTime(2026, 12, 6, 17, 59),
      );
      await nights.save(night);
      expect((await import()()).valueOrNull, 0);
      expect((await nights.get(day)).valueOrNull, night);
      expect(vitalsRead, 0);
      verifyNever(() => dropReplaced(any()));
    });

    test('merging a phone night of the same sleep drops nothing', () async {
      await connected();
      await nights.save(phoneNight());
      await import()();
      expect((await nights.get(day)).valueOrNull!.source, NightSource.merged);
      verifyNever(() => dropReplaced(any()));
    });

    group("over a merged night, the store's longer night of other "
        'sleep', () {
      /// The phone's night from [from] to [to], checked in, merged with
      /// [given] by an import.
      Future<Night> merged(
        DateTime from,
        DateTime to,
        List<SleepSample> given,
      ) async {
        await connected();
        await nights.save(
          tracked(
            from,
            to,
          ).withCheckIn(mood: 3, note: null, updatedAt: to.toUtc()),
        );
        store.sleepList = given;
        await import()();
        final night = (await nights.get(day)).valueOrNull!;
        expect(night.source, NightSource.merged);
        return night;
      }

      test('keeps what the phone heard and the check-in when the first was a '
          'piece of the night', () async {
        final piece = await merged(at(23), at(31), [
          sample(SleepStage.light, at(23), at(24)),
        ]);
        store.sleepList = [sample(SleepStage.light, at(27), at(31))];
        expect((await import()()).valueOrNull, 1);
        final night = (await nights.get(day)).valueOrNull!;
        expect(night.overlapsMostly(piece), isFalse);
        expect((night.source, night.mood), (NightSource.merged, 3));
        expect(night.phoneStart, at(23).toUtc());
        verifyNever(() => dropReplaced(any()));
      });

      test('takes the day whole from a nap after it', () async {
        final nap = await merged(at(37), at(38), [
          sample(SleepStage.light, at(37), at(38)),
        ]);
        store.sleepList = watchNight();
        expect((await import()()).valueOrNull, 1);
        final night = (await nights.get(day)).valueOrNull!;
        expect((night.source, night.mood), (NightSource.health, null));
        expect(night.phoneStart, isNull);
        verify(() => dropReplaced(nap)).called(1);
      });
    });

    test(
      'runs one at a time: calls during a run share one run after it',
      () async {
        await connected();
        final importer = import();
        var ends = 0;
        final counted = importer.finished.listen((_) => ends++);
        final first = importer();
        final second = importer();
        final third = importer();
        expect(identical(second, third), isTrue);
        expect((await first).valueOrNull, 1);
        expect((await second).valueOrNull, 0);
        await Future<void>.delayed(const Duration(milliseconds: 50));
        expect(ends, 2);
        await counted.cancel();
      },
    );

    test('without read access (Android) reads nothing', () async {
      await connected();
      store.sleepPermissionStatus = HealthPermission.denied;
      expect((await import()()).valueOrNull, 0);
    });

    test('a store that fails fails the import', () async {
      await connected();
      store.failure = const UnknownFailure('store');
      expect((await import()()).failureOrNull, isA<UnknownFailure>());
    });
  });

  group('GetHealthStatus', () {
    test('no store, or Health Connect missing', () async {
      store.status = HealthAvailability.unsupported;
      expect((await status()()).valueOrNull?.link, HealthLink.unsupported);
      store.status = HealthAvailability.notInstalled;
      expect((await status()()).valueOrNull?.link, HealthLink.notInstalled);
    });

    test('off until connected, then no data, then reading', () async {
      expect((await status()()).valueOrNull?.link, HealthLink.off);
      await connected();
      expect((await status()()).valueOrNull?.link, HealthLink.noData);
      await import()();
      final read = (await status()()).valueOrNull!;
      expect(read.link, HealthLink.reading);
      expect(read.state.lastSource, 'Apple Watch');
    });

    test('off when Android refused read access', () async {
      await connected();
      store.sleepPermissionStatus = HealthPermission.denied;
      expect((await status()()).valueOrNull?.link, HealthLink.off);
    });
  });

  group('ConnectHealth', () {
    test('asks, notes the connection and imports at once', () async {
      store.sleepPermissionStatus = HealthPermission.denied;
      store.grantOnRequest = HealthPermission.undetermined;
      final telemetry = RecordingTelemetry();
      final connect = ConnectHealth(
        RequestHealthPermission(store),
        state,
        import(),
        status(),
        Analytics(telemetry),
      );
      final result = (await connect(PermissionWhere.onboarding)).valueOrNull!;
      expect(result.link, HealthLink.reading);
      expect(result.state.connected, isTrue);
      expect((await nights.get(day)).isOk, isTrue);
      // Apple Health never says what was allowed.
      expect(telemetry.of('permission_result'), [
        {'permission': 'health', 'result': 'unknown', 'where': 'onboarding'},
      ]);
    });

    test('a request that fails connects nothing', () async {
      store.status = HealthAvailability.unsupported;
      final connect = ConnectHealth(
        RequestHealthPermission(store),
        state,
        import(),
        status(),
        Analytics(RecordingTelemetry()),
      );
      expect(
        (await connect(PermissionWhere.settings)).failureOrNull,
        isA<HealthFailure>(),
      );
      expect((await state.get()).valueOrNull?.connected, isFalse);
    });
  });

  group('ReadDayActivity', () {
    final first = DateTime.utc(2026, 12, 4);
    final last = DateTime.utc(2026, 12, 5);

    Future<Result<List<DayActivity>>> read() => ReadDayActivity(
      GetHealthAvailability(store),
      state,
      GetDailySteps(store),
      GetHealthWorkouts(store),
    )((first: first, last: last));

    setUp(() {
      store
        ..permissionStatus = HealthPermission.granted
        ..workoutsPermissionStatus = HealthPermission.granted
        ..stepsFor = ((d) => d.day == 4 ? 0 : 12000)
        ..workoutList = [
          HealthWorkout(
            id: 'w',
            type: HealthWorkoutType.running,
            start: DateTime(2026, 12, 5, 18, 30),
            duration: const Duration(minutes: 45),
            source: 'Watch',
          ),
        ];
    });

    test('reads nothing before the user connected the store', () async {
      expect((await read()).valueOrNull, isEmpty);
    });

    test('gives each day with steps or workouts', () async {
      await connected();
      expect((await read()).valueOrNull, [
        DayActivity(
          day: DateTime.utc(2026, 12, 5),
          steps: 12000,
          workouts: [
            Workout(
              start: DateTime(2026, 12, 5, 18, 30),
              end: DateTime(2026, 12, 5, 19, 15),
            ),
          ],
        ),
      ]);
    });

    test('reads nothing without access', () async {
      await connected();
      store.workoutsPermissionStatus = HealthPermission.denied;
      expect((await read()).valueOrNull, isEmpty);
    });

    test('reads nothing without a health store', () async {
      await connected();
      store.status = HealthAvailability.unsupported;
      expect((await read()).valueOrNull, isEmpty);
    });
  });
}
