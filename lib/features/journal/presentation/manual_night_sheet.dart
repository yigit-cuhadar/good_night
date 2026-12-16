import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import '../../night/domain/night.dart';
import '../../night/domain/night_usecases.dart';
import 'manual_night_cubit.dart';
import '../../../core/widgets/delete_night_dialog.dart';

/// Opens the Add night sheet, or the Edit night sheet of a manual [night].
/// "Open it" on a day that holds a manual night closes this sheet and opens
/// that night's.
Future<void> showManualNightSheet(BuildContext context, {Night? night}) async {
  final open = await presentGnSheet<Night>(
    context,
    builder: (_) => BlocProvider(
      create: (_) => ManualNightCubit(
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        night: night,
      )..start(),
      child: const _ManualNightSheet(),
    ),
  );
  if (open != null && context.mounted) {
    await showManualNightSheet(context, night: open);
  }
}

class _ManualNightSheet extends StatelessWidget {
  const _ManualNightSheet();

  @override
  Widget build(
    BuildContext context,
  ) => BlocConsumer<ManualNightCubit, ManualNightState>(
    listenWhen: (before, now) => before.status != now.status,
    listener: (context, state) {
      if (state.status
          case ManualNightStatus.saved || ManualNightStatus.deleted) {
        Navigator.pop(context);
      }
    },
    builder: (context, state) {
      final cubit = context.read<ManualNightCubit>();
      final editing = state.editing;
      final l10n = context.l10n;
      return GnBottomSheet(
        title: editing == null ? l10n.journalAddNight : l10n.journalEditNight,
        message: editing == null
            ? l10n.journalAddNightMessage
            : l10n.journalEditNightMessage,
        onClose: () => Navigator.pop(context),
        actionLabel: editing == null ? l10n.journalAddNight : l10n.journalSave,
        onAction: state.canSave ? cubit.save : null,
        secondaryAction: editing == null
            ? null
            : GnButton(
                label: l10n.journalDeleteNight,
                kind: GnButtonKind.textDanger,
                onPressed: state.status == ManualNightStatus.editing
                    ? () async {
                        if (await confirmDeleteNight(context, editing)) {
                          await cubit.delete();
                        }
                      }
                    : null,
              ),
        child: state.status == ManualNightStatus.loading
            ? const SizedBox(height: gnWheelHeight)
            : _Fields(state: state),
      );
    },
  );
}

class _Fields extends StatelessWidget {
  const _Fields({required this.state});

  final ManualNightState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ManualNightCubit>();
    final line = ColoredBox(
      color: context.gn.line,
      child: const SizedBox(height: 1),
    );
    final taken = state.taken;
    final l10n = context.l10n;
    final timesError = switch (state.timesInvalid) {
      NightInvalid.wakeNotAfterBed => l10n.journalWakeNotAfterBed,
      NightInvalid.tooLong => l10n.journalTooLong(longestManualNight.inHours),
      NightInvalid.inFuture => l10n.journalInFuture,
      _ => null,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 14,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            line,
            GnListRow(
              icon: GnIcons.calendar,
              title: l10n.journalWokeUpOn,
              value: gnFormatDay(state.day),
              valueError: taken != null,
              onTap: () async {
                final day = await _pickDay(context, state.day);
                if (day != null) await cubit.setDay(day);
              },
            ),
            line,
          ],
        ),
        if (taken != null)
          GnFieldError(
            l10n.journalDayTaken(gnFormatDay(taken.day)),
            // A tracked night opens its Night report from here (feature 7).
            action: taken.source == NightSource.manual
                ? GnButton(
                    label: l10n.journalOpenIt,
                    kind: GnButtonKind.text,
                    small: true,
                    onPressed: () => Navigator.pop(context, taken),
                  )
                : null,
          ),
        Row(
          spacing: 10,
          children: [
            Expanded(
              child: _TimeField(
                label: l10n.journalBedTime,
                icon: GnIcons.bed,
                minute: state.bedMinute,
                onChanged: cubit.setBed,
              ),
            ),
            Expanded(
              child: _TimeField(
                label: l10n.journalWakeTime,
                icon: GnIcons.alarm,
                minute: state.wakeMinute,
                onChanged: cubit.setWake,
              ),
            ),
          ],
        ),
        if (timesError != null)
          GnFieldError(timesError)
        else if (taken == null)
          Text(
            l10n.journalInBed(gnFormatDuration(state.inBed)),
            textAlign: TextAlign.center,
            style: GnType.bodySm.copyWith(color: context.gn.inkMuted),
          ),
        if (state.failed) GnFieldError(l10n.journalSaveFailed),
      ],
    );
  }
}

class _TimeField extends StatelessWidget {
  const _TimeField({
    required this.label,
    required this.icon,
    required this.minute,
    required this.onChanged,
  });

  final String label;
  final GnIconData icon;
  final int minute;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => Column(
    spacing: 6,
    children: [
      GnSectionLabel(label, icon: icon),
      // Two wheels side by side; on the 12-hour clock they shrink to fit.
      FittedBox(
        fit: BoxFit.scaleDown,
        child: GnTimeWheel(
          value: TimeOfDay(hour: minute ~/ 60, minute: minute % 60),
          onChanged: (time) => onChanged(time.hour * 60 + time.minute),
        ),
      ),
    ],
  );
}

/// The wake day on a wheel of the past year, today last.
Future<DateTime?> _pickDay(BuildContext context, DateTime current) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  DateTime dayAt(int daysAgo) =>
      DateTime(today.year, today.month, today.day - daysAgo);
  // Counted on UTC dates, so a daylight saving change never shortens a day.
  final currentAgo = DateTime.utc(
    today.year,
    today.month,
    today.day,
  ).difference(DateTime.utc(current.year, current.month, current.day)).inDays;
  final count = currentAgo >= 366 ? currentAgo + 1 : 366;
  var selected = count - 1 - currentAgo.clamp(0, count - 1);
  return presentGnSheet<DateTime>(
    context,
    builder: (sheetContext) => StatefulBuilder(
      builder: (sheetContext, setState) => GnBottomSheet(
        title: sheetContext.l10n.journalWokeUpOn,
        message: sheetContext.l10n.journalWokeUpOnMessage,
        onClose: () => Navigator.pop(sheetContext),
        actionLabel: sheetContext.l10n.journalDone,
        onAction: () =>
            Navigator.pop(sheetContext, dayAt(count - 1 - selected)),
        child: GnWheelFrame(
          children: [
            GnWheelColumn(
              semanticLabel: sheetContext.l10n.journalWokeUpOn,
              count: count,
              loop: false,
              width: 220,
              selected: selected,
              onSelected: (index) => setState(() => selected = index),
              labelOf: (index) => switch (count - 1 - index) {
                0 => sheetContext.l10n.journalToday,
                1 => sheetContext.l10n.journalYesterday,
                final ago => gnFormatDay(dayAt(ago)),
              },
            ),
          ],
        ),
      ),
    ),
  );
}
