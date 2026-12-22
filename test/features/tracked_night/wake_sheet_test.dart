import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:good_night/features/alarm/domain/alarm_plan.dart';
import 'package:good_night/features/tracked_night/presentation/wake_sheet.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/_harness.dart';

void main() {
  // At 21:30 the 14 hours end at 11:30.
  late DateTime now;
  int? saved;
  setUp(() {
    now = DateTime(2026, 12, 6, 21, 30);
    saved = null;
  });

  Future<void> open(
    WidgetTester tester, {
    int wake = 7 * 60,
    bool use24h = true,
  }) async {
    await tester.pumpWidget(
      gnHarness(
        use24h: use24h,
        Builder(
          builder: (context) => TextButton(
            onPressed: () async => saved = await pickNightWake(
              context,
              wake: wake,
              rings: (wake) => ringsInNight(AlarmPlan(wake: wake).at(now), now),
              latestWake: (step) => latestWakeInNight(now, step),
            ),
            child: const Text('Open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
  }

  TimeOfDay shown(WidgetTester tester) =>
      tester.widget<GnTimeWheel>(find.byType(GnTimeWheel)).value;
  String? line(WidgetTester tester) {
    final line = tester.widget<GnLimitLine>(find.byType(GnLimitLine));
    return line.shown ? line.message : null;
  }

  bool saves(WidgetTester tester) =>
      tester
          .widget<GnButton>(find.widgetWithText(GnButton, 'Save'))
          .onPressed !=
      null;

  testWidgets('an hour turned past the limit stays, and the minutes can '
      'bring the time back in reach', (tester) async {
    await open(tester, wake: 10 * 60 + 45);
    final height = tester.getSize(find.byType(GnBottomSheet)).height;
    expect(line(tester), isNull);

    await turnWheel(tester, 0, 1);
    expect(shown(tester), const TimeOfDay(hour: 11, minute: 45));
    expect(
      line(tester),
      'Can ring at most 14 hours after you start. '
      'The latest time now is 11:30.',
    );
    expect(saves(tester), isFalse);
    expect(tester.getSize(find.byType(GnBottomSheet)).height, height);

    // Exactly 14 hours.
    await turnWheel(tester, 1, -3);
    expect(shown(tester), const TimeOfDay(hour: 11, minute: 30));
    expect(line(tester), isNull);
    expect(tester.getSize(find.byType(GnBottomSheet)).height, height);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(saved, 11 * 60 + 30);
  });

  testWidgets('the 12-hour clock names and judges AM and PM', (tester) async {
    await open(tester, use24h: false);
    await turnWheel(tester, 2, 1);
    expect(shown(tester), const TimeOfDay(hour: 19, minute: 0));
    expect(line(tester), endsWith('The latest time now is 11:30 AM.'));
    await turnWheel(tester, 0, 1);
    expect(shown(tester), const TimeOfDay(hour: 20, minute: 0));
    await turnWheel(tester, 2, -1);
    expect(shown(tester), const TimeOfDay(hour: 8, minute: 0));
    expect(line(tester), isNull);
  });

  testWidgets('follows the clock while open', (tester) async {
    await open(tester, wake: 11 * 60 + 35);
    expect(saves(tester), isFalse);
    now = DateTime(2026, 12, 6, 21, 35);
    await tester.pump(const Duration(minutes: 1));
    expect(line(tester), isNull);
    expect(saves(tester), isTrue);
  });

  testWidgets('Save does not take a time that has just gone out of reach', (
    tester,
  ) async {
    await open(tester, wake: 21 * 60 + 31);
    expect(saves(tester), isTrue);
    // 21:31 is now tomorrow evening's.
    now = DateTime(2026, 12, 6, 21, 31);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.byType(GnBottomSheet), findsOneWidget);
    expect(saved, isNull);
    expect(line(tester), isNotNull);
    expect(saves(tester), isFalse);
  });

  testWidgets('12:30 AM turned to PM rings at 12:30 the next day', (
    tester,
  ) async {
    now = DateTime(2026, 12, 6, 23);
    await open(tester, wake: 30, use24h: false);
    await turnWheel(tester, 2, 1);
    expect(line(tester), isNull);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(saved, 12 * 60 + 30);
    expect(AlarmPlan(wake: saved!).at(now), DateTime(2026, 12, 7, 12, 30));
  });
}
