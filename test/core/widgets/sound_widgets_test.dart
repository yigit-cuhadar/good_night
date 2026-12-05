import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '_harness.dart';

void main() {
  group('GnClipSheet', () {
    Future<List<String>> pump(
      WidgetTester tester, {
      bool playing = false,
      bool first = false,
    }) async {
      final taps = <String>[];
      await tester.pumpWidget(
        gnHarness(
          GnClipSheet(
            sound: GnSound.snoring,
            title: 'Snoring',
            subtitle: '02:40 · 3 of 20',
            levels: const [],
            position: const Duration(seconds: 4),
            length: const Duration(seconds: 72),
            playing: playing,
            onPlayPause: () => taps.add('play'),
            onPrevious: first ? null : () => taps.add('previous'),
            onNext: () => taps.add('next'),
            onDelete: () => taps.add('delete'),
            onClose: () => taps.add('close'),
          ),
          width: 390,
        ),
      );
      return taps;
    }

    testWidgets('each control calls its own callback', (tester) async {
      final taps = await pump(tester);
      expect(find.text('0:04'), findsOneWidget);
      expect(find.text('1:12'), findsOneWidget);
      await tester.tap(find.bySemanticsLabel('Play'));
      await tester.tap(find.bySemanticsLabel('Previous clip'));
      await tester.tap(find.bySemanticsLabel('Next clip'));
      await tester.tap(find.text('Delete'));
      expect(taps, ['play', 'previous', 'next', 'delete']);
    });

    testWidgets('playing shows Pause; the first clip has no previous', (
      tester,
    ) async {
      final taps = await pump(tester, playing: true, first: true);
      expect(find.bySemanticsLabel('Play'), findsNothing);
      await tester.tap(find.bySemanticsLabel('Pause'));
      await tester.tap(find.bySemanticsLabel('Previous clip'));
      expect(taps, ['play']);
    });
  });

  testWidgets('GnSoundLane names its sounds, or none', (tester) async {
    Future<void> pump(List<GnSoundMark> marks) => tester.pumpWidget(
      gnHarness(
        GnSoundLane(
          marks: marks,
          start: const TimeOfDay(hour: 23, minute: 0),
          length: const Duration(hours: 8),
        ),
      ),
    );
    await pump(const []);
    expect(find.bySemanticsLabel('Sounds: none'), findsOneWidget);
    await pump(const [
      GnSoundMark(GnSound.cough, .2),
      GnSoundMark(GnSound.noise, .9),
    ]);
    expect(
      find.bySemanticsLabel('Sounds: 2 through the night'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
