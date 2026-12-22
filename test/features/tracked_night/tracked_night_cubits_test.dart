import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_health/forge_health.dart' show SleepVitals;
import 'package:good_night/features/alarm/domain/alarm_entities.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/alarm/domain/alarm_plan.dart';
import 'package:good_night/features/alarm/domain/alarm_settings.dart';
import 'package:good_night/features/alarm/domain/alarm_usecases.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:good_night/features/capture/domain/capture_usecases.dart';
import 'package:good_night/features/health/domain/health_usecases.dart';
import 'package:good_night/features/health/domain/day_activity.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_tag.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:good_night/features/reminder/domain/reminder_usecases.dart';
import 'package:good_night/features/review/domain/review_usecases.dart';
import 'package:good_night/features/sounds/domain/sound_usecases.dart';
import 'package:good_night/features/soundscape/domain/soundscape.dart';
import 'package:good_night/features/soundscape/domain/soundscape_usecases.dart';
import 'package:good_night/features/tracked_night/domain/ended_night.dart';
import 'package:good_night/features/tracked_night/domain/tracked_night_usecases.dart';
import 'package:good_night/features/tracked_night/presentation/check_in_cubit.dart';
import 'package:good_night/features/tracked_night/presentation/night_report_cubit.dart';
import 'package:good_night/features/tracked_night/presentation/night_setup_cubit.dart';
import 'package:good_night/features/tracked_night/presentation/sleep_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../analytics/recording_telemetry.dart';
import '../night/night_fixtures.dart';
import '../soundscape/fakes.dart';
import 'night_logs.dart';

class _MockWatchCharging extends Mock implements WatchCharging {}

class _MockStartNight extends Mock implements StartNight {}

class _MockGetNightStart extends Mock implements GetNightStart {}

class _MockEndNight extends Mock implements EndNight {}

class _MockDiscardNight extends Mock implements DiscardNight {}

class _MockCheckInNight extends Mock implements CheckInNight {}

class _MockGetTargets extends Mock implements GetSleepTargets {}

class _MockWatchTargets extends Mock implements WatchSleepTargets {}

class _MockGetAlarmSettings extends Mock implements GetAlarmSettings {}

class _MockNotificationsRefused extends Mock
    implements AlarmNotificationsRefused {}

class _MockAskNotifications extends Mock implements AskAlarmNotifications {}

class _MockOpenAlarmSettings extends Mock implements OpenAlarmSettings {}

class _MockWatchAlarm extends Mock implements WatchAlarm {}

class _MockSmartWake extends Mock implements SmartWake {}

class _MockSnoozeAlarm extends Mock implements SnoozeAlarm {}

class _MockMuteNightSounds extends Mock implements MuteNightSounds {}

class _MockSyncReminder extends Mock implements SyncBedtimeReminder {}

class _MockWatchBedTime extends Mock implements WatchTargetBedTime {}

class _MockWatchNights extends Mock implements WatchNightsSince {}

class _MockMarkReportSeen extends Mock implements MarkReportSeen {}

class _MockGetNightVitals extends Mock implements GetNightVitals {}

class _MockDeleteNight extends Mock implements DeleteNightAndSounds {}

class _MockGetPickedTags extends Mock implements GetPickedTags {}

class _MockMicrophoneAsked extends Mock implements MicrophoneAsked {}

class _MockMicrophoneAccess extends Mock implements GetMicrophoneAccess {}

class _MockSetNightTags extends Mock implements SetNightTags {}

class _MockReadDayActivity extends Mock implements ReadDayActivity {}

class _MockGetNightReviewMoment extends Mock implements GetNightReviewMoment {}

