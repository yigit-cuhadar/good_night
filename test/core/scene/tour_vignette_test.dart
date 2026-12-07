import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/scene/replay_sky.dart';
import 'package:good_night/core/scene/tour_vignette.dart';

import '../widgets/_harness.dart';

void main() {
  testWidgets('the replay plays, the report rests, and it plays again', (
    tester,
  ) async {
    await tester.pumpWidget(gnHarness(const TourVignette(), width: 195));
    expect(find.byType(ReplaySky), findsOneWidget);
    await tester.pump(ReplaySky.length + const Duration(milliseconds: 100));
    expect(find.byType(ReplaySky), findsNothing);
    await tester.pump(TourVignette.rest);
    expect(find.byType(ReplaySky), findsOneWidget);
    // The second replay glides into the same report.
    await tester.pump(const Duration(milliseconds: 7700));
    await tester.pump(const Duration(milliseconds: 400));
    expect(tester.takeException(), isNull);
    expect(find.byType(ReplaySky), findsOneWidget);
    expect(find.text('07:08'), findsOneWidget);
  });

  testWidgets('a tap does nothing to it', (tester) async {
    await tester.pumpWidget(gnHarness(const TourVignette(), width: 195));
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.byType(TourVignette), warnIfMissed: false);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(ReplaySky), findsOneWidget);
  });
}
