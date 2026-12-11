import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/sleep_targets.dart';
import 'sleep_settings_cubit.dart';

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
        error: true,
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
                      : () => _pickWake(context, targets, cubit.setWake),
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
          onAction: () => Navigator.pop(sheetContext, picked),
          child: GnDurationWheel(
            value: picked,
            min: const Duration(minutes: UserTargets.shortestGoal),
            max: const Duration(minutes: UserTargets.longestGoal),
            onChanged: (goal) => setState(() => picked = goal),
          ),
        ),
      ),
    );
    if (goal != null) onPicked(goal);
  }

  /// The time wheel loops through the day; a time outside the wakes
  /// offered pulls it back to the nearest end.
  static Future<void> _pickWake(
    BuildContext context,
    UserTargets targets,
    ValueChanged<int> onPicked,
  ) async {
    TimeOfDay offered(int minutes) {
      final wake = minutes.clamp(
        UserTargets.earliestWake,
        UserTargets.latestWake,
      );
      return TimeOfDay(hour: wake ~/ 60, minute: wake % 60);
    }

    var picked = offered(targets.wakeTime);
    final wake = await presentGnSheet<int>(
      context,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setState) => GnBottomSheet(
          title: sheetContext.l10n.nightWakeUpBy,
          onClose: () => Navigator.pop(sheetContext),
          actionLabel: sheetContext.l10n.nightSave,
          onAction: () =>
              Navigator.pop(sheetContext, picked.hour * 60 + picked.minute),
          child: GnTimeWheel(
            value: picked,
            onChanged: (time) =>
                setState(() => picked = offered(time.hour * 60 + time.minute)),
          ),
        ),
      ),
    );
    if (wake != null) onPicked(wake);
  }
}
