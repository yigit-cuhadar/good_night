import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../profile/domain/profile.dart';
import '../../domain/onboarding_moments.dart';
import '../onboarding_cubit.dart';
import 'question_step.dart';

/// What affects your sleep: any of the thirteen chips, none needed. Only
/// kept for now; feature 12 puts the picked tags and factors first.
class FactorsStep extends StatefulWidget {
  const FactorsStep({super.key});

  @override
  State<FactorsStep> createState() => _FactorsStepState();
}

class _FactorsStepState extends State<FactorsStep> {
  late var _picked = context.read<OnboardingCubit>().state.answers.factors;

  void _toggle(SleepFactor factor) {
    context.read<OnboardingMoments>().play(OnboardingMoment.selectionTick);
    setState(
      () => _picked = _picked.contains(factor)
          ? (Set.of(_picked)..remove(factor))
          : (Set.of(_picked)..add(factor)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    final l10n = context.l10n;
    return QuestionStep(
      title: l10n.onboardingFactorsTitle,
      subtitle: l10n.onboardingFactorsSubtitle,
      onContinue: () =>
          cubit.next(answers: cubit.state.answers.copyWith(factors: _picked)),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final factor in SleepFactor.values)
                GnChip.tag(
                  _factorLabel(l10n, factor),
                  selected: _picked.contains(factor),
                  onTap: () => _toggle(factor),
                  large: true,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

String _factorLabel(AppLocalizations l10n, SleepFactor factor) =>
    switch (factor) {
      SleepFactor.stress => l10n.onboardingFactorStress,
      SleepFactor.snoring => l10n.onboardingFactorSnoring,
      SleepFactor.lateScreens => l10n.onboardingFactorLateScreens,
      SleepFactor.irregularSchedule => l10n.onboardingFactorIrregularSchedule,
      SleepFactor.racingThoughts => l10n.onboardingFactorRacingThoughts,
      SleepFactor.temperature => l10n.onboardingFactorTemperature,
      SleepFactor.partner => l10n.onboardingFactorPartner,
      SleepFactor.children => l10n.onboardingFactorChildren,
      SleepFactor.pet => l10n.onboardingFactorPet,
      SleepFactor.noise => l10n.onboardingFactorNoise,
      SleepFactor.bathroomBreaks => l10n.onboardingFactorBathroomBreaks,
      SleepFactor.caffeine => l10n.onboardingFactorCaffeine,
      SleepFactor.alcohol => l10n.onboardingFactorAlcohol,
    };
