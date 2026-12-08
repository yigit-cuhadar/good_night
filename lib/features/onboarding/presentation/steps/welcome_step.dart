import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/scene/opening_film.dart';
import '../../../../core/widgets/widgets.dart';
import '../onboarding_cubit.dart';
import '../onboarding_sign_in.dart';

/// The first step, the opening (O19 B) over the whole screen: a sound
/// wave calms into the garden's hill, Puff and GoodNight appear, then Get
/// started, or sign in to an account the user already has.
class WelcomeStep extends StatelessWidget {
  const WelcomeStep({super.key});

  @override
  Widget build(BuildContext context) => OpeningFilm(
    subtitle: Column(
      spacing: 6,
      children: [
        Text(
          'Sleep, gently measured',
          textAlign: TextAlign.center,
          style: GnType.title.copyWith(
            fontSize: 22,
            height: 28 / 22,
            color: context.gn.ink,
          ),
        ),
        Text(
          'Puff will learn your nights with you. A few questions, and you '
          'start tonight.',
          textAlign: TextAlign.center,
          style: GnType.body.copyWith(color: context.gn.inkMuted),
        ),
      ],
    ),
    actions: Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: [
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
      ],
    ),
    // The opening has no haptics (H9 B) and its buttons wait for its end.
    onDone: () {},
  );
}
