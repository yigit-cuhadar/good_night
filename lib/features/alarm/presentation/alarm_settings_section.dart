import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/on_resume.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/alarm_settings.dart';
import 'alarm_settings_cubit.dart';

/// Settings › Alarm: the smart window Night setup starts from, the snooze
/// and the snooze limit, each a row opening a sheet of choices that picks
/// on a tap. Refused notifications show a banner above them, read again
/// when the app comes back.
class AlarmSettingsSection extends StatelessWidget {
  const AlarmSettingsSection({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<AlarmSettingsCubit>()..load(),
    child: BlocConsumer<AlarmSettingsCubit, AlarmSettingsState>(
      listenWhen: (before, now) =>
          now.failure != null && now.failure != before.failure,
      listener: (context, state) => showGnSnackbar(
        context,
        state.unreadable
            ? context.l10n.alarmSettingsUnreadable
            : context.l10n.alarmSettingsNotSaved,
        kind: GnSnackbarKind.error,
      ),
      builder: (context, state) {
        final cubit = context.read<AlarmSettingsCubit>();
        final settings = state.settings;
        final l10n = context.l10n;
        String window(Duration window) => windowLabel(l10n, window);
        String limit(int? limit) => snoozeLimitLabel(l10n, limit);
        return OnResume(
          onResume: cubit.checkAccess,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              GnSectionLabel(l10n.alarmSection),
              const SizedBox(height: GnSpace.sm),
              if (state.refused) ...[
                GnBanner.settings(
                  icon: GnIcons.bell,
                  lead: l10n.alarmNotificationsOffLead,
                  message: l10n.alarmNotificationsOffMessage,
                  actionLabel: l10n.alarmTurnOn,
                  onAction: cubit.turnOnNotifications,
                ),
                const SizedBox(height: GnSpace.sm),
              ],
              GnListCard(
                children: [
                  GnListRow(
                    icon: GnIcons.alarm,
                    title: l10n.alarmSmartWindow,
                    subtitle: settings?.window == AlarmSettings.off
                        ? l10n.alarmSmartWindowOff
                        : l10n.alarmSmartWindowOn,
                    value: settings == null ? null : window(settings.window),
                    onTap: settings == null
                        ? null
                        : () => _pick(
                            context,
                            title: l10n.alarmSmartWindow,
                            message: l10n.alarmSmartWindowMessage,
                            options: const [
                              AlarmSettings.off,
                              ...AlarmSettings.windows,
                            ],
                            picked: settings.window,
                            label: window,
                            onPicked: cubit.setWindow,
                          ),
                  ),
                  GnListRow(
                    icon: GnIcons.moon,
                    title: l10n.alarmSnooze,
                    value: settings == null
                        ? null
                        : minutesLabel(settings.snooze),
                    onTap: settings == null
                        ? null
                        : () => _pick(
                            context,
                            title: l10n.alarmSnooze,
                            message: l10n.alarmSnoozeMessage,
                            options: AlarmSettings.snoozes,
                            picked: settings.snooze,
                            label: minutesLabel,
                            onPicked: cubit.setSnooze,
                          ),
                  ),
                  GnListRow(
                    icon: GnIcons.repeat,
                    title: l10n.alarmSnoozeLimit,
                    value: settings == null
                        ? null
                        : limit(settings.snoozeLimit),
                    onTap: settings == null
                        ? null
                        : () => _pick(
                            context,
                            title: l10n.alarmSnoozeLimit,
                            message: l10n.alarmSnoozeLimitMessage,
                            options: AlarmSettings.snoozeLimits,
                            picked: settings.snoozeLimit,
                            label: limit,
                            onPicked: cubit.setSnoozeLimit,
                          ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    ),
  );

  /// "5 min"; every length offered is under an hour.
  static String minutesLabel(Duration length) => gnFormatDuration(length);

  static String windowLabel(AppLocalizations l10n, Duration window) =>
      window == AlarmSettings.off ? l10n.alarmOff : minutesLabel(window);

  static String snoozeLimitLabel(AppLocalizations l10n, int? limit) =>
      switch (limit) {
        null => l10n.alarmNoLimit,
        final count => l10n.alarmSnoozes(count),
      };

  /// A sheet of [options]; a tap picks one and closes it.
  static Future<void> _pick<T>(
    BuildContext context, {
    required String title,
    required String message,
    required List<T> options,
    required T picked,
    required String Function(T) label,
    required ValueChanged<T> onPicked,
  }) async {
    final choice = await presentGnSheet<(T,)>(
      context,
      builder: (sheetContext) => GnBottomSheet(
        title: title,
        message: message,
        onClose: () => Navigator.pop(sheetContext),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 9,
          children: [
            for (final option in options)
              GnChoice(
                label: label(option),
                picked: option == picked,
                onTap: () => Navigator.pop(sheetContext, (option,)),
              ),
          ],
        ),
      ),
    );
    if (choice case (final value,)) onPicked(value);
  }
}
