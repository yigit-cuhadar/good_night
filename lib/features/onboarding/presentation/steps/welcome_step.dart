import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/mascot/puff.dart';
import '../../../../core/widgets/widgets.dart';
import '../onboarding_cubit.dart';
import '../onboarding_sign_in.dart';

/// The first step, on the dusk panorama without the bar: Get started, or
/// sign in to an account the user already has.
class WelcomeStep extends StatelessWidget {
  const WelcomeStep({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: GnSpace.gutter),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Spacer(),
        Text(
          'GoodNight',
          textAlign: TextAlign.center,
          style: GnType.hero.copyWith(color: context.gn.ink),
        ),
        const SizedBox(height: GnSpace.lg),
        Text(
          'Sleep, gently measured',
          textAlign: TextAlign.center,
          style: GnType.title.copyWith(color: context.gn.ink),
        ),
        const SizedBox(height: GnSpace.xs),
        Text(
          'Puff will learn your nights with you. A few questions, and you '
          'start tonight.',
          textAlign: TextAlign.center,
          style: GnType.body.copyWith(color: context.gn.inkMuted),
        ),
        const SizedBox(height: GnSpace.lg),
        const Center(child: Puff(state: PuffState.idle, size: 130)),
        const Spacer(flex: 2),
        GnButton(
          label: 'Get started',
          fullWidth: true,
          onPressed: () => context.read<OnboardingCubit>().next(),
        ),
        GnButton(
          label: 'I already have an account',
          kind: GnButtonKind.text,
          fullWidth: true,
          onPressed: () => signInFromOnboarding(context, existing: true),
        ),
        const SizedBox(height: GnSpace.sm),
      ],
    ),
  );
}
