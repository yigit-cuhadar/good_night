import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/onboarding/presentation/provider_sign_in_cubit.dart';
import 'package:mocktail/mocktail.dart';

class _MockSignIn extends Mock implements SignInWithProvider {}

void main() {
  late _MockSignIn signIn;
  const user = AuthUser(id: 'u1');
  const exists = AuthFailure('exists', code: accountExistsCode);
  const offline = NetworkFailure('offline');
  const busy = ProviderSignInState(status: ProviderSignInStatus.busy);
  const signedIn = ProviderSignInState(status: ProviderSignInStatus.signedIn);
  const confirm = ProviderSignInState(
    status: ProviderSignInStatus.confirmReplace,
  );

  setUpAll(
    () => registerFallbackValue((
      provider: SocialProvider.apple,
      replaceGuest: false,
    )),
  );

  setUp(() {
    signIn = _MockSignIn();
    when(() => signIn(any())).thenAnswer((_) async => const Ok(user));
  });

  void answer(bool replaceGuest, Result<AuthUser> result) => when(
    () => signIn((provider: SocialProvider.apple, replaceGuest: replaceGuest)),
  ).thenAnswer((_) async => result);

  blocTest<ProviderSignInCubit, ProviderSignInState>(
    'links the guest, keeping its uid',
    build: () => ProviderSignInCubit(signIn),
    act: (cubit) => cubit.signInWith(SocialProvider.apple),
    expect: () => [busy, signedIn],
    verify: (_) => verify(
      () => signIn((provider: SocialProvider.apple, replaceGuest: false)),
    ).called(1),
  );

  blocTest<ProviderSignInCubit, ProviderSignInState>(
    'Google links the guest the same way',
    build: () => ProviderSignInCubit(signIn),
    act: (cubit) => cubit.signInWith(SocialProvider.google),
    expect: () => [busy, signedIn],
    verify: (cubit) {
      expect(cubit.provider, SocialProvider.google);
      verify(
        () => signIn((provider: SocialProvider.google, replaceGuest: false)),
      ).called(1);
    },
  );

  blocTest<ProviderSignInCubit, ProviderSignInState>(
    'an existing account is signed in to only once confirmed',
    setUp: () => answer(false, const Err(exists)),
    build: () => ProviderSignInCubit(signIn),
    act: (cubit) async {
      await cubit.signInWith(SocialProvider.apple);
      await cubit.confirmReplace();
    },
    expect: () => [busy, confirm, busy, signedIn],
    verify: (_) => verify(
      () => signIn((provider: SocialProvider.apple, replaceGuest: true)),
    ).called(1),
  );

  blocTest<ProviderSignInCubit, ProviderSignInState>(
    'not confirmed, nothing changes',
    setUp: () => answer(false, const Err(exists)),
    build: () => ProviderSignInCubit(signIn),
    act: (cubit) async {
      await cubit.signInWith(SocialProvider.apple);
      cubit.cancelReplace();
    },
    expect: () => [busy, confirm, const ProviderSignInState()],
    verify: (_) => verifyNever(
      () => signIn((provider: SocialProvider.apple, replaceGuest: true)),
    ),
  );

  blocTest<ProviderSignInCubit, ProviderSignInState>(
    'closing the sheet is no failure',
    setUp: () =>
        answer(false, const Err(AuthFailure('closed', code: cancelledCode))),
    build: () => ProviderSignInCubit(signIn),
    act: (cubit) => cubit.signInWith(SocialProvider.apple),
    expect: () => [busy, const ProviderSignInState()],
  );

  blocTest<ProviderSignInCubit, ProviderSignInState>(
    'a failure is shown and retried the same way',
    setUp: () => answer(true, const Err(offline)),
    build: () => ProviderSignInCubit(signIn),
    act: (cubit) async {
      answer(false, const Err(exists));
      await cubit.signInWith(SocialProvider.apple);
      await cubit.confirmReplace();
      answer(true, const Ok(user));
      await cubit.retry();
    },
    expect: () => [
      busy,
      confirm,
      busy,
      const ProviderSignInState(
        status: ProviderSignInStatus.failure,
        failure: offline,
      ),
      busy,
      signedIn,
    ],
    verify: (_) => verify(
      () => signIn((provider: SocialProvider.apple, replaceGuest: true)),
    ).called(2),
  );
}
