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
