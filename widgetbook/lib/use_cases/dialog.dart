import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets_a.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// Stands in for Puff, which screens put in the art slot.
Widget _art(BuildContext context) => DecoratedBox(
  decoration: BoxDecoration(
    color: context.gn.accentSoft,
    shape: BoxShape.circle,
  ),
  child: SizedBox.square(
    dimension: 72,
    child: Center(
      child: GnIcon(GnIcons.moon, size: 32, color: context.gn.onAccentSoft),
    ),
  ),
);

Widget _over(BuildContext context, Widget dialog) => SizedBox(
  width: 390,
  child: ColoredBox(
    color: context.gn.scrim,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: GnSpace.lg),
      child: Center(child: dialog),
    ),
  ),
);

@widgetbook.UseCase(name: 'Confirm, destructive', type: GnDialog)
Widget confirmDialog(BuildContext context) => _over(
  context,
  GnDialog(
    art: _art(context),
    title: context.knobs.string(
      label: 'Title',
      initialValue: 'End the night now?',
    ),
    message: 'The report covers 03:12 hours so far.',
    actions: [
      GnButton(
        label: 'End night',
        kind: GnButtonKind.danger,
        fullWidth: true,
        onPressed: () {},
      ),
      GnButton(
        label: 'Keep sleeping',
        kind: GnButtonKind.text,
        onPressed: () {},
      ),
    ],
  ),
);

@widgetbook.UseCase(name: 'Info', type: GnDialog)
Widget infoDialog(BuildContext context) => _over(
  context,
  GnDialog(
    title: 'Stages are estimated',
    message: 'The phone hears and feels the night; it cannot see REM.',
    actions: [GnButton(label: 'Got it', fullWidth: true, onPressed: () {})],
  ),
);

@widgetbook.UseCase(name: 'Opened from a button', type: GnDialog)
Widget openedDialog(BuildContext context) => Center(
  child: GnButton(
    label: 'Open the dialog',
    onPressed: () => showGnDialog<void>(
      context,
      title: 'Stages are estimated',
      message: 'The phone hears and feels the night; it cannot see REM.',
      actionsBuilder: (dialogContext) => [
        GnButton(
          label: 'Got it',
          fullWidth: true,
          onPressed: () => Navigator.pop(dialogContext),
        ),
      ],
    ),
  ),
);
