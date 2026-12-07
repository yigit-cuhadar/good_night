import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/widgets/widgets.dart';
import '../onboarding_cubit.dart';
import '../onboarding_sign_in.dart';

/// The last step: it cannot be skipped. Linking the guest or signing in to
/// an existing account both end the steps; the paywall follows.
class SignInStep extends StatelessWidget {
  const SignInStep({super.key});

  @override
  Widget build(BuildContext context) {
    final busy = context.select((OnboardingCubit c) => c.state.completing);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GnSpace.gutter),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: GnSpace.md),
          Text(
            'Keep your nights',
            style: GnType.heading.copyWith(color: context.gn.ink),
          ),
          const Spacer(),
          GnButton(
            label: 'Sign in',
            fullWidth: true,
            busy: busy,
            onPressed: () => signInFromOnboarding(context, existing: false),
          ),
          GnButton(
            label: 'I already have an account',
            kind: GnButtonKind.text,
            fullWidth: true,
            onPressed: busy
                ? null
                : () => signInFromOnboarding(context, existing: true),
          ),
          const SizedBox(height: GnSpace.sm),
        ],
      ),
    );
  }
}
