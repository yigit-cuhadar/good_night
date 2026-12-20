import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/onboarding/domain/onboarding_events.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/onboarding/presentation/paywall_stage_cubit.dart';
import 'package:mocktail/mocktail.dart';

class _MockComplete extends Mock implements CompleteOnboarding {}

class _MockGet extends Mock implements GetOnboarding {}

class _MockMarkSeen extends Mock implements MarkTrialStepSeen {}

class _MockEvents extends Mock implements OnboardingEvents {}

Plan _yearly({OfferPeriod? trial, WinBackOffer? winBack}) => Plan(
  id: 'y',
  period: PlanPeriod.yearly,
  price: r'$39.99',
  priceAmount: 39.99,
  currencyCode: 'USD',
  trial: trial,
  winBack: winBack,
);

void main() {
  late _MockComplete complete;
  late _MockGet get;
  late _MockMarkSeen markSeen;
  late _MockEvents events;
  const failure = UnknownFailure('disk');

  setUpAll(() => registerFallbackValue(const NoParams()));

  setUp(() {
    complete = _MockComplete();
    get = _MockGet();
    markSeen = _MockMarkSeen();
    events = _MockEvents();
    when(() => markSeen(any())).thenAnswer((_) async => const Ok(null));
    when(() => events.onboardingTrialStep()).thenAnswer((_) async {});
  });

  PaywallStageCubit build() =>
      PaywallStageCubit(complete, get, markSeen, events);

  blocTest<PaywallStageCubit, PaywallStageState>(
    'finishing marks onboarding done',
    setUp: () =>
        when(() => complete(any())).thenAnswer((_) async => const Ok(null)),
    build: build,
    act: (cubit) => cubit.finish(),
    expect: () => [
      const PaywallStageState(busy: true),
      const PaywallStageState(),
    ],
  );

  blocTest<PaywallStageCubit, PaywallStageState>(
    'a failure is shown and finishing tries again',
    setUp: () =>
        when(() => complete(any())).thenAnswer((_) async => const Err(failure)),
    build: build,
    act: (cubit) async {
      await cubit.finish();
      when(() => complete(any())).thenAnswer((_) async => const Ok(null));
      await cubit.finish();
    },
    expect: () => [
      const PaywallStageState(busy: true),
      const PaywallStageState(failure: failure),
      const PaywallStageState(busy: true),
      const PaywallStageState(),
    ],
  );

  group('the trial step', () {
    blocTest<PaywallStageCubit, PaywallStageState>(
      'reads whether it was passed',
      setUp: () => when(() => get(any())).thenAnswer(
        (_) async => const Ok(
          Onboarding(
            progress: OnboardingProgress(
              stage: OnboardingStage.paywall,
              trialStepSeen: true,
            ),
          ),
        ),
      ),
      build: build,
      act: (cubit) => cubit.load(),
      expect: () => [const PaywallStageState(trialStepSeen: true)],
    );

    blocTest<PaywallStageCubit, PaywallStageState>(
      'unreadable, it shows again',
      setUp: () =>
          when(() => get(any())).thenAnswer((_) async => const Err(failure)),
      build: build,
      act: (cubit) => cubit.load(),
      expect: () => [const PaywallStageState(trialStepSeen: false)],
    );

    blocTest<PaywallStageCubit, PaywallStageState>(
      'Continue keeps it passed, once, and finishing keeps that',
      setUp: () {
        when(() => get(any())).thenAnswer((_) async => const Ok(Onboarding()));
        when(() => complete(any())).thenAnswer((_) async => const Ok(null));
      },
      build: build,
      act: (cubit) async {
        await cubit.load();
        await cubit.trialStepPassed();
        await cubit.trialStepPassed();
        await cubit.finish();
      },
      expect: () => [
        const PaywallStageState(trialStepSeen: false),
        const PaywallStageState(trialStepSeen: true),
        const PaywallStageState(busy: true, trialStepSeen: true),
        const PaywallStageState(trialStepSeen: true),
      ],
      verify: (_) => verify(() => markSeen(any())).called(1),
    );

    blocTest<PaywallStageCubit, PaywallStageState>(
      'not kept, the paywall still shows',
      setUp: () =>
          when(() => markSeen(any()))
              .thenAnswer((_) async => const Err(failure)),
      build: build,
      act: (cubit) => cubit.trialStepPassed(),
      expect: () => [const PaywallStageState(trialStepSeen: true)],
    );

    test('logs itself once as a step', () {
      build()
        ..trialStepShown()
        ..trialStepShown();
      verify(() => events.onboardingTrialStep()).called(1);
    });
  });

  group('trialStepNights', () {
    final today = DateTime(2026, 12, 20);
    int? nights(Plan? plan, {bool onboarding = true, bool seen = false}) =>
        trialStepNights(
          onboarding: onboarding,
          seen: seen,
          selected: plan,
          today: today,
        );

    test("a week's trial in onboarding: seven nights", () {
      expect(nights(_yearly(trial: const OfferPeriod(7, PeriodUnit.day))), 7);
      expect(nights(_yearly(trial: const OfferPeriod(1, PeriodUnit.week))), 7);
    });

    test('a three-day trial: three nights', () {
      expect(nights(_yearly(trial: const OfferPeriod(3, PeriodUnit.day))), 3);
    });

    test('no step without a trial, for a one-day trial or a win-back', () {
      expect(nights(_yearly()), isNull);
      expect(
        nights(_yearly(trial: const OfferPeriod(1, PeriodUnit.day))),
        isNull,
      );
      expect(
        nights(
          _yearly(
            trial: const OfferPeriod(7, PeriodUnit.day),
            winBack: const WinBackOffer.free(
              'w',
              OfferPeriod(1, PeriodUnit.month),
            ),
          ),
        ),
        isNull,
      );
    });

    test('no step for a lapsed user, once passed, or before the plans', () {
      final week = _yearly(trial: const OfferPeriod(7, PeriodUnit.day));
      expect(nights(week, onboarding: false), isNull);
      expect(nights(week, seen: true), isNull);
      expect(nights(null), isNull);
    });
  });
}