void main() {
  final day = DateTime.utc(2026, 12, 6);
  final night = manualNight(day);
  final now = DateTime(2026, 12, 6, 7);

  setUpAll(() {
    registerFallbackValue((day: day, mood: 3, note: null as String?));
    registerFallbackValue(day);
    registerFallbackValue((
      alarm: const AlarmPlan(wake: 0),
      tags: const <NightTag>{},
    ));
    registerFallbackValue((day: day, tags: const <NightTag>{}));
    registerFallbackValue((first: day, last: day));
    registerFallbackValue(night);
  });

  late _MockGetAlarmSettings getAlarmSettings;
  late RecordingTelemetry telemetry;

  setUp(() {
    telemetry = RecordingTelemetry();
    getAlarmSettings = _MockGetAlarmSettings();
    when(() => getAlarmSettings())
        .thenAnswer((_) async => const Ok(AlarmSettings()));
  });

  group('NightSetupCubit', () {
    late _MockWatchCharging watchCharging;
    late _MockStartNight startNight;
    late _MockGetTargets getTargets;
    late _MockNotificationsRefused notificationsRefused;
    late _MockAskNotifications askNotifications;
    late _MockOpenAlarmSettings openSettings;
    late _MockGetPickedTags pickedTags;
    late _MockMicrophoneAsked microphoneAsked;
    late _MockMicrophoneAccess microphoneGranted;
    const plan = AlarmPlan(wake: 7 * 60, window: Duration(minutes: 30));

    setUp(() {
      watchCharging = _MockWatchCharging();
      startNight = _MockStartNight();
      getTargets = _MockGetTargets();
      notificationsRefused = _MockNotificationsRefused();
      askNotifications = _MockAskNotifications();
      openSettings = _MockOpenAlarmSettings();
      pickedTags = _MockGetPickedTags();
      microphoneAsked = _MockMicrophoneAsked();
      when(() => microphoneAsked()).thenAnswer((_) async => const Ok(true));
      microphoneGranted = _MockMicrophoneAccess();
      when(() => microphoneGranted()).thenAnswer((_) async => const Ok(true));
      when(() => pickedTags())
          .thenAnswer((_) async => const Ok({NightTag.stress}));
      when(() => askNotifications()).thenAnswer((_) async => const Ok(false));
      when(() => openSettings()).thenAnswer((_) async => const Ok(null));
      when(() => getTargets())
          .thenAnswer((_) async => const Ok(defaultTargets));
    });

    var evening = DateTime(2026, 12, 5, 22);

    NightSetupCubit build() => NightSetupCubit(
      watchCharging,
      startNight,
      getTargets,
      getAlarmSettings,
      notificationsRefused,
      askNotifications,
      openSettings,
      pickedTags,
      microphoneAsked,
      microphoneGranted,
      Analytics(telemetry),
      now: () => evening,
    );

    blocTest<NightSetupCubit, NightSetupState>(
      "puts the tags of onboarding's answers first",
      build: build,
      act: (cubit) => cubit.loadTagOrder(),
      expect: () => [
        NightSetupState(tagOrder: tagOrder({NightTag.stress})),
      ],
    );

    blocTest<NightSetupCubit, NightSetupState>(
      'starts the night with the tags picked',
      setUp: () =>
          when(() => startNight(any())).thenAnswer((_) async => const Ok(null)),
      build: build,
      act: (cubit) async {
        await cubit.loadAlarm();
        cubit
          ..toggleTag(NightTag.alcohol)
          ..toggleTag(NightTag.nap)
          ..toggleTag(NightTag.alcohol);
        await cubit.start();
      },
      verify: (cubit) {
        expect(cubit.state.tags, {NightTag.nap});
        final plan =
            verify(() => startNight(captureAny())).captured.single as NightPlan;
        expect(plan.tags, {NightTag.nap});
        expect(telemetry.of('night_start'), [
          {
            'alarm': '${plan.alarm.on}',
            'smart_wake': '${plan.alarm.on && plan.alarm.window != null}',
          },
        ]);
        // Not read as never asked: Start's ask is not logged.
        expect(telemetry.of('permission_result'), isEmpty);
      },
    );

    blocTest<NightSetupCubit, NightSetupState>(
      'follows the charger',
      setUp: () =>
          when(() => watchCharging())
              .thenAnswer((_) => Stream.fromIterable([false, true])),
      build: build,
      act: (cubit) => cubit.watchCharger(),
      expect: () => [
        const NightSetupState(),
        const NightSetupState(charging: true),
      ],
    );

    blocTest<NightSetupCubit, NightSetupState>(
      "the alarm starts at the wake target with Settings' window",
      setUp: () => when(() => getAlarmSettings()).thenAnswer(
        (_) async => const Ok(AlarmSettings(window: Duration(minutes: 45))),
      ),
      build: build,
      act: (cubit) => cubit.loadAlarm(),
      expect: () => [
        const NightSetupState(
          alarm: AlarmPlan(wake: 7 * 60, window: Duration(minutes: 45)),
        ),
      ],
    );

    blocTest<NightSetupCubit, NightSetupState>(
      "Settings' window Off starts tonight's alarm with no window, ringing "
      'at the wake',
      setUp: () => when(() => getAlarmSettings()).thenAnswer(
        (_) async => const Ok(AlarmSettings(window: AlarmSettings.off)),
      ),
      build: build,
      act: (cubit) => cubit.loadAlarm(),
      expect: () => [const NightSetupState(alarm: AlarmPlan(wake: 7 * 60))],
    );

    blocTest<NightSetupCubit, NightSetupState>(
      'unreadable settings start from the defaults',
      setUp: () =>
          when(() => getAlarmSettings())
              .thenAnswer((_) async => const Err(UnknownFailure('disk'))),
      build: build,
      act: (cubit) => cubit.loadAlarm(),
      expect: () => [const NightSetupState(alarm: plan)],
    );

    blocTest<NightSetupCubit, NightSetupState>(
      'tonight\'s changes keep the time when the alarm is off',
      build: build,
      act: (cubit) async {
        await cubit.loadAlarm();
        cubit
          ..setWake(6 * 60 + 45)
          ..setWindow(null)
          ..setAlarmOn(false);
      },
      skip: 1,
      expect: () => [
        const NightSetupState(
          alarm: AlarmPlan(wake: 6 * 60 + 45, window: Duration(minutes: 30)),
        ),
        const NightSetupState(alarm: AlarmPlan(wake: 6 * 60 + 45)),
        const NightSetupState(alarm: AlarmPlan(wake: 6 * 60 + 45, on: false)),
      ],
    );

    blocTest<NightSetupCubit, NightSetupState>(
      'starts the night with tonight\'s alarm',
      setUp: () =>
          when(() => startNight(any())).thenAnswer((_) async => const Ok(null)),
      build: build,
      act: (cubit) async {
        await cubit.loadAlarm();
        await cubit.start();
      },
      skip: 1,
      expect: () => [
        const NightSetupState(status: NightSetupStatus.starting, alarm: plan),
        const NightSetupState(status: NightSetupStatus.started, alarm: plan),
      ],
      verify: (_) =>
          verify(() => startNight((alarm: plan, tags: const {}))).called(1),
    );

    group('notifications off', () {
      void refused(Result<bool> result) =>
          when(() => notificationsRefused()).thenAnswer((_) async => result);

      setUp(
        () =>
            when(() => startNight(any()))
                .thenAnswer((_) async => const Ok(null)),
      );

      blocTest<NightSetupCubit, NightSetupState>(
        'refused, the alarm card says so',
        setUp: () => refused(const Ok(true)),
        build: build,
        act: (cubit) async {
          await cubit.loadAlarm();
          await cubit.checkNotifications();
        },
        skip: 1,
        expect: () => [
          const NightSetupState(alarm: plan, notificationsOff: true),
        ],
        verify: (cubit) => expect(cubit.state.showNotificationsOff, isTrue),
      );

      blocTest<NightSetupCubit, NightSetupState>(
        'granted or never asked, it says nothing',
        setUp: () => refused(const Ok(false)),
        build: build,
        act: (cubit) async {
          await cubit.loadAlarm();
          await cubit.checkNotifications();
        },
        skip: 1,
        expect: () => <NightSetupState>[],
        verify: (cubit) => expect(cubit.state.showNotificationsOff, isFalse),
      );

      blocTest<NightSetupCubit, NightSetupState>(
        'unknown keeps what was known',
        setUp: () => refused(const Err(UnknownFailure('channel'))),
        build: build,
        seed: () => const NightSetupState(alarm: plan, notificationsOff: true),
        act: (cubit) => cubit.checkNotifications(),
        expect: () => <NightSetupState>[],
      );

      blocTest<NightSetupCubit, NightSetupState>(
        'the alarm turned off hides it',
        setUp: () => refused(const Ok(true)),
        build: build,
        act: (cubit) async {
          await cubit.loadAlarm();
          await cubit.checkNotifications();
          cubit.setAlarmOn(false);
        },
        verify: (cubit) {
          expect(cubit.state.notificationsOff, isTrue);
          expect(cubit.state.showNotificationsOff, isFalse);
        },
      );

      blocTest<NightSetupCubit, NightSetupState>(
        'turned on in Settings, it goes on resume',
        setUp: () => refused(const Ok(true)),
        build: build,
        act: (cubit) async {
          await cubit.loadAlarm();
          await cubit.checkNotifications();
          await cubit.turnOnNotifications();
          refused(const Ok(false));
          await cubit.checkNotifications();
        },
        skip: 1,
        expect: () => [
          const NightSetupState(alarm: plan, notificationsOff: true),
          const NightSetupState(alarm: plan),
        ],
        verify: (_) => verify(() => openSettings()).called(1),
      );

      blocTest<NightSetupCubit, NightSetupState>(
        'Start with them refused asks first and does not start',
        setUp: () =>
            when(() => askNotifications())
                .thenAnswer((_) async => const Ok(true)),
        build: build,
        seed: () => const NightSetupState(alarm: plan, notificationsOff: true),
        act: (cubit) => cubit.start(),
        expect: () => [
          const NightSetupState(
            status: NightSetupStatus.starting,
            alarm: plan,
            notificationsOff: true,
          ),
          const NightSetupState(
            status: NightSetupStatus.confirming,
            alarm: plan,
            notificationsOff: true,
          ),
        ],
        verify: (_) => verifyNever(() => startNight(any())),
      );

      blocTest<NightSetupCubit, NightSetupState>(
        'refused at the first ask, Start asks first too',
        setUp: () =>
            when(() => askNotifications())
                .thenAnswer((_) async => const Ok(true)),
        build: build,
        seed: () => const NightSetupState(alarm: plan),
        act: (cubit) => cubit.start(),
        expect: () => [
          const NightSetupState(status: NightSetupStatus.starting, alarm: plan),
          const NightSetupState(
            status: NightSetupStatus.starting,
            alarm: plan,
            notificationsOff: true,
          ),
          const NightSetupState(
            status: NightSetupStatus.confirming,
            alarm: plan,
            notificationsOff: true,
          ),
        ],
        verify: (_) => verifyNever(() => startNight(any())),
      );

      blocTest<NightSetupCubit, NightSetupState>(
        'granted at the first ask, the night starts',
        build: build,
        seed: () => const NightSetupState(alarm: plan),
        act: (cubit) => cubit.start(),
        expect: () => [
          const NightSetupState(status: NightSetupStatus.starting, alarm: plan),
          const NightSetupState(status: NightSetupStatus.started, alarm: plan),
        ],
        verify: (_) => verifyInOrder([
          () => askNotifications(),
          () => startNight((alarm: plan, tags: const {})),
        ]),
      );

      blocTest<NightSetupCubit, NightSetupState>(
        'an unknown answer at Start keeps a refusal known before',
        setUp: () =>
            when(() => askNotifications())
                .thenAnswer((_) async => const Err(UnknownFailure('channel'))),
        build: build,
        seed: () => const NightSetupState(alarm: plan, notificationsOff: true),
        act: (cubit) => cubit.start(),
        skip: 1,
        expect: () => [
          const NightSetupState(
            status: NightSetupStatus.confirming,
            alarm: plan,
            notificationsOff: true,
          ),
        ],
        verify: (_) => verifyNever(() => startNight(any())),
      );

      blocTest<NightSetupCubit, NightSetupState>(
        'an unknown answer at Start, with no refusal known, starts',
        setUp: () =>
            when(() => askNotifications())
                .thenAnswer((_) async => const Err(UnknownFailure('channel'))),
        build: build,
        seed: () => const NightSetupState(alarm: plan),
        act: (cubit) => cubit.start(),
        skip: 1,
        expect: () => [
          const NightSetupState(status: NightSetupStatus.started, alarm: plan),
        ],
      );

      test('a second Start while asking does nothing', () async {
        final answer = Completer<Result<bool>>();
        when(() => askNotifications()).thenAnswer((_) => answer.future);
        final cubit = build()..emit(const NightSetupState(alarm: plan));
        final first = cubit.start();
        await cubit.start();
        answer.complete(const Ok(false));
        await first;
        verify(() => askNotifications()).called(1);
        verify(() => startNight((alarm: plan, tags: const {}))).called(1);
        expect(cubit.state.status, NightSetupStatus.started);
        await cubit.close();
      });

      blocTest<NightSetupCubit, NightSetupState>(
        'Turn on while the night starts neither resets nor starts again',
        build: build,
        seed: () => const NightSetupState(
          status: NightSetupStatus.starting,
          alarm: plan,
          notificationsOff: true,
        ),
        act: (cubit) async {
          await cubit.turnOnNotifications();
          await cubit.start();
        },
        expect: () => <NightSetupState>[],
        verify: (_) {
          verifyNever(() => openSettings());
          verifyNever(() => startNight(any()));
        },
      );

      blocTest<NightSetupCubit, NightSetupState>(
        'Start anyway starts the night',
        build: build,
        seed: () => const NightSetupState(
          status: NightSetupStatus.confirming,
          alarm: plan,
          notificationsOff: true,
        ),
        act: (cubit) => cubit.startAnyway(),
        expect: () => [
          const NightSetupState(
            status: NightSetupStatus.starting,
            alarm: plan,
            notificationsOff: true,
          ),
          const NightSetupState(
            status: NightSetupStatus.started,
            alarm: plan,
            notificationsOff: true,
          ),
        ],
        verify: (_) =>
            verify(() => startNight((alarm: plan, tags: const {}))).called(1),
      );

      blocTest<NightSetupCubit, NightSetupState>(
        'Turn on opens Settings and does not start',
        build: build,
        seed: () => const NightSetupState(
          status: NightSetupStatus.confirming,
          alarm: plan,
          notificationsOff: true,
        ),
        act: (cubit) => cubit.turnOnNotifications(),
        expect: () => [
          const NightSetupState(alarm: plan, notificationsOff: true),
        ],
        verify: (_) {
          verify(() => openSettings()).called(1);
          verifyNever(() => startNight(any()));
        },
      );

      blocTest<NightSetupCubit, NightSetupState>(
        'the sheet closed, it stays in setup',
        build: build,
        seed: () => const NightSetupState(
          status: NightSetupStatus.confirming,
          alarm: plan,
          notificationsOff: true,
        ),
        act: (cubit) => cubit.stayInSetup(),
        expect: () => [
          const NightSetupState(alarm: plan, notificationsOff: true),
        ],
        verify: (_) => verifyNever(() => startNight(any())),
      );

      blocTest<NightSetupCubit, NightSetupState>(
        'with the alarm off, Start does not ask',
        build: build,
        seed: () => const NightSetupState(
          alarm: AlarmPlan(wake: 7 * 60, on: false),
          notificationsOff: true,
        ),
        act: (cubit) => cubit.start(),
        skip: 1,
        expect: () => [
          const NightSetupState(
            status: NightSetupStatus.started,
            alarm: AlarmPlan(wake: 7 * 60, on: false),
            notificationsOff: true,
          ),
        ],
        verify: (_) => verifyNever(() => askNotifications()),
      );
    });

    group('an alarm more than 14 hours after Start', () {
      setUp(() => evening = DateTime(2026, 12, 5, 16, 55));
      tearDown(() => evening = DateTime(2026, 12, 5, 22));

      blocTest<NightSetupCubit, NightSetupState>(
        'keeps Start off until it is moved or turned off',
        build: build,
        act: (cubit) async {
          await cubit.loadAlarm();
          await cubit.start();
          cubit
            ..setWake(6 * 60 + 55)
            ..setWake(7 * 60)
            ..setAlarmOn(false);
        },
        expect: () => [
          const NightSetupState(alarm: plan, alarmTooLate: true),
          const NightSetupState(
            alarm: AlarmPlan(wake: 6 * 60 + 55, window: Duration(minutes: 30)),
          ),
          const NightSetupState(alarm: plan, alarmTooLate: true),
          const NightSetupState(
            alarm: AlarmPlan(
              wake: 7 * 60,
              on: false,
              window: Duration(minutes: 30),
            ),
          ),
        ],
        verify: (_) => verifyNever(() => startNight(any())),
      );

      blocTest<NightSetupCubit, NightSetupState>(
        'turned too late as the time passes, Start refuses it',
        setUp: () =>
            when(() => startNight(any()))
                .thenAnswer((_) async => const Ok(null)),
        build: build,
        act: (cubit) async {
          evening = DateTime(2026, 12, 6, 6, 55);
          await cubit.loadAlarm();
          evening = DateTime(2026, 12, 6, 7, 1);
          await cubit.start();
        },
        expect: () => [
          const NightSetupState(alarm: plan),
          const NightSetupState(alarm: plan, alarmTooLate: true),
        ],
        verify: (_) => verifyNever(() => startNight(any())),
      );

      // A second before 17:00, when 07:00 comes into reach: the minute
      // check runs on the minute, a second later.
      blocTest<NightSetupCubit, NightSetupState>(
        'lets Start on once the time passes into reach',
        build: build,
        act: (cubit) async {
          evening = DateTime(2026, 12, 5, 16, 59, 59);
          await cubit.loadAlarm();
          evening = DateTime(2026, 12, 5, 17);
        },
        wait: const Duration(milliseconds: 1500),
        expect: () => [
          const NightSetupState(alarm: plan, alarmTooLate: true),
          const NightSetupState(alarm: plan),
        ],
      );

      test('stops checking once closed', () async {
        evening = DateTime(2026, 12, 5, 16, 59, 59);
        final cubit = build();
        await cubit.loadAlarm();
        await cubit.close();
        evening = DateTime(2026, 12, 5, 17);
        // A check left running would emit after close and fail the test.
        await Future<void>.delayed(const Duration(milliseconds: 1500));
        expect(cubit.state.alarmTooLate, isTrue);
      });

      test('a wake is judged as from a night started now', () {
        final cubit = build();
        addTearDown(cubit.close);
        evening = DateTime(2026, 12, 6, 16, 59);
        expect(cubit.rings(6 * 60 + 55), isTrue);
        expect(cubit.rings(7 * 60), isFalse);
        expect(cubit.latestWake(5), 6 * 60 + 55);
        evening = DateTime(2026, 12, 6, 17);
        expect(cubit.rings(7 * 60), isTrue);
        expect(cubit.latestWake(5), 7 * 60);
      });
    });

    blocTest<NightSetupCubit, NightSetupState>(
      'does not start before the alarm is known',
      build: build,
      act: (cubit) => cubit.start(),
      expect: () => <NightSetupState>[],
      verify: (_) => verifyNever(() => startNight(any())),
    );

    for (final failure in [
      const CaptureFailure(CaptureFailureReason.microphoneDenied),
      const AlarmFailure(AlarmFailureReason.unsupported),
    ]) {
      blocTest<NightSetupCubit, NightSetupState>(
        'a ${failure.runtimeType} fails with its reason',
        setUp: () =>
            when(() => startNight(any())).thenAnswer((_) async => Err(failure)),
        build: build,
        act: (cubit) async {
          await cubit.loadAlarm();
          await cubit.start();
        },
        skip: 1,
        expect: () => [
          const NightSetupState(status: NightSetupStatus.starting, alarm: plan),
          NightSetupState(
            status: NightSetupStatus.failed,
            alarm: plan,
            failure: failure,
          ),
        ],
        verify: (_) => expect(telemetry.of('night_start_fail'), [
          {
            'reason': failure is CaptureFailure
                ? 'microphone_denied'
                : 'alarm_unsupported',
          },
        ]),
      );
    }

    test(
      "Start's first ask for the microphone logs the system's answer",
      () async {
        when(() => microphoneAsked()).thenAnswer((_) async => const Ok(false));
        when(() => startNight(any())).thenAnswer(
          (_) async =>
              const Err(CaptureFailure(CaptureFailureReason.microphoneDenied)),
        );
        final cubit = build();
        await cubit.checkMicrophone();
        await cubit.loadAlarm();
        await cubit.start();
        await cubit.start();
        expect(telemetry.of('permission_result'), [
          {
            'permission': 'microphone',
            'result': 'refused',
            'where': 'night_setup',
          },
        ]);
        await cubit.close();
      },
    );

    test('a first ask allowed before the alarm failed logs allowed once, '
        'then, and not on the next Start', () async {
      when(() => microphoneAsked()).thenAnswer((_) async => const Ok(false));
      when(() => startNight(any())).thenAnswer(
        (_) async => const Err(AlarmFailure(AlarmFailureReason.failed)),
      );
      final cubit = build();
      await cubit.checkMicrophone();
      await cubit.loadAlarm();
      await cubit.start();
      await pumpEventQueue();
      expect(telemetry.of('permission_result'), [
        {
          'permission': 'microphone',
          'result': 'allowed',
          'where': 'night_setup',
        },
      ]);
      when(() => startNight(any())).thenAnswer((_) async => const Ok(null));
      await cubit.start();
      await pumpEventQueue();
      expect(telemetry.of('permission_result'), hasLength(1));
      await cubit.close();
    });

    test(
      'an ask that failed without an answer leaves it to the next Start',
      () async {
        when(() => microphoneAsked()).thenAnswer((_) async => const Ok(false));
        when(() => microphoneGranted())
            .thenAnswer((_) async => const Ok(false));
        when(() => startNight(any()))
            .thenAnswer((_) async => const Err(UnknownFailure('no answer')));
        final cubit = build();
        await cubit.checkMicrophone();
        await cubit.loadAlarm();
        await cubit.start();
        await pumpEventQueue();
        expect(telemetry.of('permission_result'), isEmpty);
        when(() => startNight(any())).thenAnswer((_) async => const Ok(null));
        await cubit.start();
        await pumpEventQueue();
        expect(telemetry.of('permission_result'), [
          {
            'permission': 'microphone',
            'result': 'allowed',
            'where': 'night_setup',
          },
        ]);
        await cubit.close();
      },
    );
  });

  group('SleepCubit', () {
    late _MockGetNightStart getNightStart;
    late _MockEndNight endNight;
    late _MockDiscardNight discardNight;
    late _MockWatchAlarm watchAlarm;
    late _MockSmartWake smartWake;
    late _MockSnoozeAlarm snoozeAlarm;
    late _MockMuteNightSounds muteNightSounds;
    late FakePlayer player;
    late _MockWatchTargets sleepTargets;
    late StreamController<UserTargets> targets;
    late _MockWatchBedTime watchBedTime;
    late StreamController<int> bedTimes;
    late _MockSyncReminder syncReminder;
    late StreamController<AlarmInfo> alarm;
    var clock = now;
    final ending = Future.value(Ok<EndedNight>(EndedNight(night, saved: true)));

    setUp(() {
      getNightStart = _MockGetNightStart();
      endNight = _MockEndNight();
      discardNight = _MockDiscardNight();
      watchAlarm = _MockWatchAlarm();
      smartWake = _MockSmartWake();
      snoozeAlarm = _MockSnoozeAlarm();
      muteNightSounds = _MockMuteNightSounds();
      player = FakePlayer();
      sleepTargets = _MockWatchTargets();
      targets = StreamController();
      addTearDown(targets.close);
      when(() => sleepTargets()).thenAnswer((_) => targets.stream);
      watchBedTime = _MockWatchBedTime();
      bedTimes = StreamController();
      addTearDown(bedTimes.close);
      when(() => watchBedTime()).thenAnswer((_) => bedTimes.stream);
      syncReminder = _MockSyncReminder();
      when(() => syncReminder()).thenAnswer((_) async => const Ok(null));
      alarm = StreamController<AlarmInfo>();
      clock = now;
      when(() => muteNightSounds(any()))
          .thenAnswer((_) async => const Ok(null));
      when(() => endNight()).thenAnswer((_) => ending);
      when(() => watchAlarm()).thenAnswer((_) => alarm.stream);
      when(() => smartWake()).thenAnswer((_) async => const Ok(false));
      when(() => snoozeAlarm()).thenAnswer((_) async => const Ok(null));
    });

    SleepCubit build() => SleepCubit(
      getNightStart,
      endNight,
      discardNight,
      watchAlarm,
      smartWake,
      snoozeAlarm,
      muteNightSounds,
      StopSoundsForAlarm(player),
      sleepTargets,
      watchBedTime,
      syncReminder,
      Analytics(telemetry),
      now: () => now,
    );

    void startedAgo(Duration ago) =>
        when(() => getNightStart())
            .thenAnswer((_) async => Ok(now.subtract(ago)));

    blocTest<SleepCubit, SleepState>(
      "the scene's moon starts at the computed bed time as it moves",
      setUp: () => startedAgo(const Duration(hours: 1)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        expect(cubit.state.bedTime, 22 * 60 + 30);
        bedTimes.add(22 * 60 + 50);
        await pumpEventQueue();
      },
      verify: (cubit) => expect(cubit.state.bedTime, 22 * 60 + 50),
    );

    blocTest<SleepCubit, SleepState>(
      "follows the sleeper's own targets for the scene as they change",
      setUp: () => startedAgo(const Duration(hours: 1)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        expect(cubit.state.targets, defaultTargets);
        targets.add(_own);
        await pumpEventQueue();
        expect(cubit.state.targets, _own);
        targets.add(defaultTargets);
        await pumpEventQueue();
      },
      verify: (cubit) => expect(cubit.state.targets, defaultTargets),
    );

    blocTest<SleepCubit, SleepState>(
      'a held night ends and analyses behind the check-in',
      setUp: () => startedAgo(const Duration(hours: 7)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        await cubit.held();
      },
      expect: () => [
        SleepState(startedAt: now.subtract(const Duration(hours: 7))),
        SleepState(
          phase: SleepPhase.ended,
          startedAt: now.subtract(const Duration(hours: 7)),
          endedAt: now,
          ending: ending,
        ),
      ],
      verify: (_) {
        verify(() => endNight()).called(1);
        // Once when the night is found running, once after it ended.
        verify(() => syncReminder()).called(2);
        expect(telemetry.of('night_end').single['how'], 'hold');
      },
    );

    blocTest<SleepCubit, SleepState>(
      'a night under 20 minutes asks first and can go on',
      setUp: () => startedAgo(const Duration(minutes: 12)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        await cubit.held();
        cubit.resume();
      },
      skip: 1,
      expect: () => [
        isA<SleepState>().having(
          (s) => s.phase,
          'phase',
          SleepPhase.confirmShort,
        ),
        isA<SleepState>().having((s) => s.phase, 'phase', SleepPhase.asleep),
      ],
      verify: (_) => verifyNever(() => endNight()),
    );

    blocTest<SleepCubit, SleepState>(
      'a kept short night ends',
      setUp: () => startedAgo(const Duration(minutes: 12)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        await cubit.held();
        cubit.keep();
      },
      skip: 2,
      expect: () => [
        isA<SleepState>().having((s) => s.phase, 'phase', SleepPhase.ended),
      ],
    );

    blocTest<SleepCubit, SleepState>(
      'a discarded short night is deleted',
      setUp: () {
        startedAgo(const Duration(minutes: 12));
        when(() => discardNight()).thenAnswer((_) async => const Ok(null));
      },
      build: build,
      act: (cubit) async {
        await cubit.start();
        await cubit.held();
        await cubit.discard();
      },
      skip: 2,
      expect: () => [
        isA<SleepState>().having(
          (s) => s.phase,
          'phase',
          SleepPhase.discarding,
        ),
        isA<SleepState>().having((s) => s.phase, 'phase', SleepPhase.discarded),
      ],
      verify: (_) {
        verifyNever(() => endNight());
        // Tonight's reminder comes back with the night gone.
        verify(() => syncReminder()).called(2);
      },
    );

    blocTest<SleepCubit, SleepState>(
      'a failed discard goes back to the night and says so',
      setUp: () {
        startedAgo(const Duration(minutes: 12));
        when(() => discardNight())
            .thenAnswer((_) async => const Err(UnknownFailure('x')));
      },
      build: build,
      act: (cubit) async {
        await cubit.start();
        await cubit.held();
        await cubit.discard();
      },
      skip: 3,
      expect: () => [
        SleepState(
          startedAt: now.subtract(const Duration(minutes: 12)),
          discardFailed: true,
        ),
      ],
      verify: (_) {
        verifyNever(() => endNight());
        // Only when the night was found running.
        verify(() => syncReminder()).called(1);
      },
    );

    blocTest<SleepCubit, SleepState>(
      'a hold reads the start again when the first read failed',
      setUp: () =>
          when(() => getNightStart())
              .thenAnswer((_) async => const Err(UnknownFailure('x'))),
      build: build,
      act: (cubit) async {
        await cubit.start();
        startedAgo(const Duration(minutes: 12));
        await cubit.held();
      },
      expect: () => [
        SleepState(startedAt: now.subtract(const Duration(minutes: 12))),
        SleepState(
          phase: SleepPhase.confirmShort,
          startedAt: now.subtract(const Duration(minutes: 12)),
        ),
      ],
      verify: (_) => verifyNever(() => endNight()),
    );

    final set = AlarmInfo(
      phase: AlarmPhase.scheduled,
      at: DateTime(2026, 12, 6, 7),
      window: const Duration(minutes: 30),
    );

    blocTest<SleepCubit, SleepState>(
      'follows the alarm',
      setUp: () => startedAgo(const Duration(hours: 7)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        alarm.add(set);
        await pumpEventQueue();
      },
      expect: () => [
        SleepState(startedAt: now.subtract(const Duration(hours: 7))),
        SleepState(
          startedAt: now.subtract(const Duration(hours: 7)),
          alarm: set,
        ),
      ],
    );

    blocTest<SleepCubit, SleepState>(
      'mutes capture sounds while the alarm rings, unmuted once snoozed',
      setUp: () => startedAgo(const Duration(hours: 7)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        for (final phase in [
          AlarmPhase.scheduled,
          AlarmPhase.alerting,
          AlarmPhase.alerting,
          AlarmPhase.snoozed,
          AlarmPhase.alerting,
        ]) {
          alarm.add(AlarmInfo(phase: phase, at: set.at));
          await pumpEventQueue();
        }
      },
      verify: (_) {
        verifyInOrder([
          () => muteNightSounds(true),
          () => muteNightSounds(false),
          () => muteNightSounds(true),
          // Closed while it rings.
          () => muteNightSounds(false),
        ]);
        verifyNoMoreInteractions(muteNightSounds);
      },
    );

    group('the sounds', () {
      const playing = SoundPlayback(status: SoundPlaybackStatus.playing);

      Future<void> phase(AlarmPhase phase) async {
        alarm.add(AlarmInfo(phase: phase));
        await pumpEventQueue();
      }

      setUp(() => startedAgo(const Duration(hours: 7)));

      test('fade out and stop when it rings, once capture is muted for '
          'it', () async {
        player.playback = playing;
        var mutedFirst = false;
        when(() => muteNightSounds(true)).thenAnswer((_) async {
          mutedFirst = player.calls.isEmpty;
          return const Ok(null);
        });
        final cubit = build();
        await cubit.start();
        await phase(AlarmPhase.scheduled);
        expect(player.calls, isEmpty);

        await phase(AlarmPhase.alerting);
        expect(mutedFirst, isTrue);
        expect(player.calls, ['stop']);
        expect(player.fades, [const Duration(seconds: 5)]);
        expect(player.playback.playing, isFalse);
        verifyNever(() => muteNightSounds(false));
        await cubit.close();
      });

      test('stay stopped through a snooze; played again, they stop at the '
          'next ring only', () async {
        player.playback = playing;
        final cubit = build();
        await cubit.start();
        await phase(AlarmPhase.alerting);
        await phase(AlarmPhase.snoozed);
        expect(player.played, isEmpty);
        expect(player.playback.playing, isFalse);

        player.playback = playing;
        await phase(AlarmPhase.snoozed);
        expect(player.calls, ['stop']);
        await phase(AlarmPhase.alerting);
        expect(player.calls, ['stop', 'stop']);

        // Played while it rings: a repeated status does not stop them.
        player.playback = playing;
        await phase(AlarmPhase.alerting);
        expect(player.calls, ['stop', 'stop']);
        await cubit.close();
      });

      test('stop when smart wake rings it', () async {
        player.playback = playing;
        when(() => smartWake()).thenAnswer((_) async {
          alarm.add(const AlarmInfo(phase: AlarmPhase.alerting));
          return const Ok(true);
        });
        final cubit = build();
        await cubit.start();
        await cubit.check();
        await pumpEventQueue();
        expect(player.fades, [const Duration(seconds: 5)]);
        await cubit.close();
      });

      test("are left to a timer's fade already running", () async {
        player.playback = const SoundPlayback(
          status: SoundPlaybackStatus.fadingOut,
        );
        final cubit = build();
        await cubit.start();
        await phase(AlarmPhase.alerting);
        expect(player.calls, isEmpty);
        await cubit.close();
      });

      test('still loading as it rings, they are stopped too', () async {
        final loaded = player.hold = Completer();
        unawaited(player.play(const SoundMix(theme: 'rain', layers: []), null));
        expect(player.playback.playing, isFalse);
        final cubit = build();
        await cubit.start();
        await phase(AlarmPhase.alerting);
        expect(player.calls, ['play', 'stop']);
        expect(player.fades, [const Duration(seconds: 5)]);

        loaded.complete();
        await pumpEventQueue();
        expect(player.playback.playing, isFalse);
        await cubit.close();
      });
    });

    blocTest<SleepCubit, SleepState>(
      'a failed mute is tried again on the next alarm status',
      setUp: () {
        startedAgo(const Duration(hours: 7));
        var calls = 0;
        when(() => muteNightSounds(any())).thenAnswer(
          (_) async =>
              ++calls == 1 ? const Err(UnknownFailure('x')) : const Ok(null),
        );
      },
      build: build,
      act: (cubit) async {
        await cubit.start();
        for (var i = 0; i < 3; i++) {
          alarm.add(const AlarmInfo(phase: AlarmPhase.alerting));
          await pumpEventQueue();
        }
      },
      verify: (_) {
        verify(() => muteNightSounds(true)).called(2);
        // Closed while it rings.
        verify(() => muteNightSounds(false)).called(1);
        verifyNoMoreInteractions(muteNightSounds);
      },
    );

    blocTest<SleepCubit, SleepState>(
      'a failed unmute is tried again on the minute check',
      setUp: () {
        startedAgo(const Duration(hours: 7));
        var unmutes = 0;
        when(() => muteNightSounds(true))
            .thenAnswer((_) async => const Ok(null));
        when(() => muteNightSounds(false)).thenAnswer(
          (_) async =>
              ++unmutes == 1 ? const Err(UnknownFailure('x')) : const Ok(null),
        );
      },
      build: build,
      act: (cubit) async {
        await cubit.start();
        alarm.add(const AlarmInfo(phase: AlarmPhase.alerting));
        await pumpEventQueue();
        alarm.add(const AlarmInfo(phase: AlarmPhase.snoozed));
        await pumpEventQueue();
        await cubit.check();
        await pumpEventQueue();
        await cubit.check();
        await pumpEventQueue();
      },
      verify: (_) {
        verifyInOrder([
          () => muteNightSounds(true),
          () => muteNightSounds(false),
          () => muteNightSounds(false),
        ]);
        verifyNoMoreInteractions(muteNightSounds);
      },
    );

    blocTest<SleepCubit, SleepState>(
      'closing unmutes the sounds it muted',
      setUp: () => startedAgo(const Duration(hours: 7)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        alarm.add(const AlarmInfo(phase: AlarmPhase.alerting));
        await pumpEventQueue();
        await cubit.close();
      },
      verify: (_) {
        verifyInOrder([
          () => muteNightSounds(true),
          () => muteNightSounds(false),
        ]);
        verifyNoMoreInteractions(muteNightSounds);
      },
    );

    blocTest<SleepCubit, SleepState>(
      'closing leaves sounds it never muted',
      setUp: () => startedAgo(const Duration(hours: 7)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        await cubit.close();
      },
      verify: (_) => verifyNever(() => muteNightSounds(any())),
    );

    blocTest<SleepCubit, SleepState>(
      'Hold to stop ends a short night without asking',
      setUp: () => startedAgo(const Duration(minutes: 12)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        alarm.add(const AlarmInfo(phase: AlarmPhase.alerting));
        await pumpEventQueue();
        cubit.stopAlarm();
      },
      skip: 2,
      expect: () => [
        isA<SleepState>().having((s) => s.phase, 'phase', SleepPhase.ended),
      ],
      verify: (_) => verify(() => endNight()).called(1),
    );

    blocTest<SleepCubit, SleepState>(
      'the alarm stopped on the lock screen ends the night',
      setUp: () => startedAgo(const Duration(minutes: 12)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        alarm
          ..add(const AlarmInfo(phase: AlarmPhase.alerting))
          ..add(const AlarmInfo(phase: AlarmPhase.stopped));
        await pumpEventQueue();
      },
      skip: 2,
      expect: () => [
        isA<SleepState>().having((s) => s.phase, 'phase', SleepPhase.asleep),
        isA<SleepState>().having((s) => s.phase, 'phase', SleepPhase.ended),
      ],
      verify: (_) => verify(() => endNight()).called(1),
    );

    blocTest<SleepCubit, SleepState>(
      'each check lets smart wake ring the alarm',
      setUp: () => startedAgo(const Duration(hours: 7)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        await cubit.check();
        await cubit.check();
      },
      verify: (_) => verify(() => smartWake()).called(2),
    );

    const ringing = AlarmInfo(
      phase: AlarmPhase.alerting,
      canSnooze: true,
      snooze: Duration(minutes: 5),
    );

    blocTest<SleepCubit, SleepState>(
      'snooze snoozes the ringing alarm',
      setUp: () => startedAgo(const Duration(hours: 7)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        alarm.add(ringing);
        await pumpEventQueue();
        await cubit.snooze();
      },
      skip: 1,
      expect: () => [
        SleepState(
          startedAt: now.subtract(const Duration(hours: 7)),
          alarm: ringing,
          canSnooze: true,
        ),
      ],
      verify: (_) => verify(() => snoozeAlarm()).called(1),
    );

    blocTest<SleepCubit, SleepState>(
      'no snooze that would end past the 14 hours',
      setUp: () => startedAgo(const Duration(hours: 13, minutes: 57)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        alarm.add(ringing);
        await pumpEventQueue();
        await cubit.snooze();
      },
      skip: 1,
      expect: () => [
        SleepState(
          startedAt: now.subtract(const Duration(hours: 13, minutes: 57)),
          alarm: ringing,
        ),
      ],
      verify: (_) => verifyNever(() => snoozeAlarm()),
    );

    blocTest<SleepCubit, SleepState>(
      'snooze goes at the minute check once it would end past the 14 hours',
      setUp: () => startedAgo(const Duration(hours: 13, minutes: 55)),
      build: () => SleepCubit(
        getNightStart,
        endNight,
        discardNight,
        watchAlarm,
        smartWake,
        snoozeAlarm,
        muteNightSounds,
        StopSoundsForAlarm(player),
        sleepTargets,
        watchBedTime,
        syncReminder,
        Analytics(telemetry),
        now: () => clock,
      ),
      act: (cubit) async {
        await cubit.start();
        alarm.add(ringing);
        await pumpEventQueue();
        clock = now.add(const Duration(minutes: 1));
        await cubit.check();
      },
      skip: 1,
      expect: () => [
        SleepState(
          startedAt: now.subtract(const Duration(hours: 13, minutes: 55)),
          alarm: ringing,
          canSnooze: true,
        ),
        SleepState(
          startedAt: now.subtract(const Duration(hours: 13, minutes: 55)),
          alarm: ringing,
        ),
      ],
    );

    blocTest<SleepCubit, SleepState>(
      'a session that ended by itself ends the night',
      setUp: () => startedAgo(const Duration(hours: 14)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        when(() => getNightStart()).thenAnswer((_) async => const Ok(null));
        await cubit.check();
      },
      skip: 1,
      expect: () => [
        isA<SleepState>().having((s) => s.phase, 'phase', SleepPhase.ended),
      ],
      verify: (_) => verifyNever(() => smartWake()),
    );
  });

  group('CheckInCubit', () {
    late _MockCheckInNight checkIn;

    setUp(() {
      checkIn = _MockCheckInNight();
      when(() => checkIn(any())).thenAnswer(
        (call) async => Ok(
          night.withCheckIn(
            mood: (call.positionalArguments.single as CheckIn).mood,
            note: 'late',
            updatedAt: now,
          ),
        ),
      );
    });

    blocTest<CheckInCubit, CheckInState>(
      'edits at once and checks in once the night is kept',
      build: () => CheckInCubit(
        () async => Ok(EndedNight(night, saved: true)),
        checkIn,
        Analytics(telemetry),
      ),
      act: (cubit) async {
        await cubit.start();
        cubit
          ..setMood(4)
          ..setNote('late');
        await cubit.submit();
      },
      skip: 3,
      expect: () => [
        const CheckInState(status: CheckInStatus.saving, mood: 4, note: 'late'),
        isA<CheckInState>()
            .having((s) => s.status, 'status', CheckInStatus.done)
            .having((s) => s.ended?.night.mood, 'mood', 4)
            .having((s) => s.ended?.saved, 'saved', isTrue),
      ],
      verify: (_) =>
          verify(() => checkIn((day: day, mood: 4, note: 'late'))).called(1),
    );

    blocTest<CheckInCubit, CheckInState>(
      'skipping reports the night without answers',
      build: () => CheckInCubit(
        () async => Ok(EndedNight(night, saved: true)),
        checkIn,
        Analytics(telemetry),
      ),
      act: (cubit) async {
        await cubit.start();
        await cubit.skip();
      },
      skip: 2,
      expect: () => [
        CheckInState(
          status: CheckInStatus.done,
          ended: EndedNight(night, saved: true),
        ),
      ],
      verify: (_) => verifyNever(() => checkIn(any())),
    );

    blocTest<CheckInCubit, CheckInState>(
      'a night not kept carries its answers to the report only',
      build: () => CheckInCubit(
        () async => Ok(EndedNight(night, saved: false)),
        checkIn,
        Analytics(telemetry),
      ),
      act: (cubit) async {
        await cubit.start();
        cubit.setMood(2);
        await cubit.submit();
      },
      skip: 3,
      expect: () => [
        isA<CheckInState>()
            .having((s) => s.ended?.night.mood, 'mood', 2)
            .having((s) => s.ended?.saved, 'saved', isFalse),
      ],
      verify: (_) => verifyNever(() => checkIn(any())),
    );

    blocTest<CheckInCubit, CheckInState>(
      'a failed analysis fails and loads again on the next tap',
      build: () {
        var calls = 0;
        return CheckInCubit(
          () async => ++calls == 1
              ? const Err(UnknownFailure('x'))
              : Ok(EndedNight(night, saved: true)),
          checkIn,
          Analytics(telemetry),
        );
      },
      act: (cubit) async {
        await cubit.start();
        await cubit.skip();
        await cubit.skip();
      },
      skip: 1,
      expect: () => [
        const CheckInState(status: CheckInStatus.saving),
        const CheckInState(status: CheckInStatus.failed),
        const CheckInState(status: CheckInStatus.saving),
        isA<CheckInState>().having(
          (s) => s.status,
          'status',
          CheckInStatus.done,
        ),
      ],
    );

    blocTest<CheckInCubit, CheckInState>(
      'a later check-in starts from the stored answers',
      build: () => CheckInCubit(
        () async => Ok(
          EndedNight(
            night.withCheckIn(mood: 5, note: 'Slept in', updatedAt: now),
            saved: true,
          ),
        ),
        checkIn,
        Analytics(telemetry),
        prefill: true,
      ),
      act: (cubit) => cubit.start(),
      expect: () => [
        isA<CheckInState>()
            .having((s) => s.status, 'status', CheckInStatus.editing)
            .having((s) => (s.mood, s.note), 'answers', (5, 'Slept in'))
            .having((s) => s.ended?.night.day, 'night', day),
      ],
    );
  });

  group('NightReportCubit', () {
    late _MockWatchNights watchNights;
    late _MockMarkReportSeen markReportSeen;
    late _MockGetNightVitals vitals;
    late _MockDeleteNight deleteNight;
    late _MockGetPickedTags pickedTags;
    late _MockSetNightTags setTags;
    late _MockReadDayActivity activity;
    late _MockGetNightReviewMoment reviewMoment;
    late StreamController<List<Night>> nights;

    setUp(() {
      watchNights = _MockWatchNights();
      markReportSeen = _MockMarkReportSeen();
      vitals = _MockGetNightVitals();
      when(() => vitals(any()))
          .thenAnswer((_) async => const Ok(SleepVitals(lowestHeartRate: 52)));
      deleteNight = _MockDeleteNight();
      when(() => deleteNight(any())).thenAnswer((_) async => const Ok(null));
      nights = StreamController();
      when(() => watchNights(day)).thenAnswer((_) => nights.stream);
      when(() => markReportSeen(any())).thenAnswer((_) async => const Ok(null));
      pickedTags = _MockGetPickedTags();
      setTags = _MockSetNightTags();
      activity = _MockReadDayActivity();
      reviewMoment = _MockGetNightReviewMoment();
      when(() => reviewMoment(any())).thenAnswer((_) async => const Ok(null));
      // Unanswered unless a test answers: the order and workouts change
      // nothing else.
      when(() => pickedTags())
          .thenAnswer((_) => Completer<Result<Set<NightTag>>>().future);
      when(() => activity(any()))
          .thenAnswer((_) => Completer<Result<List<DayActivity>>>().future);
    });

    // Not awaited: a stream nobody listened to never reports it closed.
    tearDown(() => unawaited(nights.close()));

    final tracked = phoneNight();
    final wearable = tracked.keeping(
      manualNight(day),
      updatedAt: tracked.updatedAt,
    );

    NightReportCubit report() => NightReportCubit(
      day,
      null,
      watchNights,
      markReportSeen,
      vitals,
      deleteNight,
      pickedTags,
      setTags,
      activity,
      reviewMoment,
      Analytics(telemetry),
    );

    group('tags', () {
      setUp(() {
        when(() => pickedTags())
            .thenAnswer((_) async => const Ok({NightTag.nap}));
        when(() => activity(any())).thenAnswer(
          (_) async => Ok([
            DayActivity(
              day: DateTime.utc(2026, 12, 5),
              steps: 4000,
              workouts: [
                for (final hour in [18, 23])
                  Workout(
                    start: DateTime.utc(2026, 12, 5, hour, 30),
                    end: DateTime.utc(2026, 12, 5, hour + 1),
                  ),
              ],
            ),
          ]),
        );
      });

      test('orders the tags and keeps the workouts before the night', () async {
        final cubit = report()..start();
        nights.add([night]);
        await Future<void>.delayed(Duration.zero);
        await Future<void>.delayed(Duration.zero);
        expect(cubit.state.tagOrder.first, NightTag.nap);
        expect(cubit.state.eveningWorkouts, [
          DateTime.utc(2026, 12, 5, 18, 30).toLocal(),
        ]);
        verify(
          () => activity((
            first: DateTime.utc(2026, 12, 5),
            last: DateTime.utc(2026, 12, 5),
          )),
        ).called(1);
        await cubit.close();
      });

      test('saves the tags of a kept night', () async {
        when(() => setTags(any())).thenAnswer((_) async => Ok(night));
        final cubit = report()..start();
        nights.add([night]);
        await Future<void>.delayed(Duration.zero);
        await cubit.setTags({NightTag.alcohol});
        final saved =
            verify(() => setTags(captureAny())).captured.single as NightTags;
        expect(saved.day, day);
        expect(saved.tags, {NightTag.alcohol});
        expect(cubit.state.failedTagSaves, 0);
        await cubit.close();
      });

      test('counts a save that failed', () async {
        when(() => setTags(any()))
            .thenAnswer((_) async => const Err(UnknownFailure('disk')));
        final cubit = report()..start();
        nights.add([night]);
        await Future<void>.delayed(Duration.zero);
        await cubit.setTags({NightTag.alcohol});
        expect(cubit.state.failedTagSaves, 1);
        await cubit.close();
      });

      test('does not save the tags of a night not kept', () async {
        final cubit = NightReportCubit(
          day,
          EndedNight(night, saved: false),
          watchNights,
          markReportSeen,
          vitals,
          deleteNight,
          pickedTags,
          setTags,
          activity,
          reviewMoment,
          Analytics(telemetry),
        )..start();
        await cubit.setTags({NightTag.alcohol});
        verifyNever(() => setTags(any()));
        await cubit.close();
      });
    });

    blocTest<NightReportCubit, NightReportState>(
      'a manual night does not replay',
      build: report,
      act: (cubit) async {
        cubit.start();
        nights.add([night]);
      },
      expect: () => [
        NightReportState(status: NightReportStatus.ready, night: night),
      ],
      verify: (_) => verifyNever(() => markReportSeen(any())),
    );

    blocTest<NightReportCubit, NightReportState>(
      'the first opening replays once and marks the night seen',
      build: report,
      act: (cubit) async {
        cubit.start();
        nights.add([tracked]);
        await Future<void>.delayed(Duration.zero);
        nights.add([tracked.withReportSeen()]);
        await Future<void>.delayed(Duration.zero);
        await cubit.replayed();
      },
      expect: () => [
        NightReportState(
          status: NightReportStatus.ready,
          night: tracked,
          replay: true,
        ),
        NightReportState(
          status: NightReportStatus.ready,
          night: tracked.withReportSeen(),
          replay: true,
        ),
        NightReportState(
          status: NightReportStatus.ready,
          night: tracked.withReportSeen(),
        ),
      ],
      verify: (_) => verify(() => markReportSeen(day)).called(1),
    );

    blocTest<NightReportCubit, NightReportState>(
      "a kept night's replay ends in its review moment",
      setUp: () => when(
        () => reviewMoment(any()),
      ).thenAnswer((_) async => const Ok((id: '2026-12-06', highlight: true))),
      build: report,
      act: (cubit) async {
        cubit.start();
        nights.add([tracked]);
        await Future<void>.delayed(Duration.zero);
        await cubit.replayed();
        // A later list keeps it.
        nights.add([tracked.withReportSeen()]);
      },
      skip: 2,
      expect: () => [
        NightReportState(
          status: NightReportStatus.ready,
          night: tracked,
          reviewMoment: (id: '2026-12-06', highlight: true),
        ),
        NightReportState(
          status: NightReportStatus.ready,
          night: tracked.withReportSeen(),
          reviewMoment: (id: '2026-12-06', highlight: true),
        ),
      ],
      verify: (_) => verify(() => reviewMoment(tracked)).called(1),
    );

    blocTest<NightReportCubit, NightReportState>(
      'a night not kept is no review moment',
      build: () => NightReportCubit(
        day,
        EndedNight(tracked, saved: false),
        watchNights,
        markReportSeen,
        vitals,
        deleteNight,
        pickedTags,
        setTags,
        activity,
        reviewMoment,
        Analytics(telemetry),
      ),
      act: (cubit) async {
        cubit.start();
        await cubit.replayed();
      },
      skip: 1,
      expect: () => [
        NightReportState(status: NightReportStatus.ready, night: tracked),
      ],
      verify: (_) => verifyNever(() => reviewMoment(any())),
    );

    blocTest<NightReportCubit, NightReportState>(
      'a seen night does not replay',
      build: report,
      act: (cubit) async {
        cubit.start();
        nights.add([tracked.withReportSeen()]);
      },
      expect: () => [
        NightReportState(
          status: NightReportStatus.ready,
          night: tracked.withReportSeen(),
        ),
      ],
      verify: (_) => verifyNever(() => markReportSeen(any())),
    );

    blocTest<NightReportCubit, NightReportState>(
      'a night not kept is shown as it came',
      build: () => NightReportCubit(
        day,
        EndedNight(night, saved: false),
        watchNights,
        markReportSeen,
        vitals,
        deleteNight,
        pickedTags,
        setTags,
        activity,
        reviewMoment,
        Analytics(telemetry),
      ),
      act: (cubit) => cubit.start(),
      expect: () => [
        NightReportState(
          status: NightReportStatus.ready,
          night: night,
          replay: true,
        ),
      ],
      verify: (_) => verifyNever(() => watchNights(any())),
    );

    blocTest<NightReportCubit, NightReportState>(
      "a wearable's night replays with its vitals, read again when it changes",
      build: report,
      act: (cubit) async {
        cubit.start();
        nights.add([wearable]);
        await Future<void>.delayed(Duration.zero);
        nights.add([wearable.withReportSeen()]);
      },
      expect: () => [
        NightReportState(
          status: NightReportStatus.ready,
          night: wearable,
          replay: true,
          vitals: const SleepVitals(lowestHeartRate: 52),
        ),
        NightReportState(
          status: NightReportStatus.ready,
          night: wearable.withReportSeen(),
          replay: true,
          vitals: const SleepVitals(lowestHeartRate: 52),
        ),
      ],
      verify: (_) {
        verify(() => vitals(day)).called(2);
        verify(() => markReportSeen(day)).called(1);
      },
    );

    blocTest<NightReportCubit, NightReportState>(
      "a wearable's night keeps its replay when marked seen while its "
      'vitals are read',
      setUp: () {
        final slow = Completer<Result<SleepVitals>>();
        when(() => vitals(day)).thenAnswer((_) => slow.future);
        when(() => markReportSeen(day)).thenAnswer((_) async {
          nights.add([wearable.withReportSeen()]);
          // After the new list has come.
          Timer.run(
            () => slow.complete(const Ok(SleepVitals(lowestHeartRate: 52))),
          );
          return const Ok(null);
        });
      },
      build: report,
      act: (cubit) async {
        cubit.start();
        nights.add([wearable]);
        await Future<void>.delayed(const Duration(milliseconds: 10));
      },
      expect: () => [
        NightReportState(
          status: NightReportStatus.ready,
          night: wearable.withReportSeen(),
          replay: true,
          vitals: const SleepVitals(lowestHeartRate: 52),
        ),
      ],
      verify: (_) => verify(() => markReportSeen(day)).called(1),
    );

    blocTest<NightReportCubit, NightReportState>(
      'a replayed night that drops out and comes back does not replay again',
      build: report,
      act: (cubit) async {
        cubit.start();
        nights.add([tracked]);
        await Future<void>.delayed(Duration.zero);
        await cubit.replayed();
        nights.add([]);
        await Future<void>.delayed(Duration.zero);
        nights.add([tracked.withReportSeen()]);
      },
      skip: 3,
      expect: () => [
        NightReportState(
          status: NightReportStatus.ready,
          night: tracked.withReportSeen(),
        ),
      ],
      verify: (_) => verify(() => markReportSeen(day)).called(1),
    );

    blocTest<NightReportCubit, NightReportState>(
      "a phone night's vitals are not read",
      build: report,
      act: (cubit) async {
        cubit.start();
        nights.add([tracked.withReportSeen()]);
      },
      expect: () => [
        NightReportState(
          status: NightReportStatus.ready,
          night: tracked.withReportSeen(),
        ),
      ],
      verify: (_) => verifyNever(() => vitals(any())),
    );

    blocTest<NightReportCubit, NightReportState>(
      'a day without its night is missing',
      build: report,
      act: (cubit) async {
        cubit.start();
        nights.add([manualNight(DateTime.utc(2026, 12, 7))]);
      },
      expect: () => [const NightReportState(status: NightReportStatus.missing)],
    );

    group('delete', () {
      final ready = NightReportState(
        status: NightReportStatus.ready,
        night: night,
      );

      Future<void> open(NightReportCubit cubit) async {
        cubit.start();
        nights.add([night]);
        await Future<void>.delayed(Duration.zero);
      }

      blocTest<NightReportCubit, NightReportState>(
        'deletes the night and is done with it, ignoring it going away',
        setUp: () => when(() => deleteNight(day)).thenAnswer((_) async {
          nights.add(const []);
          await Future<void>.delayed(Duration.zero);
          return const Ok(null);
        }),
        build: report,
        act: (cubit) async {
          await open(cubit);
          await cubit.delete();
        },
        expect: () => [
          ready,
          ready.copyWith(status: NightReportStatus.deleting),
          ready.copyWith(status: NightReportStatus.deleted),
        ],
        verify: (_) => verify(() => deleteNight(day)).called(1),
      );

      blocTest<NightReportCubit, NightReportState>(
        'a failed delete keeps the night and is counted',
        setUp: () =>
            when(() => deleteNight(day))
                .thenAnswer((_) async => const Err(UnknownFailure('disk'))),
        build: report,
        act: (cubit) async {
          await open(cubit);
          await cubit.delete();
        },
        expect: () => [
          ready,
          ready.copyWith(status: NightReportStatus.deleting),
          ready.copyWith(failedDeletes: 1),
        ],
      );

      blocTest<NightReportCubit, NightReportState>(
        'does nothing before the night is ready',
        build: report,
        act: (cubit) async {
          cubit.start();
          await cubit.delete();
        },
        expect: () => <NightReportState>[],
        verify: (_) => verifyNever(() => deleteNight(any())),
      );

      blocTest<NightReportCubit, NightReportState>(
        'does nothing to a night that was not kept',
        build: () => NightReportCubit(
          day,
          EndedNight(night, saved: false),
          watchNights,
          markReportSeen,
          vitals,
          deleteNight,
          pickedTags,
          setTags,
          activity,
          reviewMoment,
          Analytics(telemetry),
        ),
        act: (cubit) async {
          cubit.start();
          await cubit.delete();
        },
        skip: 1,
        expect: () => <NightReportState>[],
        verify: (_) => verifyNever(() => deleteNight(any())),
      );

      blocTest<NightReportCubit, NightReportState>(
        'does nothing while a delete is under way',
        setUp: () {
          final done = Completer<Result<void>>();
          when(() => deleteNight(day)).thenAnswer((_) => done.future);
        },
        build: report,
        act: (cubit) async {
          await open(cubit);
          unawaited(cubit.delete());
          await cubit.delete();
        },
        expect: () => [
          ready,
          ready.copyWith(status: NightReportStatus.deleting),
        ],
        verify: (_) => verify(() => deleteNight(day)).called(1),
      );
    });
  });
}

const _own = UserTargets(goalMinutes: 420, wakeTime: 480);
