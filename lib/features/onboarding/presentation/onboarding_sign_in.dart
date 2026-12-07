import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import 'onboarding_cubit.dart';

/// Opens sign-in over the flow: linking the guest, or signing in to the
/// account the user [existing]ly has. Signed in, onboarding is done
/// (Studio › D8 A).
Future<void> signInFromOnboarding(
  BuildContext context, {
  required bool existing,
}) async {
  final cubit = context.read<OnboardingCubit>();
  final signedIn = await context.push<bool>(
    existing ? Routes.onboardingSignIn : Routes.onboardingLink,
  );
  if (signedIn == true) await cubit.signedIn();
}
