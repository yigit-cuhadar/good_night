import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/scene/replay_sky.dart';
import 'package:good_night/core/scene/scene_moon.dart';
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

    testWidgets('ticks a selection haptic at each stop a drag crosses', (
      tester,
    ) async {
      final ticks = <Object?>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'HapticFeedback.vibrate') {
            ticks.add(call.arguments);
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      final values = <int>[];
      var value = MoodSlider.start;
      await tester.pumpWidget(
        gnHarness(
          StatefulBuilder(
            builder: (context, setState) => MoodSlider(
              value: value,
              onChanged: (v) => setState(() => values.add(value = v)),
            ),
          ),
        ),
      );
      final rect = tester.getRect(find.byType(GestureDetector).last);
      final gesture = await tester.startGesture(rect.center);
      // Past the touch slop, still on Okay: the drag starts.
      await gesture.moveBy(const Offset(-24, 0));
      await tester.pump();
      // Through each stop, the pill's round ends 20 in from its sides.
      for (final stop in [1, 0, 1, 2, 3, 4]) {
        final x = rect.left + 20 + (rect.width - 40) * stop / 4;
        await gesture.moveTo(Offset(x, rect.center.dy));
        await tester.pump();
      }
      await gesture.up();
      await tester.pump();
      expect(values, [2, 1, 2, 3, 4, 5]);
      expect(ticks, List.filled(6, 'HapticFeedbackType.selectionClick'));
      expect(find.text('Great'), findsNWidgets(2));
    });

    testWidgets('ticks once when two moves land on a stop in one frame', (
      tester,
    ) async {
      final ticks = <Object?>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'HapticFeedback.vibrate') {
            ticks.add(call.arguments);
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      final values = <int>[];
      var value = MoodSlider.start;
      await tester.pumpWidget(
        gnHarness(
          StatefulBuilder(
            builder: (context, setState) => MoodSlider(
              value: value,
              onChanged: (v) => setState(() => values.add(value = v)),
            ),
          ),
        ),
      );
      final rect = tester.getRect(find.byType(GestureDetector).last);
      final gesture = await tester.startGesture(rect.center);
      await gesture.moveBy(const Offset(-24, 0));
      await tester.pump();
      // Two moves onto Poor before the slider rebuilds.
      final poor = rect.left + 20 + (rect.width - 40) / 4;
      await gesture.moveTo(Offset(poor + 2, rect.center.dy));
      await gesture.moveTo(Offset(poor - 2, rect.center.dy));
      await tester.pump();
      await gesture.up();
      expect(values, [2]);
      expect(ticks, ['HapticFeedbackType.selectionClick']);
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
              moon: const SceneMoon(lit: .12, litOnRight: true),
              segments: const [
                SleepSegment(SleepStage.light, Duration(hours: 7)),
              ],
              sounds: const [
                ReplaySound(
                  GnSound.snoring,
                  Duration(minutes: 180),
                  Duration(minutes: 12),
                ),
                ReplaySound(
                  GnSound.talking,
                  Duration(minutes: 100),
                  Duration(seconds: 20),
                ),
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

    testWidgets('each sound pops up as its chip at its time', (tester) async {
      await pump(tester);
      Finder chip(GnIconData icon) =>
          find.byWidgetPredicate((w) => w is GnIcon && w.icon == icon);
      await tester.pump(const Duration(milliseconds: 1800));
      expect(chip(GnIcons.talking), findsOneWidget);
      expect(chip(GnIcons.snoring), findsNothing);
      await tester.pump(const Duration(milliseconds: 1000));
      expect(chip(GnIcons.snoring), findsNothing);
      await tester.pump(const Duration(milliseconds: 200));
      expect(chip(GnIcons.snoring), findsOneWidget);
      expect(find.byType(GnIcon), findsNWidgets(2));
    });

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
