import 'package:flutter/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/mascot/puff.dart';
import 'package:material_ui/material_ui.dart';

Widget _host(Widget child, {bool reduced = false, bool tickers = true}) =>
    MediaQuery(
      // iOS's Reduce Motion; the scene's tests use `disableAnimations`.
      data: MediaQueryData(reduceMotion: reduced),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: TickerMode(
          enabled: tickers,
          child: Center(child: child),
        ),
      ),
    );

void main() {
  for (final state in PuffState.values) {
    testWidgets('draws $state with its label', (tester) async {
      await tester.pumpWidget(_host(Puff(state: state, size: 150)));
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull);
      expect(find.bySemanticsLabel('Puff, ${state.name}'), findsOneWidget);
      expect(tester.getSize(find.byType(Puff)), const Size(150, 150));
    });
  }

  testWidgets('Reduce Motion runs no ticker, also across a state change', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(const Puff(state: PuffState.asleep, size: 100), reduced: true),
    );
    expect(SchedulerBinding.instance.transientCallbackCount, 0);
    await tester.pumpWidget(
      _host(const Puff(state: PuffState.happy, size: 100), reduced: true),
    );
    expect(SchedulerBinding.instance.transientCallbackCount, 0);
    expect(tester.binding.hasScheduledFrame, isFalse);
  });

  testWidgets('breathes and blends with motion on', (tester) async {
    await tester.pumpWidget(
      _host(const Puff(state: PuffState.idle, size: 100)),
    );
    expect(SchedulerBinding.instance.transientCallbackCount, greaterThan(0));
    await tester.pumpWidget(
      _host(const Puff(state: PuffState.concerned, size: 100)),
    );
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull);
  });

  testWidgets('TickerMode off stops the animation', (tester) async {
    await tester.pumpWidget(
      _host(const Puff(state: PuffState.idle, size: 100), tickers: false),
    );
    expect(tester.binding.hasScheduledFrame, isFalse);
  });
}
