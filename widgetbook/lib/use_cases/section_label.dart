import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'Over a group', type: GnSectionLabel)
Widget sectionLabel(BuildContext context) => Padding(
  padding: const EdgeInsets.all(GnSpace.md),
  child: SizedBox(
    width: 358,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: GnSpace.sm,
      children: [
        GnSectionLabel(
          context.knobs.string(label: 'Text', initialValue: 'Sleep'),
        ),
        GnListCard(
          children: [
            GnListRow(
              icon: GnIcons.bed,
              title: 'Sleep goal',
              value: '8 h',
              onTap: () {},
            ),
            GnListRow(
              icon: GnIcons.alarm,
              title: 'Wake window',
              value: '30 min',
              onTap: () {},
            ),
          ],
        ),
      ],
    ),
  ),
);

@widgetbook.UseCase(name: 'With a note', type: GnSectionLabel)
Widget sectionLabelNote(BuildContext context) => const Padding(
  padding: EdgeInsets.all(GnSpace.md),
  child: SizedBox(
    width: 358,
    child: GnSectionLabel('December 2026', note: 'Avg 75 · 7 h 26 min'),
  ),
);

@widgetbook.UseCase(name: 'With an icon', type: GnSectionLabel)
Widget sectionLabelIcon(BuildContext context) => const Padding(
  padding: EdgeInsets.all(GnSpace.md),
  child: GnSectionLabel('Bed time', icon: GnIcons.bed),
);
