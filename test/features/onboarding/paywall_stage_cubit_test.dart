import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/onboarding/presentation/paywall_stage_cubit.dart';
import 'package:mocktail/mocktail.dart';

class _MockComplete extends Mock implements CompleteOnboarding {}

void main() {
  late _MockComplete complete;
  const failure = UnknownFailure('disk');

  setUpAll(() => registerFallbackValue(const NoParams()));

  setUp(() => complete = _MockComplete());

  blocTest<PaywallStageCubit, PaywallStageState>(
    'finishing marks onboarding done',
    setUp: () =>
        when(() => complete(any())).thenAnswer((_) async => const Ok(null)),
    build: () => PaywallStageCubit(complete),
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
    build: () => PaywallStageCubit(complete),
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
}
