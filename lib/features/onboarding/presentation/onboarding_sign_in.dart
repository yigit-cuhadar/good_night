import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import 'onboarding_cubit.dart';
import 'provider_sign_in_cubit.dart';

/// Opens the email sign-in over the flow: creating an account links the
/// guest, or [existing] signs in to the account the user already has.
/// Signed in, or already in an account (a retry after the paywall could
/// not be reached, or an install whose guest was linked before), the
/// flow moves on ([OnboardingCubit.signedIn]).
Future<void> signInFromOnboarding(
  BuildContext context, {
  required bool existing,
}) async {
  final cubit = context.read<OnboardingCubit>();
  if (_inAccount(context)) return cubit.signedIn();
  final signedIn = await context.push<bool>(
    existing ? Routes.onboardingSignIn : Routes.onboardingLink,
  );
  if (signedIn == true) await cubit.signedIn();
}

/// Links the guest to [provider] through the [ProviderSignInCubit] above;
/// already in an account, the flow moves on at once.
Future<void> linkFromOnboarding(
  BuildContext context,
  SocialProvider provider,
) async {
  if (_inAccount(context)) return context.read<OnboardingCubit>().signedIn();
  await context.read<ProviderSignInCubit>().signInWith(provider);
}

bool _inAccount(BuildContext context) =>
    context.read<AuthCubit>().user?.isAnonymous == false;
