import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'Pushed page', type: GnTopBar)
Widget pushedTopBar(BuildContext context) => SizedBox(
  width: 390,
  child: GnTopBar(
    title: context.knobs.string(label: 'Title', initialValue: 'Settings'),
    onLeading: () {},
  ),
);

@widgetbook.UseCase(name: 'With an action', type: GnTopBar)
Widget actionTopBar(BuildContext context) => SizedBox(
  width: 390,
  child: GnTopBar(
    title: context.knobs.string(label: 'Title', initialValue: 'Edit night'),
    close: true,
    onLeading: () {},
    actionLabel: 'Save',
    onAction: () {},
  ),
);

@widgetbook.UseCase(name: 'Tab root, icon action', type: GnTopBar)
Widget iconActionTopBar(BuildContext context) => SizedBox(
  width: 390,
  child: GnTopBar(
    title: context.knobs.string(label: 'Title', initialValue: 'Journal'),
    actionLabel: 'Add night',
    actionIcon: GnIcons.add,
    onAction: () {},
  ),
);
