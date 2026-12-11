import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/onboarding.dart';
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

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    final picked = _picked;
    final l10n = context.l10n;
    return QuestionStep(
      title: l10n.onboardingSexTitle,
      subtitle: l10n.onboardingSexSubtitle,
      onContinue: picked == null
          ? null
          : () =>
                cubit.next(answers: cubit.state.answers.copyWith(sex: picked)),
      children: [
        GnChoiceList<SexAnswer>.single(
          options: [
            GnChoiceOption(
              value: SexAnswer.female,
              label: l10n.onboardingSexFemale,
            ),
            GnChoiceOption(
              value: SexAnswer.male,
              label: l10n.onboardingSexMale,
            ),
            GnChoiceOption(
              value: SexAnswer.notSaid,
              label: l10n.onboardingSexNotSaid,
            ),
          ],
          value: picked,
          onChanged: (sex) => setState(() => _picked = sex),
          large: true,
        ),
      ],
    );
  }
}
