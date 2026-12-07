import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/onboarding/presentation/paywall_placeholder_cubit.dart';
import 'package:mocktail/mocktail.dart';

class _MockComplete extends Mock implements CompleteOnboarding {}

void main() {
  late _MockComplete complete;
  const failure = UnknownFailure('disk');

  setUpAll(() => registerFallbackValue(const NoParams()));

  setUp(() => complete = _MockComplete());

  blocTest<PaywallPlaceholderCubit, PaywallPlaceholderState>(
    'Continue marks onboarding done',
    setUp: () =>
        when(() => complete(any())).thenAnswer((_) async => const Ok(null)),
    build: () => PaywallPlaceholderCubit(complete),
    act: (cubit) => cubit.finish(),
    expect: () => [
      const PaywallPlaceholderState(busy: true),
      const PaywallPlaceholderState(),
    ],
  );

  blocTest<PaywallPlaceholderCubit, PaywallPlaceholderState>(
    'a failure is shown and Continue tries again',
    setUp: () =>
        when(() => complete(any())).thenAnswer((_) async => const Err(failure)),
    build: () => PaywallPlaceholderCubit(complete),
    act: (cubit) async {
      await cubit.finish();
      when(() => complete(any())).thenAnswer((_) async => const Ok(null));
      await cubit.finish();
    },
    expect: () => [
      const PaywallPlaceholderState(busy: true),
      const PaywallPlaceholderState(failure: failure),
      const PaywallPlaceholderState(busy: true),
      const PaywallPlaceholderState(),
    ],
  );
}
