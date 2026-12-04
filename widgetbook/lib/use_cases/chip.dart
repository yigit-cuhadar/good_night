import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets_a.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

Widget _wrap(List<Widget> chips) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: Wrap(spacing: GnSpace.sm, runSpacing: GnSpace.sm, children: chips),
);

@widgetbook.UseCase(name: 'Status', type: GnChip)
Widget statusChips(BuildContext context) => _wrap([
  const GnChip.status('Last night 82'),
  const GnChip.status('Estimated'),
]);

@widgetbook.UseCase(name: 'Tags, off and on', type: GnChip)
Widget tagChips(BuildContext context) => _wrap([
  GnChip.tag('Coffee', selected: false, onTap: () {}),
  GnChip.tag('Workout', selected: true, onTap: () {}),
  GnChip.tag('Late meal', selected: false, onTap: () {}),
  GnChip.tag('Alcohol', selected: true, onTap: () {}),
]);

@widgetbook.UseCase(name: 'Add', type: GnChip)
Widget addChip(BuildContext context) =>
    _wrap([GnChip.add('Add tag', onTap: () {})]);
