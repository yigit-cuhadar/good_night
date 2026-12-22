import 'package:flutter_test/flutter_test.dart';
import 'package:forge_haptics/forge_haptics.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '_harness.dart';

Future<void> _scrollRows(WidgetTester tester, int column, int rows) async {
  final finder = find.byType(GnWheelColumn).at(column);
  await tester.drag(finder, Offset(0, -40.0 * rows));
  await tester.pumpAndSettle();
}

void main() {
  group('GnTimeWheel', () {
    testWidgets('reports the chosen time on a scroll', (tester) async {
      TimeOfDay? chosen;
      await tester.pumpWidget(
        gnHarness(
          GnTimeWheel(
            value: const TimeOfDay(hour: 21, minute: 30),
            onChanged: (t) => chosen = t,
          ),
        ),
      );
      await _scrollRows(tester, 0, 1);
      expect(chosen, const TimeOfDay(hour: 22, minute: 30));
      await _scrollRows(tester, 1, 1);
      expect(chosen!.minute, 35);
    });

    testWidgets('a minute between steps keeps its hour', (tester) async {
      TimeOfDay? chosen;
      await tester.pumpWidget(
        gnHarness(
          GnTimeWheel(
            value: const TimeOfDay(hour: 21, minute: 58),
            onChanged: (t) => chosen = t,
          ),
        ),
      );
      await _scrollRows(tester, 0, 1);
      expect(chosen, const TimeOfDay(hour: 22, minute: 55));
    });

    testWidgets('wraps past 23 to 00 and back', (tester) async {
      TimeOfDay? chosen;
      await tester.pumpWidget(
        gnHarness(
          GnTimeWheel(
            value: const TimeOfDay(hour: 23, minute: 0),
            onChanged: (t) => chosen = t,
          ),
        ),
      );
      await _scrollRows(tester, 0, 1);
      expect(chosen, const TimeOfDay(hour: 0, minute: 0));
      chosen = null;
      await _scrollRows(tester, 0, -1);
      // The parent held 23:00, so the wheel went back to it and scrolling
      // down from there reaches 22.
      expect(chosen, const TimeOfDay(hour: 22, minute: 0));
    });

    testWidgets('ticks the player at each row a scroll picks', (tester) async {
      final player = FakeHapticPlayer();
      var value = const TimeOfDay(hour: 21, minute: 30);
      await tester.pumpWidget(
        gnHarness(
          haptics: player,
          StatefulBuilder(
            builder: (context, setState) => GnTimeWheel(
              value: value,
              onChanged: (t) => setState(() => value = t),
            ),
          ),
        ),
      );
      await _scrollRows(tester, 0, 2);
      expect(value, const TimeOfDay(hour: 23, minute: 30));
      expect(player.played, [HapticTap.selection, HapticTap.selection]);
      player.enabled = false;
      await _scrollRows(tester, 0, 1);
      expect(value, const TimeOfDay(hour: 0, minute: 30));
      expect(player.played, hasLength(2));
    });

    testWidgets('12-hour adds an AM/PM wheel', (tester) async {
      TimeOfDay? chosen;
      await tester.pumpWidget(
        gnHarness(
          use24h: false,
          GnTimeWheel(
            value: const TimeOfDay(hour: 9, minute: 0),
            onChanged: (t) => chosen = t,
          ),
        ),
      );
      expect(find.byType(GnWheelColumn), findsNWidgets(3));
      await _scrollRows(tester, 2, 1);
      expect(chosen, const TimeOfDay(hour: 21, minute: 0));
    });
  });

  for (final (from, to) in [
    (
      const TimeOfDay(hour: 0, minute: 30),
      const TimeOfDay(hour: 12, minute: 30),
    ),
    (
      const TimeOfDay(hour: 12, minute: 30),
      const TimeOfDay(hour: 0, minute: 30),
    ),
  ]) {
    testWidgets('AM/PM turned at 12 o\'clock, from ${from.hour}:30, keeps 12', (
      tester,
    ) async {
      var value = from;
      await tester.pumpWidget(
        gnHarness(
          use24h: false,
          StatefulBuilder(
            builder: (context, setState) => GnTimeWheel(
              value: value,
              onChanged: (t) => setState(() => value = t),
            ),
          ),
        ),
      );
      await _scrollRows(tester, 2, from.hour == 0 ? 1 : -1);
      // TimeOfDay takes an hour of 24, so the hour is checked by itself.
      expect((value.hour, value.minute), (to.hour, to.minute));
      final columns = tester
          .widgetList<GnWheelColumn>(find.byType(GnWheelColumn))
          .toList();
      expect(columns[0].labelOf(columns[0].selected), '12');
      expect(columns[2].selected, to.hour == 0 ? 0 : 1);
    });
  }

  group('GnDurationWheel', () {
    testWidgets('shows units and reports a change', (tester) async {
      Duration? chosen;
      await tester.pumpWidget(
        gnHarness(
          GnDurationWheel(
            value: const Duration(hours: 8),
            min: const Duration(hours: 4),
            max: const Duration(hours: 12),
            onChanged: (d) => chosen = d,
          ),
        ),
      );
      expect(find.text('h'), findsOneWidget);
      expect(find.text('min'), findsOneWidget);
      await _scrollRows(tester, 1, 2);
      expect(chosen, const Duration(hours: 8, minutes: 10));
    });

    testWidgets('stops at its last hour, whose minutes turn freely', (
      tester,
    ) async {
      var value = const Duration(hours: 11);
      await tester.pumpWidget(
        gnHarness(
          StatefulBuilder(
            builder: (context, setState) => GnDurationWheel(
              value: value,
              min: const Duration(hours: 4),
              max: const Duration(hours: 12),
              onChanged: (d) => setState(() => value = d),
            ),
          ),
        ),
      );
      await _scrollRows(tester, 0, 3);
      expect(value, const Duration(hours: 12));
      await _scrollRows(tester, 1, 6);
      expect(value, const Duration(hours: 12, minutes: 30));
      await _scrollRows(tester, 0, -1);
      expect(value, const Duration(hours: 11, minutes: 30));
    });
  });

  group('GnNumberWheel', () {
    testWidgets('reports the number scrolled to, stopping at the ends', (
      tester,
    ) async {
      var age = 98;
      await tester.pumpWidget(
        gnHarness(
          StatefulBuilder(
            builder: (context, setState) => GnNumberWheel(
              value: age,
              min: 18,
              max: 99,
              unit: 'years',
              onChanged: (v) => setState(() => age = v),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await _scrollRows(tester, 0, -2);
      expect(age, 96);
      await _scrollRows(tester, 0, 5);
      expect(age, 99);
    });

    testWidgets('a drag beside the column turns it, not the page', (
      tester,
    ) async {
      var age = 30;
      final page = ScrollController();
      addTearDown(page.dispose);
      await tester.pumpWidget(
        gnHarness(
          SizedBox(
            height: 600,
            child: ListView(
              controller: page,
              children: [
                StatefulBuilder(
                  builder: (context, setState) => GnNumberWheel(
                    value: age,
                    min: 18,
                    max: 99,
                    unit: 'years',
                    onChanged: (v) => setState(() => age = v),
                  ),
                ),
                const SizedBox(height: 1000),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final wheel = tester.getRect(find.byType(GnWheelFrame));
      await tester.dragFrom(
        Offset(wheel.left + 8, wheel.center.dy),
        const Offset(0, -80),
      );
      await tester.pumpAndSettle();
      expect(age, 32);
      expect(page.offset, 0);
    });
  });

  group('two columns turned at once', () {
    /// Both first columns by two rows, each crossing its rows in the same
    /// frames as the other.
    Future<void> turnBoth(WidgetTester tester, int first, int second) async {
      final fingers = [
        for (final (pointer, column) in [(11, first), (12, second)])
          await tester.startGesture(
            tester.getCenter(find.byType(GnWheelColumn).at(column)),
            pointer: pointer,
          ),
      ];
      for (final step in [20.0, 40.0]) {
        for (final finger in fingers) {
          await finger.moveBy(Offset(0, -step));
        }
        await tester.pump();
      }
      for (final finger in fingers) {
        await finger.up();
      }
      await tester.pumpAndSettle();
    }

    int row(WidgetTester tester, int column) =>
        (tester
                    .widget<ListWheelScrollView>(
                      find.byType(ListWheelScrollView).at(column),
                    )
                    .controller!
                as FixedExtentScrollController)
            .selectedItem;

    testWidgets('both keep their rows on the time wheel', (tester) async {
      var value = const TimeOfDay(hour: 7, minute: 0);
      await tester.pumpWidget(
        gnHarness(
          StatefulBuilder(
            builder: (context, setState) => GnTimeWheel(
              value: value,
              onChanged: (t) => setState(() => value = t),
            ),
          ),
        ),
      );
      await turnBoth(tester, 0, 1);
      expect(value, TimeOfDay(hour: row(tester, 0), minute: 10));
      expect((row(tester, 0), row(tester, 1)), (9, 2));
    });

    testWidgets('AM and PM keep theirs beside the hour', (tester) async {
      var value = const TimeOfDay(hour: 7, minute: 0);
      await tester.pumpWidget(
        gnHarness(
          use24h: false,
          StatefulBuilder(
            builder: (context, setState) => GnTimeWheel(
              value: value,
              onChanged: (t) => setState(() => value = t),
            ),
          ),
        ),
      );
      await turnBoth(tester, 0, 2);
      expect(value, const TimeOfDay(hour: 21, minute: 0));
      expect((row(tester, 0), row(tester, 2)), (9, 1));
    });

    testWidgets('both keep their rows on the duration wheel', (tester) async {
      var value = const Duration(hours: 7);
      await tester.pumpWidget(
        gnHarness(
          StatefulBuilder(
            builder: (context, setState) => GnDurationWheel(
              value: value,
              min: const Duration(hours: 4),
              max: const Duration(hours: 12),
              onChanged: (d) => setState(() => value = d),
            ),
          ),
        ),
      );
      await turnBoth(tester, 0, 1);
      expect(value, const Duration(hours: 9, minutes: 10));
      expect((row(tester, 0), row(tester, 1)), (5, 2));
    });
  });

  testWidgets('a rebuild with an older value moves nothing while a column '
      'turns, and the wheel shows the value once it rests', (tester) async {
    var held = const TimeOfDay(hour: 7, minute: 0);
    final picked = <TimeOfDay>[];
    late StateSetter rebuild;
    await tester.pumpWidget(
      gnHarness(
        StatefulBuilder(
          builder: (context, setState) {
            rebuild = setState;
            return GnTimeWheel(value: held, onChanged: picked.add);
          },
        ),
      ),
    );
    final finger = await tester.startGesture(
      tester.getCenter(find.byType(GnWheelColumn).at(0)),
    );
    await finger.moveBy(const Offset(0, -20));
    await finger.moveBy(const Offset(0, -20));
    await tester.pump();
    expect(picked.last, const TimeOfDay(hour: 8, minute: 0));
    // Older than the pick, and not even the value it had.
    rebuild(() => held = const TimeOfDay(hour: 7, minute: 30));
    await tester.pump();
    await finger.moveBy(const Offset(0, -40));
    await tester.pump();
    expect(picked.last, const TimeOfDay(hour: 9, minute: 0));

    await finger.up();
    await tester.pumpAndSettle();
    final hours = tester.widget<GnWheelColumn>(
      find.byType(GnWheelColumn).at(0),
    );
    expect(hours.selected, 7);
  });

  testWidgets('the limit line is read out only while shown, and keeps its '
      'room', (tester) async {
    final semantics = tester.ensureSemantics();
    Widget line({required bool shown}) =>
        gnHarness(GnLimitLine('At most 12 h.', shown: shown));
    await tester.pumpWidget(line(shown: false));
    final room = tester.getSize(find.byType(GnLimitLine));
    expect(find.bySemanticsLabel('At most 12 h.'), findsNothing);
    await tester.pumpWidget(line(shown: true));
    expect(tester.getSize(find.byType(GnLimitLine)), room);
    expect(
      tester.getSemantics(find.text('At most 12 h.')),
      isSemantics(label: 'At most 12 h.', isLiveRegion: true),
    );
    semantics.dispose();
  });

  testWidgets('a drag between time columns turns the nearer one', (
    tester,
  ) async {
    TimeOfDay? chosen;
    await tester.pumpWidget(
      gnHarness(
        GnTimeWheel(
          value: const TimeOfDay(hour: 21, minute: 30),
          onChanged: (t) => chosen = t,
        ),
      ),
    );
    final wheel = tester.getRect(find.byType(GnWheelFrame));
    await tester.dragFrom(
      Offset(wheel.right - 8, wheel.center.dy),
      const Offset(0, -40),
    );
    await tester.pumpAndSettle();
    expect(chosen, const TimeOfDay(hour: 21, minute: 35));
  });
}
