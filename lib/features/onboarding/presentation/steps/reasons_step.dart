import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../profile/domain/profile.dart';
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

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    final l10n = context.l10n;
    GnChoiceOption<SleepReason> option(SleepReason reason, GnIconData icon) =>
        GnChoiceOption(
          value: reason,
          label: reasonLabel(l10n, reason),
          icon: icon,
        );
    return QuestionStep(
      title: l10n.onboardingReasonsTitle,
      subtitle: l10n.onboardingReasonsSubtitle,
      onContinue: () =>
          cubit.next(answers: cubit.state.answers.copyWith(reasons: _picked)),
      children: [
        GnChoiceList<SleepReason>.multi(
          options: [
            option(SleepReason.fallingAsleep, GnIcons.moon),
            option(SleepReason.sleepingThrough, GnIcons.bed),
            option(SleepReason.wakingRested, GnIcons.sun),
            option(SleepReason.understandingSleep, GnIcons.insights),
            option(SleepReason.snoring, GnIcons.snoring),
          ],
          values: _picked,
          onChanged: (picked) => setState(() => _picked = picked),
          large: true,
        ),
      ],
    );
  }
}

/// How a reason reads, here and on the plan summary.
String reasonLabel(AppLocalizations l10n, SleepReason reason) =>
    switch (reason) {
      SleepReason.fallingAsleep => l10n.onboardingReasonFallingAsleep,
      SleepReason.sleepingThrough => l10n.onboardingReasonSleepingThrough,
      SleepReason.wakingRested => l10n.onboardingReasonWakingRested,
      SleepReason.understandingSleep => l10n.onboardingReasonUnderstandingSleep,
      SleepReason.snoring => l10n.onboardingReasonSnoring,
    };
