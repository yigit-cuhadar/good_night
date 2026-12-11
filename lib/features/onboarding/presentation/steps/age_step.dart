import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/onboarding.dart';
import '../onboarding_cubit.dart';
import 'question_step.dart';

/// The user's age on a wheel, kept as the birth year; "Prefer not to say"
/// moves on without it. The wheel ticks by itself.
class AgeStep extends StatefulWidget {
  const AgeStep({super.key});

  @override
  State<AgeStep> createState() => _AgeStepState();
}

class _AgeStepState extends State<AgeStep> {
  late var _age = context.read<OnboardingCubit>().shownAge;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    final l10n = context.l10n;
    return QuestionStep(
      title: l10n.onboardingAgeTitle,
      subtitle: l10n.onboardingAgeSubtitle,
      onContinue: () => cubit.answerAge(_age),
      children: [
        GnNumberWheel(
          value: _age,
          min: youngestAge,
          max: oldestAge,
          unit: l10n.onboardingAgeUnit(_age),
          onChanged: (age) => setState(() => _age = age),
        ),
        Center(
          child: GnButton(
            label: l10n.onboardingAgeNotSaid,
            kind: GnButtonKind.text,
            small: true,
            onPressed: () => cubit.answerAge(null),
          ),
        ),
      ],
    );
  }
}
