import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

@widgetbook.UseCase(name: 'On a card · 104', type: GnScoreRing)
Widget ringCard(BuildContext context) =>
    frame(const GnScoreRing(score: 82, word: 'Good'));

@widgetbook.UseCase(name: 'Small · 44, beside a row', type: GnScoreRing)
Widget ringSmall(BuildContext context) => frame(
  const GnScoreRing(score: 64, word: 'Fair', size: GnScoreRingSize.small),
);

@widgetbook.UseCase(name: 'Low score', type: GnScoreRing)
Widget ringLow(BuildContext context) =>
    frame(const GnScoreRing(score: 41, word: 'Poor'));

@widgetbook.UseCase(name: 'No score yet', type: GnScoreRing)
Widget ringEmpty(BuildContext context) =>
    frame(const GnScoreRing(score: null, emptyReason: 'Not enough data'));

// The scene is its own component; a plain dusk-coloured box stands in.
@widgetbook.UseCase(name: 'On the scene · 118', type: GnScoreRing)
Widget ringScene(BuildContext context) => frame(
  const DecoratedBox(
    decoration: BoxDecoration(
      color: Color(0xFF3B2F7A),
      borderRadius: BorderRadius.all(Radius.circular(18)),
    ),
    child: SizedBox(
      width: 170,
      height: 150,
      child: Center(
        child: GnScoreRing(
          score: 82,
          word: 'Good',
          size: GnScoreRingSize.scene,
        ),
      ),
    ),
  ),
  width: 170,
);
