import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/mascot/puff.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// [sheet] resting at the bottom of a scrim, as the studio draws it.
Widget _over(BuildContext context, Widget sheet) => SizedBox(
  width: 390,
  height: 460,
  child: ColoredBox(
    color: context.gn.scrim,
    child: Align(alignment: Alignment.bottomCenter, child: sheet),
  ),
);

Widget _content(BuildContext context) =>
    const GnSkeletonBar(height: 120, radius: 14);

@widgetbook.UseCase(name: 'Title, text, content, action', type: GnBottomSheet)
Widget bottomSheet(BuildContext context) => _over(
  context,
  GnBottomSheet(
    title: context.knobs.string(label: 'Title', initialValue: 'Bedtime'),
    message: context.knobs.string(
      label: 'Text',
      initialValue: 'Puff reminds you 30 min before.',
    ),
    onClose: () {},
    actionLabel: 'Save',
    onAction: () {},
    child: _content(context),
  ),
);

@widgetbook.UseCase(name: 'Without close', type: GnBottomSheet)
Widget bottomSheetWithoutClose(BuildContext context) => _over(
  context,
  GnBottomSheet(
    title: 'Bedtime',
    actionLabel: 'Save',
    onAction: () {},
    child: _content(context),
  ),
);

@widgetbook.UseCase(name: 'Opened from a button', type: GnBottomSheet)
Widget openedBottomSheet(BuildContext context) => Center(
  child: GnButton(
    label: 'Open the sheet',
    onPressed: () => showGnSheet(
      context,
      title: 'Bedtime',
      message: 'Puff reminds you 30 min before.',
      actionLabel: 'Save',
      onAction: () {},
      child: _content(context),
    ),
  ),
);

@widgetbook.UseCase(
  name: 'Disabled action, text action under it',
  type: GnBottomSheet,
)
Widget bottomSheetDisabled(BuildContext context) => _over(
  context,
  GnBottomSheet(
    title: 'Edit night',
    message: 'Added by you · partial score',
    actionLabel: 'Save',
    onAction: null,
    secondaryAction: GnButton(
      label: 'Delete night',
      kind: GnButtonKind.textDanger,
      onPressed: () {},
    ),
    child: _content(context),
  ),
);

@widgetbook.UseCase(name: 'With Puff · How we measure', type: GnBottomSheet)
Widget bottomSheetArt(BuildContext context) => _over(
  context,
  GnBottomSheet(
    art: const Puff(state: PuffState.idle, size: 56),
    title: 'How we measure',
    message: 'Phone stages are estimates.',
    actionLabel: 'Got it',
    onAction: () {},
    onClose: () {},
    child: _content(context),
  ),
);

@widgetbook.UseCase(name: 'Choices, no action', type: GnBottomSheet)
Widget bottomSheetChoices(BuildContext context) => _over(
  context,
  GnBottomSheet(
    title: 'Snooze',
    message: 'How long until it rings again.',
    onClose: () {},
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 9,
      children: [
        for (final (label, picked) in [
          ('5 min', true),
          ('10 min', false),
          ('15 min', false),
        ])
          GnChoice(label: label, picked: picked, onTap: () {}),
      ],
    ),
  ),
);

@widgetbook.UseCase(
  name: 'Fixed sheet, dragged by its band',
  type: GnSheetDragBand,
)
Widget sheetDragBand(BuildContext context) => Center(
  child: GnButton(
    label: 'Open the sheet',
    onPressed: () => presentGnSheet<void>(
      context,
      fixed: true,
      builder: (_) => SizedBox.expand(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: context.gn.groundDeep,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(GnRadius.sheet),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              GnSheetDragBand(
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(start: 22),
                  child: Text(
                    'Night garden',
                    style: GnType.hero.copyWith(color: context.gn.ink),
                  ),
                ),
              ),
              Expanded(child: Center(child: _content(context))),
            ],
          ),
        ),
      ),
    ),
  ),
);
