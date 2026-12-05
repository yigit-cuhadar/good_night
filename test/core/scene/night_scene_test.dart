import 'package:flutter/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/scene/night_scene.dart';
import 'package:material_ui/material_ui.dart';

Widget _host(Widget child, {bool tickers = true}) => Directionality(
  textDirection: TextDirection.ltr,
  child: TickerMode(
    enabled: tickers,
    child: Center(child: SizedBox(width: 390, height: 600, child: child)),
  ),
);

void main() {
  for (final phase in ScenePhase.values) {
    testWidgets('draws $phase and fills its box', (tester) async {
      await tester.pumpWidget(_host(NightScene(phase: phase)));
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull);
      expect(tester.getSize(find.byType(NightScene)), const Size(390, 600));
    });
  }

  testWidgets('crossfades to the next phase and settles', (tester) async {
    await tester.pumpWidget(_host(const NightScene(phase: ScenePhase.dusk)));
    await tester.pumpWidget(_host(const NightScene(phase: ScenePhase.night)));
    expect(find.byType(FadeTransition), findsWidgets);
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 2));
    expect(tester.takeException(), isNull);
  });

  testWidgets('animates, and stops when TickerMode is off', (tester) async {
    await tester.pumpWidget(_host(const NightScene(phase: ScenePhase.night)));
    expect(SchedulerBinding.instance.transientCallbackCount, greaterThan(0));
    await tester.pumpWidget(
      _host(const NightScene(phase: ScenePhase.night), tickers: false),
    );
    await tester.pump();
    expect(tester.binding.hasScheduledFrame, isFalse);
  });
}
