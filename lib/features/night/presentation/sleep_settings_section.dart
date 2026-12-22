import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/sleep_targets.dart';
import 'sleep_settings_cubit.dart';
import 'wake_target_sheet.dart';

/// Settings › Sleep (D10 A): the sleep goal on a duration wheel and the
/// wake time on a time wheel, each a row opening a sheet saved with Save,
/// and the target bed time they give, read-only.
class SleepSettingsSection extends StatelessWidget {
  const SleepSettingsSection({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<SleepSettingsCubit>()..start(),
    child: BlocConsumer<SleepSettingsCubit, SleepSettingsState>(
      listenWhen: (before, now) =>
          now.failure != null && now.failure != before.failure,
      listener: (context, state) => showGnSnackbar(
        context,
        state.reading
            ? context.l10n.nightTargetsReadFailed
            : context.l10n.nightTargetsSaveFailed,
        kind: GnSnackbarKind.error,
      ),
      builder: (context, state) {
        final cubit = context.read<SleepSettingsCubit>();
        final l10n = context.l10n;
        final targets = state.targets;
        final bed = state.bedTime;
        final use24h = gnUse24h(context);
        String time(int minutes) => gnFormatTime(
          TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60),
          use24h: use24h,
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GnSectionLabel(l10n.nightSettingsSection),
            const SizedBox(height: GnSpace.sm),
            GnListCard(
              children: [
                GnListRow(
                  icon: GnIcons.bed,
                  title: l10n.nightSleepGoal,
                  value: targets == null
                      ? null
                      : gnFormatDuration(
                          Duration(minutes: targets.goalMinutes),
                        ),
                  onTap: targets == null
                      ? null
                      : () => _pickGoal(context, targets, cubit.setGoal),
                ),
                GnListRow(
                  icon: GnIcons.alarm,
                  title: l10n.nightWakeUpBy,
                  value: targets == null ? null : time(targets.wakeTime),
                  onTap: targets == null
                      ? null
                      : () async {
                          final wake = await pickWakeTarget(
                            context,
                            targets.wakeTime,
                          );
                          if (wake != null) await cubit.setWake(wake);
                        },
                ),
                GnListRow(
                  icon: GnIcons.bed,
                  title: l10n.nightBed,
                  subtitle: l10n.nightBedSubtitle,
                  value: bed == null ? null : time(bed),
                  muted: true,
                ),
              ],
            ),
          ],
        );
      },
    ),
  );

  static Future<void> _pickGoal(
    BuildContext context,
    UserTargets targets,
    ValueChanged<Duration> onPicked,
  ) async {
    var picked = Duration(minutes: targets.goalMinutes);
    final goal = await presentGnSheet<Duration>(
      context,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setState) => GnBottomSheet(
          title: sheetContext.l10n.nightSleepGoal,
          onClose: () => Navigator.pop(sheetContext),
          actionLabel: sheetContext.l10n.nightSave,
          onAction: UserTargets.offersGoal(picked.inMinutes)
              ? () => Navigator.pop(sheetContext, picked)
              : null,
          child: Column(
            spacing: 14,
            children: [
              GnDurationWheel(
                value: picked,
                min: const Duration(minutes: UserTargets.shortestGoal),
                max: const Duration(minutes: UserTargets.longestGoal),
                onChanged: (goal) => setState(() => picked = goal),
              ),
              GnLimitLine(
                sheetContext.l10n.nightGoalTooLong(
                  gnFormatDuration(
                    const Duration(minutes: UserTargets.longestGoal),
                  ),
                ),
                shown: !UserTargets.offersGoal(picked.inMinutes),
              ),
            ],
          ),
        ),
      ),
    );
    if (goal != null) onPicked(goal);
  }
}
