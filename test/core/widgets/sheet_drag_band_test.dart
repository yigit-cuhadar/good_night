import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '_harness.dart';

void main() {
  group('GnSheetDragBand', () {
    /// Opens a fixed sheet, as tall as it may be, with a band over a body
    /// that takes no drags itself.
    Future<void> open(WidgetTester tester) async {
      await tester.pumpWidget(
        gnHarness(
          Builder(
            builder: (context) => GnButton(
              label: 'Open',
              onPressed: () => presentGnSheet<void>(
                context,
                fixed: true,
                builder: (_) => const SizedBox.expand(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      GnSheetDragBand(child: Text('Band')),
                      Expanded(child: Center(child: Text('Body'))),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
    }

    double top(WidgetTester tester) =>
        tester.getTopLeft(find.byType(GnSheetDragBand)).dy;

    testWidgets('dragged past half the sheet, closes it', (tester) async {
      await open(tester);
      await tester.drag(find.text('Band'), const Offset(0, 400));
      await tester.pumpAndSettle();
      expect(find.text('Band'), findsNothing);
    });

    testWidgets('follows the finger, then settles open on a short drag', (
      tester,
    ) async {
      await open(tester);
      final open0 = top(tester);
      final gesture = await tester.startGesture(
        tester.getCenter(find.text('Band')),
      );
      await gesture.moveBy(const Offset(0, 20));
      await gesture.moveBy(const Offset(0, 80));
      await tester.pump();
      expect(top(tester), moreOrLessEquals(open0 + 100, epsilon: 1));
      await gesture.up();
      await tester.pumpAndSettle();
      expect(find.text('Band'), findsOneWidget);
      expect(top(tester), moreOrLessEquals(open0, epsilon: .5));
    });

    testWidgets('a quick downward flick closes it', (tester) async {
      await open(tester);
      await tester.fling(find.text('Band'), const Offset(0, 120), 1500);
      await tester.pumpAndSettle();
      expect(find.text('Band'), findsNothing);
    });

    testWidgets('a drag on the body moves nothing', (tester) async {
      await open(tester);
      final open0 = top(tester);
      await tester.drag(find.text('Body'), const Offset(0, 400));
      await tester.pumpAndSettle();
      expect(find.text('Band'), findsOneWidget);
      expect(top(tester), open0);
    });

    testWidgets('its close button closes the sheet', (tester) async {
      await open(tester);
      await tester.tap(find.byType(GnIconButton));
      await tester.pumpAndSettle();
      expect(find.text('Band'), findsNothing);
    });
  });
}
