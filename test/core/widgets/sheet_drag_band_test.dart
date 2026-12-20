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

    NavigatorState navigator(WidgetTester tester) =>
        tester.state<NavigatorState>(find.byType(Navigator));

    /// The drag let the navigator go, so touches still land: ✕ closes an
    /// open sheet, Open opens a closed one.
    Future<void> expectTouchesWork(WidgetTester tester) async {
      expect(navigator(tester).userGestureInProgress, isFalse);
      final open = find.text('Band').evaluate().isNotEmpty;
      await tester.tap(open ? find.byType(GnIconButton) : find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.text('Band'), open ? findsNothing : findsOneWidget);
    }

    testWidgets('dragged past half the sheet, closes it', (tester) async {
      await open(tester);
      await tester.drag(find.text('Band'), const Offset(0, 400));
      await tester.pumpAndSettle();
      expect(find.text('Band'), findsNothing);
      await expectTouchesWork(tester);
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
      await expectTouchesWork(tester);
    });

    testWidgets('a quick downward flick closes it', (tester) async {
      await open(tester);
      await tester.fling(find.text('Band'), const Offset(0, 120), 1500);
      await tester.pumpAndSettle();
      expect(find.text('Band'), findsNothing);
      await expectTouchesWork(tester);
    });

    testWidgets('a drag on the body moves nothing', (tester) async {
      await open(tester);
      final open0 = top(tester);
      await tester.drag(find.text('Body'), const Offset(0, 400));
      await tester.pumpAndSettle();
      expect(find.text('Band'), findsOneWidget);
      expect(top(tester), open0);
      await expectTouchesWork(tester);
    });

    testWidgets('its close button closes the sheet', (tester) async {
      await open(tester);
      await tester.tap(find.byType(GnIconButton));
      await tester.pumpAndSettle();
      expect(find.text('Band'), findsNothing);
      await expectTouchesWork(tester);
    });

    testWidgets('let go low but flung up, it settles open', (tester) async {
      await open(tester);
      final open0 = top(tester);
      final gesture = await tester.createGesture();
      await gesture.down(
        tester.getCenter(find.text('Band')),
        timeStamp: Duration.zero,
      );
      // Slowly down past half the sheet...
      for (var i = 1; i <= 10; i++) {
        await gesture.moveBy(
          const Offset(0, 50),
          timeStamp: Duration(milliseconds: 100 * i),
        );
      }
      // ...then quickly back up a little, still below half.
      for (var i = 1; i <= 3; i++) {
        await gesture.moveBy(
          const Offset(0, -40),
          timeStamp: Duration(milliseconds: 1000 + 10 * i),
        );
      }
      await tester.pump();
      expect(top(tester), greaterThan(open0 + 300));
      await gesture.up(timeStamp: const Duration(milliseconds: 1031));
      await tester.pumpAndSettle();
      expect(find.text('Band'), findsOneWidget);
      expect(top(tester), moreOrLessEquals(open0, epsilon: .5));
      await expectTouchesWork(tester);
    });

    testWidgets('a route gone mid-drag lets the navigator go', (tester) async {
      await open(tester);
      final gesture = await tester.startGesture(
        tester.getCenter(find.text('Band')),
      );
      await gesture.moveBy(const Offset(0, 20));
      await gesture.moveBy(const Offset(0, 40));
      await tester.pump();
      expect(navigator(tester).userGestureInProgress, isTrue);
      // As Android's back would, with the finger still down.
      navigator(tester).pop();
      await tester.pumpAndSettle();
      expect(find.text('Band'), findsNothing);
      expect(navigator(tester).userGestureInProgress, isFalse);
      await gesture.up();
      await tester.pumpAndSettle();
      await expectTouchesWork(tester);
    });

    testWidgets('screen readers hear one Close', (tester) async {
      await open(tester);
      expect(find.bySemanticsLabel('Close'), findsOneWidget);
    });
  });
}
