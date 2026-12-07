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

  static final _options = [
    GnChoiceOption(
      value: SleepReason.fallingAsleep,
      label: reasonLabel(SleepReason.fallingAsleep),
      icon: GnIcons.moon,
    ),
    GnChoiceOption(
      value: SleepReason.sleepingThrough,
      label: reasonLabel(SleepReason.sleepingThrough),
      icon: GnIcons.bed,
    ),
    GnChoiceOption(
      value: SleepReason.wakingRested,
      label: reasonLabel(SleepReason.wakingRested),
      icon: GnIcons.sun,
    ),
    GnChoiceOption(
      value: SleepReason.understandingSleep,
      label: reasonLabel(SleepReason.understandingSleep),
      icon: GnIcons.insights,
    ),
    GnChoiceOption(
      value: SleepReason.snoring,
      label: reasonLabel(SleepReason.snoring),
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

/// How a reason reads, here and on the plan summary.
String reasonLabel(SleepReason reason) => switch (reason) {
  SleepReason.fallingAsleep => 'Falling asleep',
  SleepReason.sleepingThrough => 'Sleeping through the night',
  SleepReason.wakingRested => 'Waking up rested',
  SleepReason.understandingSleep => 'Understanding my sleep',
  SleepReason.snoring => 'Snoring',
};
