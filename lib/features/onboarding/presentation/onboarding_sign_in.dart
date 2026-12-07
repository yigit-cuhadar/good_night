import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import 'onboarding_cubit.dart';

/// Opens sign-in over the flow: linking the guest, or signing in to the
/// account the user [existing]ly has. Signed in, or already in an account
/// (a retry after the paywall could not be reached, or an install whose
/// guest was linked before), the steps end and the paywall follows
/// (Studio › D8 A).
Future<void> signInFromOnboarding(
  BuildContext context, {
  required bool existing,
}) async {
  final cubit = context.read<OnboardingCubit>();
  final user = context.read<AuthCubit>().user;
  if (user != null && !user.isAnonymous) return cubit.signedIn();
  final signedIn = await context.push<bool>(
    existing ? Routes.onboardingSignIn : Routes.onboardingLink,
  );
  if (signedIn == true) await cubit.signedIn();
}
