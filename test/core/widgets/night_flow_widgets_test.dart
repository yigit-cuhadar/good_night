import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/scene/replay_sky.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '_harness.dart';

void main() {
  group('GnHoldButton', () {
    late AnimationController progress;

    Future<int Function()> pump(WidgetTester tester) async {
      var completed = 0;
      progress = AnimationController(
        vsync: tester,
        duration: const Duration(seconds: 2),
      );
      addTearDown(progress.dispose);
      await tester.pumpWidget(
        gnHarness(
          GnHoldButton(progress: progress, onComplete: () => completed++),
        ),
      );
      return () => completed;
    }

    testWidgets('a full hold completes it once', (tester) async {
      final completed = await pump(tester);
      final gesture = await tester.startGesture(
        tester.getCenter(find.byType(GnHoldButton)),
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Keep holding…'), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 1100));
      await gesture.up();
      await tester.pump();
      expect(completed(), 1);
      expect(progress.value, 1);
      expect(find.text('Good morning'), findsOneWidget);
    });

    testWidgets('letting go early drains it back', (tester) async {
      final completed = await pump(tester);
      final gesture = await tester.startGesture(
        tester.getCenter(find.byType(GnHoldButton)),
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await gesture.up();
      await tester.pumpAndSettle();
      expect(progress.value, 0);
      expect(completed(), 0);
      expect(find.text('Hold to end night'), findsOneWidget);
    });

    testWidgets('a tap does nothing', (tester) async {
      final completed = await pump(tester);
      await tester.tap(find.byType(GnHoldButton));
      await tester.pumpAndSettle();
      expect((progress.value, completed()), (0, 0));
    });
  });

  group('MoodSlider', () {
    testWidgets('lays out where its height is measured first', (tester) async {
      await tester.pumpWidget(
        gnHarness(
          IntrinsicHeight(
            child: MoodSlider(value: MoodSlider.start, onChanged: (_) {}),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Okay'), findsOneWidget);
    });

    testWidgets('a tap jumps to the nearest stop, a drag snaps', (
      tester,
    ) async {
      var value = MoodSlider.start;
      await tester.pumpWidget(
        gnHarness(
          StatefulBuilder(
            builder: (context, setState) => MoodSlider(
              value: value,
              onChanged: (v) => setState(() => value = v),
            ),
          ),
        ),
      );
      expect(find.text('Okay'), findsOneWidget);
      final track = find.byType(GestureDetector).last;
      final rect = tester.getRect(track);
      await tester.tapAt(Offset(rect.right - 2, rect.center.dy));
      await tester.pump();
      expect(value, 5);
      expect(find.text('Great'), findsNWidgets(2));
      await tester.dragFrom(
        Offset(rect.right - 2, rect.center.dy),
        Offset(-rect.width * .7, 0),
      );
      await tester.pump();
      expect(value, 2);
      expect(find.text('Poor'), findsOneWidget);
    });
  });

  group('ReplaySky', () {
    Future<List<String>> pump(WidgetTester tester) async {
      final done = <String>[];
      await tester.pumpWidget(
        gnHarness(
          SizedBox(
            height: 844,
            child: ReplaySky(
              title: 'Friday night',
              bed: DateTime.utc(2026, 12, 4, 23, 40),
              wake: DateTime.utc(2026, 12, 5, 7, 5),
              segments: const [
                SleepSegment(SleepStage.light, Duration(hours: 7)),
              ],
              score: 82,
              ringKey: GlobalKey(),
              chartKey: GlobalKey(),
              onDone: () => done.add('done'),
              child: const Text('report'),
            ),
          ),
          width: 390,
        ),
      );
      return done;
    }

    testWidgets('plays to its end once', (tester) async {
      final done = await pump(tester);
      expect(find.text('23:40'), findsWidgets);
      await tester.pump(const Duration(seconds: 5));
      expect(done, isEmpty);
      await tester.pump(const Duration(seconds: 4));
      await tester.pump(const Duration(seconds: 1));
      expect(done, ['done']);
    });

    testWidgets('a tap skips it', (tester) async {
      final done = await pump(tester);
      await tester.pump(const Duration(seconds: 1));
      await tester.tap(find.byType(ReplaySky));
      await tester.pump(const Duration(seconds: 9));
      expect(done, ['done']);
    });
  });
}
