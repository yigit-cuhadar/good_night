import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:good_night/features/alarm/domain/alarm_plan.dart';
import 'package:good_night/features/tracked_night/presentation/alarm_card.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/_harness.dart';

void main() {
  // Night setup stretches its cards over the page inside an
  // IntrinsicHeight, which asks every card how tall it is.
  testWidgets('with the alarm on, the card tells Night setup\'s column its '
      'whole height', (tester) async {
    Widget card(Duration? window) => AlarmCard(
      alarm: AlarmPlan(wake: 7 * 60, window: window),
      tooLate: false,
      notificationsOff: false,
      onTurnOnNotifications: () {},
      onOn: (_) {},
      onWake: (_) {},
      rings: (_) => true,
      latestWake: (_) => 0,
      onWindow: (_) {},
    );
    await loadNunito(tester);
    for (final window in [null, const Duration(minutes: 20)]) {
      await tester.pumpWidget(
        gnHarness(
          SingleChildScrollView(
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  card(window),
                  const Spacer(),
                  const SizedBox(height: 50, child: Placeholder()),
                ],
              ),
            ),
          ),
          width: 402 - 2 * GnSpace.gutter,
        ),
      );
      expect(tester.takeException(), isNull);
      final intrinsic = tester.getSize(find.byType(IntrinsicHeight)).height;

      // The same card laid out on its own is as tall.
      await tester.pumpWidget(
        gnHarness(
          SingleChildScrollView(child: card(window)),
          width: 402 - 2 * GnSpace.gutter,
        ),
      );
      expect(find.byType(GnChipRow), findsOneWidget);
      expect(intrinsic, tester.getSize(find.byType(AlarmCard)).height + 50);
    }
  });
}
