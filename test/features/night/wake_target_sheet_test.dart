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

    Future<void> turn(int column, int rows) async {
      // The sheet competes for the drag, so its slop is lost to the wheel.
      await tester.drag(
        find.byType(GnWheelColumn).at(column),
        Offset(0, -40.0 * rows - kDragSlopDefault * rows.sign),
      );
      await tester.pumpAndSettle();
    }

    await turn(0, 1);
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
    await turn(1, -6);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(saved, 12 * 60);
  });
}
