import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/onboarding/domain/sleep_plan.dart';
import 'package:good_night/features/onboarding/presentation/bedtime_nudge_cubit.dart';
import 'package:good_night/features/onboarding/presentation/steps/bedtime_nudge_step.dart';
import 'package:mocktail/mocktail.dart';

import '../analytics/recording_telemetry.dart';

class _MockPlan extends Mock implements GetSleepPlan {}

class _MockAccess extends Mock implements GetNotificationAccess {}

class _MockAsked extends Mock implements GetNotificationsAsked {}

class _MockRequest extends Mock implements RequestNotificationAccess {}

class _MockOpen extends Mock implements OpenNotificationSettings {}

final telemetry = RecordingTelemetry();

void main() {
  late _MockPlan plan;
  late _MockAccess access;
  late _MockAsked asked;
  late _MockRequest request;
  late _MockOpen open;
  const failure = UnknownFailure('os');
  const thePlan = SleepPlan(
    targets: defaultTargets,
    window: Duration(minutes: 30),
    lead: Duration(minutes: 30),
    reminderOn: false,
  );

  setUpAll(() => registerFallbackValue(const NoParams()));

  setUp(() {
    plan = _MockPlan();
    access = _MockAccess();
    asked = _MockAsked();
    request = _MockRequest();
    open = _MockOpen();
    when(() => plan()).thenAnswer((_) async => const Ok(thePlan));
    when(() => access(any())).thenAnswer((_) async => const Ok(false));
    when(() => asked(any())).thenAnswer((_) async => const Ok(false));
    when(() => request(any())).thenAnswer((_) async => const Ok(true));
    when(() => open(any())).thenAnswer((_) async => const Ok(null));
  });

  BedtimeNudgeCubit build() => BedtimeNudgeCubit(
    plan,
    access,
    asked,
    request,
    open,
    Analytics(telemetry),
  );

  group('load', () {
    blocTest<BedtimeNudgeCubit, BedtimeNudgeState>(
      'never asked: the story, then Allow notifications',
      build: build,
      act: (cubit) => cubit.load(),
      expect: () => const [
        BedtimeNudgeState(plan: thePlan, ask: NudgeAsk.allow),
      ],
    );

    blocTest<BedtimeNudgeCubit, BedtimeNudgeState>(
      'refused at Smart wake (asked, not allowed): Notifications are off at '
      'once (R8 A)',
      setUp: () =>
          when(() => asked(any())).thenAnswer((_) async => const Ok(true)),
      build: build,
      act: (cubit) => cubit.load(),
      expect: () => const [
        BedtimeNudgeState(plan: thePlan, ask: NudgeAsk.refusedAtAlarm),
      ],
      verify: (_) => verifyNever(() => request(any())),
    );

    blocTest<BedtimeNudgeCubit, BedtimeNudgeState>(
      'allowed already: the step moves on without asking (R5 B)',
      setUp: () =>
          when(() => access(any())).thenAnswer((_) async => const Ok(true)),
      build: build,
      act: (cubit) => cubit.load(),
      expect: () => const [BedtimeNudgeState(plan: thePlan, done: true)],
      verify: (_) {
        verifyNever(() => asked(any()));
        verifyNever(() => request(any()));
      },
    );

    blocTest<BedtimeNudgeCubit, BedtimeNudgeState>(
      'unknown access and ask: the story with Allow',
      setUp: () {
        when(() => access(any())).thenAnswer((_) async => const Err(failure));
        when(() => asked(any())).thenAnswer((_) async => const Err(failure));
      },
      build: build,
      act: (cubit) => cubit.load(),
      expect: () => const [
        BedtimeNudgeState(plan: thePlan, ask: NudgeAsk.allow),
      ],
    );
  });

  group('allow', () {
    blocTest<BedtimeNudgeCubit, BedtimeNudgeState>(
      'asks through the request use case; allowed, it moves on',
      build: build,
      seed: () => const BedtimeNudgeState(plan: thePlan, ask: NudgeAsk.allow),
      act: (cubit) => cubit.allow(),
      expect: () => const [
        BedtimeNudgeState(plan: thePlan, ask: NudgeAsk.allow, asking: true),
        BedtimeNudgeState(plan: thePlan, ask: NudgeAsk.allow, done: true),
      ],
      verify: (_) => verify(() => request(any())).called(1),
    );

    blocTest<BedtimeNudgeCubit, BedtimeNudgeState>(
      'refused here, the panel points to Settings and the step stays',
      setUp: () =>
          when(() => request(any())).thenAnswer((_) async => const Ok(false)),
      build: build,
      seed: () => const BedtimeNudgeState(plan: thePlan, ask: NudgeAsk.allow),
      act: (cubit) => cubit.allow(),
      expect: () => const [
        BedtimeNudgeState(plan: thePlan, ask: NudgeAsk.allow, asking: true),
        BedtimeNudgeState(plan: thePlan, ask: NudgeAsk.declined),
      ],
    );

    blocTest<BedtimeNudgeCubit, BedtimeNudgeState>(
      'a failed ask is a refusal',
      setUp: () =>
          when(() => request(any()))
              .thenAnswer((_) async => const Err(failure)),
      build: build,
      seed: () => const BedtimeNudgeState(plan: thePlan, ask: NudgeAsk.allow),
      act: (cubit) => cubit.allow(),
      skip: 1,
      expect: () => const [
        BedtimeNudgeState(plan: thePlan, ask: NudgeAsk.declined),
      ],
    );
  });

  group('back from Settings', () {
    blocTest<BedtimeNudgeCubit, BedtimeNudgeState>(
      'Turn on opens the app\'s page in Settings',
      build: build,
      seed: () =>
          const BedtimeNudgeState(plan: thePlan, ask: NudgeAsk.refusedAtAlarm),
      act: (cubit) => cubit.openSettings(),
      expect: () => const <BedtimeNudgeState>[],
      verify: (_) => verify(() => open(any())).called(1),
    );

    blocTest<BedtimeNudgeCubit, BedtimeNudgeState>(
      'allowed meanwhile: the step moves on',
      setUp: () =>
          when(() => access(any())).thenAnswer((_) async => const Ok(true)),
      build: build,
      seed: () =>
          const BedtimeNudgeState(plan: thePlan, ask: NudgeAsk.refusedAtAlarm),
      act: (cubit) => cubit.resumed(),
      expect: () => const [
        BedtimeNudgeState(
          plan: thePlan,
          ask: NudgeAsk.refusedAtAlarm,
          done: true,
        ),
      ],
    );

    blocTest<BedtimeNudgeCubit, BedtimeNudgeState>(
      'still off: the panel stays',
      build: build,
      seed: () =>
          const BedtimeNudgeState(plan: thePlan, ask: NudgeAsk.refusedAtAlarm),
      act: (cubit) => cubit.resumed(),
      expect: () => const <BedtimeNudgeState>[],
    );

    blocTest<BedtimeNudgeCubit, BedtimeNudgeState>(
      'the system prompt closing is left to the ask',
      build: build,
      seed: () => const BedtimeNudgeState(
        plan: thePlan,
        ask: NudgeAsk.allow,
        asking: true,
      ),
      act: (cubit) => cubit.resumed(),
      expect: () => const <BedtimeNudgeState>[],
      verify: (_) => verifyNever(() => access(any())),
    );
  });

  blocTest<BedtimeNudgeCubit, BedtimeNudgeState>(
    'Not now moves on and stores nothing, asks nothing (R1 B)',
    build: build,
    seed: () =>
        const BedtimeNudgeState(plan: thePlan, ask: NudgeAsk.refusedAtAlarm),
    act: (cubit) => cubit.notNow(),
    expect: () => const [
      BedtimeNudgeState(
        plan: thePlan,
        ask: NudgeAsk.refusedAtAlarm,
        done: true,
      ),
    ],
    verify: (_) {
      verifyNever(() => request(any()));
      verifyNever(() => open(any()));
    },
  );

  test('the story says the lead as words', () {
    final l10n = currentLocalizations();
    String line(int minutes) =>
        leadLine(l10n, Duration(minutes: minutes), '11:00 PM');
    expect(line(30), 'Half an hour before your 11:00 PM bed time.');
    expect(line(60), 'An hour before your 11:00 PM bed time.');
    expect(line(15), '15 minutes before your 11:00 PM bed time.');
    expect(line(45), '45 minutes before your 11:00 PM bed time.');
  });
}
