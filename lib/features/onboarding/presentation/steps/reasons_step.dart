import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../profile/domain/profile.dart';
import '../../domain/onboarding_moments.dart';
import '../onboarding_cubit.dart';
import 'question_step.dart';

/// What brings you here: as many reasons as fit, none needed.
class ReasonsStep extends StatefulWidget {
  const ReasonsStep({super.key});

  @override
  State<ReasonsStep> createState() => _ReasonsStepState();
}

class _ReasonsStepState extends State<ReasonsStep> {
  late var _picked = context.read<OnboardingCubit>().state.answers.reasons;

  static const _options = [
    GnChoiceOption(
      value: SleepReason.fallingAsleep,
      label: 'Falling asleep',
      icon: GnIcons.moon,
    ),
    GnChoiceOption(
      value: SleepReason.sleepingThrough,
      label: 'Sleeping through the night',
      icon: GnIcons.bed,
    ),
    GnChoiceOption(
      value: SleepReason.wakingRested,
      label: 'Waking up rested',
      icon: GnIcons.sun,
    ),
    GnChoiceOption(
      value: SleepReason.understandingSleep,
      label: 'Understanding my sleep',
      icon: GnIcons.insights,
    ),
    GnChoiceOption(
      value: SleepReason.snoring,
      label: 'Snoring',
      icon: GnIcons.snoring,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    return QuestionStep(
      title: 'What brings you here?',
      subtitle: 'Pick all that fit. Your plan is shaped around them.',
      onContinue: () =>
          cubit.next(answers: cubit.state.answers.copyWith(reasons: _picked)),
      children: [
        GnChoiceList<SleepReason>.multi(
          options: _options,
          values: _picked,
          onChanged: (picked) {
            context.read<OnboardingMoments>().play(
              OnboardingMoment.selectionTick,
            );
            setState(() => _picked = picked);
          },
        ),
      ],
    );
  }
}
