import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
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
      create: (_) =>
          ManualNightCubit(sl(), sl(), sl(), sl(), sl(), sl(), night: night)
            ..start(),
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
  Widget build(BuildContext context) =>
      BlocConsumer<ManualNightCubit, ManualNightState>(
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
          return GnBottomSheet(
            title: editing == null ? 'Add night' : 'Edit night',
            message: editing == null
                ? 'Bed and wake times give a partial score.'
                : 'Added by you · partial score',
            onClose: () => Navigator.pop(context),
            actionLabel: editing == null ? 'Add night' : 'Save',
            onAction: state.canSave ? cubit.save : null,
            secondaryAction: editing == null
                ? null
                : GnButton(
                    label: 'Delete night',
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
    final timesError = switch (state.timesInvalid) {
      NightInvalid.wakeNotAfterBed => 'Wake time must be after bed time',
      NightInvalid.tooLong => 'A night can be at most 16 hours',
      NightInvalid.inFuture => 'This night has not ended yet',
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
              title: 'Woke up on',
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
            'You already have a night on ${gnFormatDay(taken.day)}',
            // A tracked night opens its Night report from here (feature 7).
            action: taken.source == NightSource.manual
                ? GnButton(
                    label: 'Open it',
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
                label: 'Bed time',
                icon: GnIcons.bed,
                minute: state.bedMinute,
                onChanged: cubit.setBed,
              ),
            ),
            Expanded(
              child: _TimeField(
                label: 'Wake time',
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
            '${gnFormatDuration(state.inBed)} in bed',
            textAlign: TextAlign.center,
            style: GnType.bodySm.copyWith(color: context.gn.inkMuted),
          ),
        if (state.failed)
          const GnFieldError('Could not save the night. Try again.'),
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
        title: 'Woke up on',
        message: 'The night belongs to the day you woke up.',
        onClose: () => Navigator.pop(sheetContext),
        actionLabel: 'Done',
        onAction: () =>
            Navigator.pop(sheetContext, dayAt(count - 1 - selected)),
        child: GnWheelFrame(
          children: [
            GnWheelColumn(
              semanticLabel: 'Woke up on',
              count: count,
              loop: false,
              width: 220,
              selected: selected,
              onSelected: (index) => setState(() => selected = index),
              labelOf: (index) => switch (count - 1 - index) {
                0 => 'Today',
                1 => 'Yesterday',
                final ago => gnFormatDay(dayAt(ago)),
              },
            ),
          ],
        ),
      ),
    ),
  );
}
