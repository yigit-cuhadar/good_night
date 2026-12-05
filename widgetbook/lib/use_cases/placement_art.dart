import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

@widgetbook.UseCase(name: 'Beside text · 132', type: PlacementArt)
Widget placementSmall(BuildContext context) => frame(
  Row(
    spacing: 14,
    children: [
      const PlacementArt(width: 132),
      Expanded(
        child: Text(
          'By your pillow, face down.',
          style: GnType.bodySm.copyWith(color: context.gn.inkMuted),
        ),
      ),
    ],
  ),
);

@widgetbook.UseCase(name: 'In a card · 190', type: PlacementArt)
Widget placementCard(BuildContext context) => frame(
  const GnCard(
    padding: EdgeInsets.fromLTRB(16, 20, 16, 20),
    child: Center(child: PlacementArt()),
  ),
);
