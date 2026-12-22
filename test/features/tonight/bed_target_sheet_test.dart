import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:good_night/features/tonight/presentation/bed_target_sheet.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/_harness.dart';

void main() {
  int? saved;
  setUp(() => saved = null);

  /// For a wake at 07:00 and 30 minutes: 18:30 to 02:30.
  Future<void> open(WidgetTester tester, int bed, {bool use24h = true}) async {
    await tester.pumpWidget(
      gnHarness(
        use24h: use24h,
        Builder(
          builder: (context) => TextButton(
            onPressed: () async => saved = await pickBedTarget(
              context,
              bed,
              wake: 7 * 60,
              window: const Duration(minutes: 30),
            ),
            child: const Text('Open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
  }

  GnLimitLine line(WidgetTester tester) =>
      tester.widget<GnLimitLine>(find.byType(GnLimitLine));
  Future<void> save(WidgetTester tester) async {
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
  }

  testWidgets('a bed too late across midnight stays on the wheel and cannot '
      'be saved', (tester) async {
    await open(tester, 23 * 60 + 45);
    final height = tester.getSize(find.byType(GnBottomSheet)).height;
    expect(line(tester).shown, isFalse);

    await turnWheel(tester, 0, 3);
    expect(
      tester.widget<GnTimeWheel>(find.byType(GnTimeWheel)).value,
      const TimeOfDay(hour: 2, minute: 45),
    );
    expect(line(tester).shown, isTrue);
    expect(
      line(tester).message,
      'The bed time must be between 18:30 and 02:30.',
    );
    expect(tester.getSize(find.byType(GnBottomSheet)).height, height);
    await save(tester);
    expect(find.byType(GnBottomSheet), findsOneWidget);

    await turnWheel(tester, 1, -3);
    expect(line(tester).shown, isFalse);
    await save(tester);
    expect(saved, 2 * 60 + 30);
  });

  testWidgets('a bed too early cannot be saved, on the 12-hour clock', (
    tester,
  ) async {
    await open(tester, 19 * 60 + 30, use24h: false);
    await turnWheel(tester, 0, -2);
    expect(line(tester).shown, isTrue);
    expect(
      line(tester).message,
      'The bed time must be between 6:30 PM and 2:30 AM.',
    );
    await turnWheel(tester, 0, 1);
    await save(tester);
    expect(saved, 18 * 60 + 30);
  });

  testWidgets('12:30 AM is reached from 11:30 PM by the hour, then AM', (
    tester,
  ) async {
    await open(tester, 23 * 60 + 30, use24h: false);
    await turnWheel(tester, 0, 1);
    expect(line(tester).shown, isTrue);
    await turnWheel(tester, 2, -1);
    expect(
      tester.widget<GnTimeWheel>(find.byType(GnTimeWheel)).value,
      const TimeOfDay(hour: 0, minute: 30),
    );
    expect(line(tester).shown, isFalse);
    await save(tester);
    expect(saved, 30);
  });
}
