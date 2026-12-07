import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/widgets/gn_tappable.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/reminder_settings.dart';
import 'reminder_settings_cubit.dart';

/// Settings › Notifications: one row, "Bedtime reminder" with the
/// reminder's clock time or Off, opening a sheet with the switch and the
/// lead times. With notifications refused, a line under the row with Turn
/// on, which opens the app's notification settings; turning the switch on
/// then opens the "Notifications are off" sheet. Reads the permission
/// again on resume, as Turn on leaves for the system settings.
class ReminderSettingsSection extends StatelessWidget {
  const ReminderSettingsSection({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<ReminderSettingsCubit>()..load(),
    child: const _Section(),
  );
}

class _Section extends StatefulWidget {
  const _Section();

  @override
  State<_Section> createState() => _SectionState();
}

class _SectionState extends State<_Section> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: context.read<ReminderSettingsCubit>().checkAccess,
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MultiBlocListener(
    listeners: [
      BlocListener<ReminderSettingsCubit, ReminderSettingsState>(
        listenWhen: (before, now) =>
            now.failure != null && now.failure != before.failure,
        listener: (context, state) => showGnSnackbar(
          context,
          state.unreadable
              ? 'Could not read the bedtime reminder. Showing the default.'
              : 'Could not save the bedtime reminder.',
          error: true,
        ),
      ),
      BlocListener<ReminderSettingsCubit, ReminderSettingsState>(
        listenWhen: (before, now) => now.refusedPrompt && !before.refusedPrompt,
        listener: (context, _) => _showRefused(context),
      ),
    ],
    child: BlocBuilder<ReminderSettingsCubit, ReminderSettingsState>(
      builder: (context, state) {
        final settings = state.settings;
        final at = settings == null ? null : state.at(settings.lead);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const GnSectionLabel('Notifications'),
            const SizedBox(height: GnSpace.sm),
            GnListCard(
              children: [
                GnListRow(
                  icon: GnIcons.bell,
                  title: 'Bedtime reminder',
                  value: at == null
                      ? null
                      : state.on
                      ? _clock(context, at)
                      : 'Off',
                  onTap: at == null ? null : () => _openSheet(context),
                ),
                if (state.refused)
                  _RefusedLine(
                    onTurnOn: context
                        .read<ReminderSettingsCubit>()
                        .openSettings,
                  ),
              ],
            ),
          ],
        );
      },
    ),
  );

  /// The switch and the lead times; a lead time picks on a tap and closes
  /// the sheet.
  static Future<void> _openSheet(BuildContext context) {
    final cubit = context.read<ReminderSettingsCubit>();
    return presentGnSheet<void>(
      context,
      builder: (sheetContext) => BlocProvider.value(
        value: cubit,
        child: BlocBuilder<ReminderSettingsCubit, ReminderSettingsState>(
          builder: (context, state) {
            final settings = state.settings!;
            final bed = state.bedTime!;
            final on = state.on;
            return GnBottomSheet(
              title: 'Bedtime reminder',
              message:
                  'Before bed at ${_clock(context, bed)}, from your wake '
                  'time and sleep goal.',
              onClose: () => Navigator.pop(sheetContext),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  GnListCard(
                    children: [
                      GnListRow(
                        icon: GnIcons.bell,
                        title: 'Bedtime reminder',
                        subtitle:
                            'At ${_clock(context, state.at(settings.lead)!)}',
                        onTap: () => cubit.setOn(!on),
                        trailing: GnSwitch(
                          value: on,
                          onChanged: cubit.setOn,
                          semanticLabel: 'Bedtime reminder',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: GnSpace.md),
                  const GnSectionLabel('Remind me'),
                  const SizedBox(height: GnSpace.sm),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 9,
                    children: [
                      for (final lead in ReminderSettings.leads)
                        GnChoice(
                          label: '${lead.inMinutes} min before',
                          detail: _clock(context, state.at(lead)!),
                          picked: lead == settings.lead,
                          onTap: on
                              ? () {
                                  cubit.setLead(lead);
                                  Navigator.pop(sheetContext);
                                }
                              : null,
                        ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  /// The switch turned on with notifications refused: it stays on; Turn on
  /// opens the app's notification settings.
  static Future<void> _showRefused(BuildContext context) async {
    final cubit = context.read<ReminderSettingsCubit>();
    cubit.promptShown();
    final turnOn = await presentGnSheet<bool>(
      context,
      builder: (sheetContext) => GnBottomSheet(
        title: 'Notifications are off',
        message:
            "Your reminder is on, but ${_system()} won't show it until "
            'notifications are allowed.',
        onClose: () => Navigator.pop(sheetContext),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            GnButton(
              label: 'Turn on',
              fullWidth: true,
              onPressed: () => Navigator.pop(sheetContext, true),
            ),
            GnButton(
              label: 'Not now',
              kind: GnButtonKind.secondary,
              fullWidth: true,
              onPressed: () => Navigator.pop(sheetContext, false),
            ),
          ],
        ),
      ),
    );
    if (turnOn ?? false) await cubit.openSettings();
  }

  static String _system() =>
      defaultTargetPlatform == TargetPlatform.iOS ? 'iOS' : 'Android';

  static String _clock(BuildContext context, int minutes) => gnFormatTime(
    TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60),
    use24h: gnUse24h(context),
  );
}

/// "Notifications are off: the reminder can't show." and Turn on, under
/// the row.
class _RefusedLine extends StatelessWidget {
  const _RefusedLine({required this.onTurnOn});

  final VoidCallback onTurnOn;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final style = GnType.bodySm.copyWith(color: c.inkMuted);
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: GnIcon(GnIcons.bell, size: 18, color: c.inkSubtle),
          ),
          Expanded(
            child: Text(
              "Notifications are off: the reminder can't show.",
              style: style,
            ),
          ),
          GnTappable(
            onTap: onTurnOn,
            child: Text(
              'Turn on',
              style: style.copyWith(
                fontWeight: FontWeight.w800,
                color: c.accent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
