import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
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
            now.error != null && now.error != before.error,
        listener: (context, state) => showGnSnackbar(
          context,
          state.error!.reading
              ? context.l10n.reminderUnreadable
              : context.l10n.reminderNotSaved,
          kind: GnSnackbarKind.error,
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
        final l10n = context.l10n;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GnSectionLabel(l10n.reminderSection),
            const SizedBox(height: GnSpace.sm),
            GnListCard(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    GnListRow(
                      icon: GnIcons.bell,
                      title: l10n.reminderTitle,
                      value: at == null
                          ? null
                          : state.on
                          ? _clock(context, at)
                          : l10n.reminderOff,
                      onTap: at == null ? null : () => _openSheet(context),
                    ),
                    if (state.refused)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: GnNotificationsOffLine(
                          message: l10n.reminderNotificationsOff,
                          onTurnOn: context
                              .read<ReminderSettingsCubit>()
                              .openSettings,
                        ),
                      ),
                  ],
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
            final l10n = context.l10n;
            return GnBottomSheet(
              title: l10n.reminderTitle,
              message: l10n.reminderSheetMessage(_clock(context, bed)),
              onClose: () => Navigator.pop(sheetContext),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  GnListCard(
                    children: [
                      GnListRow(
                        icon: GnIcons.bell,
                        title: l10n.reminderTitle,
                        subtitle: l10n.reminderAt(
                          _clock(context, state.at(settings.lead)!),
                        ),
                        onTap: () => cubit.setOn(!on),
                        trailing: GnSwitch(
                          value: on,
                          onChanged: cubit.setOn,
                          semanticLabel: l10n.reminderTitle,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: GnSpace.md),
                  GnSectionLabel(l10n.reminderRemindMe),
                  const SizedBox(height: GnSpace.sm),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 9,
                    children: [
                      for (final lead in ReminderSettings.leads)
                        GnChoice(
                          label: l10n.reminderLeadBefore(lead.inMinutes),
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
    final l10n = context.l10n;
    final turnOn = await presentGnSheet<bool>(
      context,
      builder: (sheetContext) => GnBottomSheet(
        title: l10n.reminderRefusedTitle,
        message: l10n.reminderRefusedMessage(_system()),
        onClose: () => Navigator.pop(sheetContext),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            GnButton(
              label: l10n.reminderTurnOn,
              fullWidth: true,
              onPressed: () => Navigator.pop(sheetContext, true),
            ),
            GnButton(
              label: l10n.reminderNotNow,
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
