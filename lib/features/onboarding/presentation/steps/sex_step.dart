import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/widgets.dart';
import '../../domain/onboarding.dart';
import '../../domain/onboarding_moments.dart';
import '../onboarding_cubit.dart';
import 'question_step.dart';

/// The user's sex, one of three; "Prefer not to say" leaves it out of the
/// profile. Continue waits for a pick.
class SexStep extends StatefulWidget {
  const SexStep({super.key});

  @override
  State<SexStep> createState() => _SexStepState();
}

class _SexStepState extends State<SexStep> {
  late var _picked = context.read<OnboardingCubit>().state.answers.sex;

  static const _options = [
    GnChoiceOption(value: SexAnswer.female, label: 'Female'),
    GnChoiceOption(value: SexAnswer.male, label: 'Male'),
    GnChoiceOption(value: SexAnswer.notSaid, label: 'Prefer not to say'),
  ];

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    final picked = _picked;
    return QuestionStep(
      title: "What's your sex?",
      subtitle:
          'Sleep shifts in different ways across a life. This only tunes '
          'your insights.',
      onContinue: picked == null
          ? null
          : () =>
                cubit.next(answers: cubit.state.answers.copyWith(sex: picked)),
      children: [
        GnChoiceList<SexAnswer>.single(
          options: _options,
          value: picked,
          onChanged: (sex) {
            context.read<OnboardingMoments>().play(
              OnboardingMoment.selectionTick,
            );
            setState(() => _picked = sex);
          },
        ),
      ],
    );
  }
}
