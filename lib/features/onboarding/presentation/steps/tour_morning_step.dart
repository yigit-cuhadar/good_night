import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/scene/tour_vignette.dart';
import '../../../../core/widgets/widgets.dart';
import '../onboarding_cubit.dart';
import 'step_layout.dart';

/// The tour's last beat, the morning report (O15 A): a night's replay
/// looping in a small phone, smaller where the screen is short, its line
/// and Continue.
class TourMorningStep extends StatelessWidget {
  const TourMorningStep({super.key});

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return StepLayout.fitted(
      content: [
        const Flexible(
          child: FittedBox(fit: BoxFit.scaleDown, child: TourVignette()),
        ),
        const SizedBox(height: GnSpace.md),
        Text(
          context.l10n.onboardingTourMorningTitle,
          textAlign: TextAlign.center,
          style: GnType.heading.copyWith(color: gn.ink),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: GnSpace.sm),
          child: Text(
            context.l10n.onboardingTourMorningBody,
            textAlign: TextAlign.center,
            style: GnType.body.copyWith(color: gn.inkMuted),
          ),
        ),
      ],
      actions: BottomActions(
        children: [
          GnButton(
            label: context.l10n.onboardingContinue,
            fullWidth: true,
            onPressed: () => context.read<OnboardingCubit>().next(),
          ),
        ],
      ),
    );
  }
}
