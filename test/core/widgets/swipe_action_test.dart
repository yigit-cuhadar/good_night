import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '_harness.dart';

void main() {
  late int edits;
  late int deletes;

  Future<void> pumpRow(
    WidgetTester tester, {
    TextDirection direction = TextDirection.ltr,
  }) async {
    edits = 0;
    deletes = 0;
    await tester.pumpWidget(
      gnHarness(
        Directionality(
          textDirection: direction,
          child: GnListCard(
            children: [
              GnSwipeAction(
                label: 'Delete',
                icon: GnIcons.trash,
                onAction: () => deletes++,
                child: GnListRow(title: 'Wed 9 Dec', onTap: () => edits++),
              ),
            ],
          ),
        ),
      ),
    );
  }

  double rowLeft(WidgetTester tester) =>
      tester.getTopLeft(find.text('Wed 9 Dec')).dx;

  testWidgets('a swipe left reveals the action; tapping it runs it once', (
    tester,
  ) async {
    await pumpRow(tester);
    final closed = rowLeft(tester);

    await tester.drag(find.text('Wed 9 Dec'), const Offset(-120, 0));
    await tester.pumpAndSettle();
    expect(rowLeft(tester), closed - GnSwipeAction.actionWidth);

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(deletes, 1);
    expect(edits, 0);
    expect(rowLeft(tester), closed, reason: 'the row closes again');
  });

  testWidgets('in right-to-left text a swipe right reveals it on the left', (
    tester,
  ) async {
    await pumpRow(tester, direction: TextDirection.rtl);
    final closed = rowLeft(tester);

    await tester.drag(find.text('Wed 9 Dec'), const Offset(-120, 0));
    await tester.pumpAndSettle();
    expect(rowLeft(tester), closed, reason: 'a swipe left does nothing');

    await tester.drag(find.text('Wed 9 Dec'), const Offset(120, 0));
    await tester.pumpAndSettle();
    expect(rowLeft(tester), closed + GnSwipeAction.actionWidth);
    final action = tester.getRect(find.text('Delete'));
    final card = tester.getRect(find.byType(GnListCard));
    expect(action.center.dx, lessThan(card.center.dx));
  });

  testWidgets('a short swipe springs back; a tap then edits', (tester) async {
    await pumpRow(tester);
    final closed = rowLeft(tester);

    await tester.timedDrag(
      find.text('Wed 9 Dec'),
      const Offset(-30, 0),
      const Duration(milliseconds: 400),
    );
    await tester.pumpAndSettle();
    expect(rowLeft(tester), closed);

    await tester.tap(find.text('Wed 9 Dec'));
    expect(edits, 1);
  });

  testWidgets('while open, a tap on the row only closes it', (tester) async {
    await pumpRow(tester);
    final closed = rowLeft(tester);
    await tester.drag(find.text('Wed 9 Dec'), const Offset(-120, 0));
    await tester.pumpAndSettle();

    // The part of the row still inside the card.
    final card = tester.getRect(find.byType(GnListCard));
    await tester.tapAt(Offset(card.left + 40, card.center.dy));
    await tester.pumpAndSettle();
    expect(edits, 0);
    expect(deletes, 0);
    expect(rowLeft(tester), closed);
  });

  testWidgets('screen readers get the action on the row', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpRow(tester);
    final node = tester.getSemantics(find.byType(GnSwipeAction));
    final id = CustomSemanticsAction.getIdentifier(
      const CustomSemanticsAction(label: 'Delete'),
    );
    expect(node.getSemanticsData().customSemanticsActionIds, contains(id));
    node.owner!.performAction(node.id, SemanticsAction.customAction, id);
    await tester.pumpAndSettle();
    expect(deletes, 1);
    semantics.dispose();
  });

  testWidgets('a wrapped swipe row that says so reaches the card edges', (
    tester,
  ) async {
    await tester.pumpWidget(
      gnHarness(
        GnListCard(
          children: [
            _Wrapped(
              GnSwipeAction(
                label: 'Delete',
                icon: GnIcons.trash,
                onAction: () {},
                child: const GnListRow(title: 'Wed 9 Dec'),
              ),
            ),
            const GnListRow(title: 'Tue 8 Dec'),
          ],
        ),
      ),
    );
    final card = tester.getRect(find.byType(GnListCard));
    await tester.drag(find.text('Wed 9 Dec'), const Offset(-120, 0));
    await tester.pumpAndSettle();

    final action = tester.getRect(
      find
          .ancestor(of: find.text('Delete'), matching: find.byType(ColoredBox))
          .first,
    );
    expect(action.right, card.right);
    expect(action.width, GnSwipeAction.actionWidth);
    expect(
      tester.getTopLeft(find.text('Tue 8 Dec')).dx,
      card.left + GnListCard.inset,
    );
  });
}

/// A row that wraps a [GnSwipeAction], as a screen's own row does.
class _Wrapped extends StatelessWidget implements GnFullWidthRow {
  const _Wrapped(this.child);

  final Widget child;

  @override
  bool get fullWidth => true;

  @override
  Widget build(BuildContext context) => child;
}
