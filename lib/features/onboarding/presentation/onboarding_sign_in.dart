import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import 'onboarding_cubit.dart';
import 'provider_sign_in_cubit.dart';

/// Opens the email sign-in over the flow: creating an account links the
/// guest, or [existing] signs in to the account the user already has
/// ([leaveEmailSignIn] then moves on). Already in an account (a retry after
/// the paywall could not be reached, or an install whose guest was linked
/// before), the flow moves on at once ([OnboardingCubit.signedIn]); not
/// verified yet, the page opens on Check your email.
Future<void> signInFromOnboarding(
  BuildContext context, {
  required bool existing,
}) async {
  final unverified =
      context.read<AuthCubit>().user?.needsEmailVerification ?? false;
  if (_inAccount(context) && !unverified) {
    await context.read<OnboardingCubit>().signedIn();
    return;
  }
  await context.push<void>(
    existing ? Routes.onboardingSignIn : Routes.onboardingLink,
  );
}

/// An account arrived, by the email page or a provider's button: the flow
/// goes on from here alone, whatever of it is still open, as the user can
/// have gone back while the sign-in ran. The email page, if it is open,
/// stays over the flow until the flow knows where it leads, so nothing of it
/// shows in between. The steps ended, the router leads on and leaves the
/// page behind; else it closes on the step that follows.
Future<void> leaveEmailSignIn(BuildContext context) async {
  final router = GoRouter.of(context);
  final page = pushedPage(router, Routes.onboardingLink);
  final ended = await context.read<OnboardingCubit>().signedIn();
  if (page != null && !ended) closePushedPage(router, page);
}

/// Links the guest to [provider] through the [ProviderSignInCubit] above;
/// already in an account, as the email buttons do ([signInFromOnboarding]).
Future<void> linkFromOnboarding(
  BuildContext context,
  SocialProvider provider,
) async {
  if (_inAccount(context)) {
    return signInFromOnboarding(context, existing: true);
  }
  await context.read<ProviderSignInCubit>().signInWith(provider);
}

bool _inAccount(BuildContext context) =>
    context.read<AuthCubit>().user?.isAnonymous == false;
