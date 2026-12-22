import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:good_night/features/night/presentation/wake_target_sheet.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/_harness.dart';

void main() {
  testWidgets('a wake outside the ones offered stays on the wheel and cannot '
      'be saved', (tester) async {
    int? saved;
    await tester.pumpWidget(
      gnHarness(
        Builder(
          builder: (context) => TextButton(
            onPressed: () async =>
                saved = await pickWakeTarget(context, 11 * 60 + 30),
            child: const Text('Open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    final height = tester.getSize(find.byType(GnBottomSheet)).height;

    await turnWheel(tester, 0, 1);
    expect(
      tester.widget<GnTimeWheel>(find.byType(GnTimeWheel)).value,
      const TimeOfDay(hour: 12, minute: 30),
    );
    final line = tester.widget<GnLimitLine>(find.byType(GnLimitLine));
    expect(line.shown, isTrue);
    expect(line.message, 'The wake time must be between 04:00 and 12:00.');
    expect(tester.getSize(find.byType(GnBottomSheet)).height, height);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.byType(GnBottomSheet), findsOneWidget);

    // Noon is the latest offered.
    await turnWheel(tester, 1, -6);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(saved, 12 * 60);
  });

  testWidgets('minutes flung while the hour still turns leave the hour where '
      'it goes', (tester) async {
    int hourRow() =>
        (tester
                    .widget<ListWheelScrollView>(
                      find.byType(ListWheelScrollView).first,
                    )
                    .controller!
                as FixedExtentScrollController)
            .selectedItem;

    for (var gap = 3; gap <= 30; gap += 3) {
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(
        gnHarness(
          Builder(
            builder: (context) => TextButton(
              onPressed: () => pickWakeTarget(context, 5 * 60),
              child: const Text('Open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      Future<void> frame() => tester.pump(const Duration(milliseconds: 16));
      await tester.fling(
        find.byType(GnWheelColumn).at(0),
        const Offset(0, -80),
        1300,
      );
      for (var i = 0; i < gap; i++) {
        await frame();
      }
      await tester.fling(
        find.byType(GnWheelColumn).at(1),
        const Offset(0, -80),
        3000,
      );
      var furthest = hourRow();
      for (var i = 0; i < 150; i++) {
        await frame();
        if (hourRow() > furthest) furthest = hourRow();
      }
      await tester.pumpAndSettle();
      expect(
        hourRow(),
        furthest,
        reason: 'the minutes flung after $gap frames',
      );
      expect(
        tester.widget<GnTimeWheel>(find.byType(GnTimeWheel)).value.hour,
        furthest % 24,
      );
    }
  });
}
