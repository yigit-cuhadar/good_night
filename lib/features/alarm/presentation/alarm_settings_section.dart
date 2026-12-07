import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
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
            ? 'Could not read the alarm settings. Showing the defaults.'
            : 'Could not save the alarm settings.',
        error: true,
      ),
      builder: (context, state) {
        final cubit = context.read<AlarmSettingsCubit>();
        final settings = state.settings;
        return OnResume(
          onResume: cubit.checkAccess,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const GnSectionLabel('Alarm'),
              const SizedBox(height: GnSpace.sm),
              if (state.refused) ...[
                GnBanner.settings(
                  icon: GnIcons.bell,
                  lead: 'Notifications are off:',
                  message: 'Snooze and Stop only in the app.',
                  actionLabel: 'Turn on',
                  onAction: cubit.turnOnNotifications,
                ),
                const SizedBox(height: GnSpace.sm),
              ],
              GnListCard(
                children: [
                  GnListRow(
                    icon: GnIcons.alarm,
                    title: 'Smart window',
                    subtitle: settings?.window == AlarmSettings.off
                        ? 'Rings at your wake time'
                        : 'Where Night setup starts',
                    value: settings == null
                        ? null
                        : windowLabel(settings.window),
                    onTap: settings == null
                        ? null
                        : () => _pick(
                            context,
                            title: 'Smart window',
                            message: 'Night setup starts here each night.',
                            options: const [
                              AlarmSettings.off,
                              ...AlarmSettings.windows,
                            ],
                            picked: settings.window,
                            label: windowLabel,
                            onPicked: cubit.setWindow,
                          ),
                  ),
                  GnListRow(
                    icon: GnIcons.moon,
                    title: 'Snooze',
                    value: settings == null
                        ? null
                        : minutesLabel(settings.snooze),
                    onTap: settings == null
                        ? null
                        : () => _pick(
                            context,
                            title: 'Snooze',
                            message: 'How long until it rings again.',
                            options: AlarmSettings.snoozes,
                            picked: settings.snooze,
                            label: minutesLabel,
                            onPicked: cubit.setSnooze,
                          ),
                  ),
                  GnListRow(
                    icon: GnIcons.repeat,
                    title: 'Snooze limit',
                    value: settings == null
                        ? null
                        : snoozeLimitLabel(settings.snoozeLimit),
                    onTap: settings == null
                        ? null
                        : () => _pick(
                            context,
                            title: 'Snooze limit',
                            message:
                                'After the last snooze, the alarm offers only '
                                'Stop.',
                            options: AlarmSettings.snoozeLimits,
                            picked: settings.snoozeLimit,
                            label: snoozeLimitLabel,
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

  static String minutesLabel(Duration length) => '${length.inMinutes} min';

  static String windowLabel(Duration window) =>
      window == AlarmSettings.off ? 'Off' : minutesLabel(window);

  static String snoozeLimitLabel(int? limit) => switch (limit) {
    null => 'No limit',
    1 => '1 snooze',
    _ => '$limit snoozes',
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
