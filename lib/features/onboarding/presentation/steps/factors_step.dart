import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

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

  static const _labels = {
    SleepFactor.stress: 'Stress',
    SleepFactor.snoring: 'Snoring',
    SleepFactor.lateScreens: 'Late screens',
    SleepFactor.irregularSchedule: 'Irregular schedule',
    SleepFactor.racingThoughts: 'Racing thoughts',
    SleepFactor.temperature: 'Temperature',
    SleepFactor.partner: 'Partner',
    SleepFactor.children: 'Children',
    SleepFactor.pet: 'Pet',
    SleepFactor.noise: 'Noise',
    SleepFactor.bathroomBreaks: 'Bathroom breaks',
    SleepFactor.caffeine: 'Caffeine',
    SleepFactor.alcohol: 'Alcohol',
  };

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
    return QuestionStep(
      title: 'What affects your sleep?',
      subtitle:
          'Pick any that apply. Your tips and what Puff listens for start '
          'here.',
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
                  _labels[factor]!,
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
