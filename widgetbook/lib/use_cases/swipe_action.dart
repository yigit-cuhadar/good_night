import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

// Swipe the row left to show the action.
@widgetbook.UseCase(name: 'Swipe left to reveal', type: GnSwipeAction)
Widget swipeAction(BuildContext context) => frame(
  GnListCard(
    children: [
      GnSwipeAction(
        label: 'Delete',
        icon: GnIcons.trash,
        onAction: () {},
        child: GnListRow(
          leading: const GnScoreRing(score: 77, size: GnScoreRingSize.small),
          title: 'Wed 9 Dec',
          badge: const GnChip.status('Manual'),
          subtitle: '23:30 – 06:40',
          value: '7 h 10 min',
          onTap: () {},
        ),
      ),
      GnListRow(
        leading: const GnScoreRing(score: 82, size: GnScoreRingSize.small),
        title: 'Tue 8 Dec',
        subtitle: '22:50 – 06:30',
        value: '7 h 40 min',
        onTap: () {},
      ),
    ],
  ),
);
