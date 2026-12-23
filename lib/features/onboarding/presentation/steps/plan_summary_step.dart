import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../profile/domain/profile.dart';
import '../../domain/onboarding_moments.dart';
import '../../domain/sleep_plan.dart';
import '../onboarding_cubit.dart';
import '../sleep_plan_cubit.dart';
import 'reasons_step.dart';
import 'step_layout.dart';

/// Your plan (Studio › Onboarding · Plan summary, O7): the reasons picked,
/// bed and "Wake up by" with the smart window (none when Off), the goal,
/// what measures the nights (PS1 A) and, while the reminder is on, its time. Opens on its
/// wave (H7 C); Continue goes on to sign-in, or in an account leads on, busy
/// meanwhile.
class PlanSummaryStep extends StatefulWidget {
  const PlanSummaryStep({super.key});

  @override
  State<PlanSummaryStep> createState() => _PlanSummaryStepState();
}

class _PlanSummaryStepState extends State<PlanSummaryStep> {
  @override
  void initState() {
    super.initState();
    context.read<OnboardingMoments>().play(OnboardingMoment.summaryOpens);
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<SleepPlanCubit>()..load(),
    child: BlocBuilder<SleepPlanCubit, SleepPlan?>(
      builder: (context, plan) {
        final gn = context.gn;
        final l10n = context.l10n;
        final reasons = context.select(
          (OnboardingCubit c) => c.state.answers.reasons,
        );
        final leadingOn = context.select(
          (OnboardingCubit c) => c.state.leadingOn,
        );
        return StepLayout(
          content: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: GnSpace.xs),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 2,
                    children: [
                      Text(
                        l10n.onboardingSummaryChapter,
                        style: GnType.label.copyWith(
                          color: gn.inkMuted,
                          letterSpacing: 1,
                        ),
                      ),
                      Text(
                        l10n.onboardingSummaryTitle,
                        style: GnType.heading.copyWith(color: gn.ink),
                      ),
                    ],
                  ),
                ),
                if (reasons.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: GnSpace.xs),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final reason in SleepReason.values)
                          if (reasons.contains(reason))
                            GnChip.status(reasonLabel(l10n, reason)),
                      ],
                    ),
                  ),
                if (plan != null) ...[
                  _EveryNight(plan: plan),
                  GnListCard(
                    children: [
                      ..._measuredRows(l10n, plan),
                      if (plan.reminderOn)
                        GnListRow(
                          icon: GnIcons.bell,
                          title: l10n.onboardingSummaryReminder(
                            _clock(context, plan.reminderAt),
                          ),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ],
          actions: BottomActions(
            children: [
              GnButton(
                label: l10n.onboardingContinue,
                fullWidth: true,
                busy: leadingOn,
                onPressed: () => context.read<OnboardingCubit>().next(),
              ),
            ],
          ),
        );
      },
    ),
  );
}

/// What measures the nights, each case with its own rows (PS1 A): the
/// watch is named Apple Watch on iOS only.
List<Widget> _measuredRows(AppLocalizations l10n, SleepPlan plan) {
  final watch = GnListRow(
    icon: GnIcons.watch,
    title:
        plan.watch == PlanWatch.appleWatch &&
            defaultTargetPlatform == TargetPlatform.iOS
        ? l10n.onboardingStagesApple
        : l10n.onboardingStagesWatch,
  );
  final sounds = GnListRow(
    icon: GnIcons.mic,
    title: l10n.onboardingSoundsPhone,
  );
  return switch (plan.measured) {
    Measured.phone => [
      GnListRow(icon: GnIcons.movement, title: l10n.onboardingMovementPhone),
      sounds,
    ],
    Measured.watchAndPhone => [watch, sounds],
    Measured.watch => [watch],
    Measured.journal => [
      GnListRow(
        icon: GnIcons.journal,
        title: l10n.onboardingJournalNights,
        subtitle: l10n.onboardingJournalMicOff,
      ),
    ],
  };
}

/// Bed, "Wake up by" with the smart window, and the goal.
class _EveryNight extends StatelessWidget {
  const _EveryNight({required this.plan});

  final SleepPlan plan;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final l10n = context.l10n;
    TimeOfDay time(int minute) =>
        TimeOfDay(hour: minute ~/ 60, minute: minute % 60);
    return GnCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.onboardingEveryNight,
                  style: GnType.title.copyWith(color: gn.ink),
                ),
              ),
              Text(
                l10n.onboardingGoalPerNight(
                  gnFormatDuration(Duration(minutes: plan.targets.goalMinutes)),
                ),
                style: GnType.bodySm.copyWith(color: gn.inkMuted),
              ),
            ],
          ),
          GnNightTimes(
            bed: time(plan.bedTime),
            wake: time(plan.targets.wakeTime),
            wakeName: l10n.onboardingWakeUpBy,
            wakeNote: plan.smart
                ? l10n.onboardingSmartFrom(_clock(context, plan.smartFrom))
                : null,
          ),
        ],
      ),
    );
  }
}

String _clock(BuildContext context, int minute) => gnFormatTime(
  TimeOfDay(hour: minute ~/ 60, minute: minute % 60),
  use24h: gnUse24h(context),
);
