import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_haptics/forge_haptics.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '_harness.dart';

typedef G = SoundOrbsGeometry;

void main() {
  test('a ring orb grows with its volume, 40 to 76', () {
    expect(G.orbSize(.1), 40);
    expect(G.orbSize(1), 76);
  });

  test('one orb sits in the middle, more stand around it', () {
    expect(G.ringAt(0, 1), G.ringCenter);
    expect(G.ringAt(0, 3), G.ringCenter + const Offset(0, -G.ringSpread));
    for (var i = 0; i < 6; i++) {
      expect(G.inRing(G.ringAt(i, 6)), isTrue);
    }
  });

  test('a doubled or halved pinch covers the whole range', () {
    expect(SoundOrbs.pinchVolume(.5, 1), .5);
    expect(SoundOrbs.pinchVolume(.1, 2), 1);
    expect(SoundOrbs.pinchVolume(1, .5), .1);
    expect(SoundOrbs.pinchVolume(.3, 1.5), closeTo(.3 + .95 * .585, .001));
    expect(
      SoundOrbs.pinchVolume(.5, 1.25) - .5,
      closeTo(.5 - SoundOrbs.pinchVolume(.5, 1 / 1.25), 1e-9),
    );
  });

  test('each orb floats on its own beat', () {
    expect(G.floatAt(0, 0), Offset.zero);
    expect(G.floatAt(0, .5), const Offset(4, -10));
    expect(G.floatAt(1, 0), isNot(Offset.zero));
  });

  group('gestures', () {
    late List<String> calls;
    late FakeHapticPlayer haptics;
    String? selected;

    Future<Offset> pump(
      WidgetTester tester, {
      String? select,
      Size? box,
    }) async {
      calls = [];
      selected = select;
      haptics = FakeHapticPlayer();
      await tester.binding.setSurfaceSize(const Size(400, 700));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(
        gnHarness(
          SizedBox(
            height: box?.height,
            child: StatefulBuilder(
              builder: (context, setState) => SoundOrbs(
                ring: const [
                  SoundOrb(
                    id: 'pad',
                    label: 'Ambient pad',
                    icon: GnIcons.pad,
                    volume: .5,
                  ),
                  SoundOrb(
                    id: 'rain',
                    label: 'Light rain',
                    icon: GnIcons.rain,
                    volume: .5,
                  ),
                ],
                floating: const [
                  SoundOrb(id: 'owl', label: 'Owl', icon: GnIcons.owl),
                ],
                addedVolume: .5,
                onAdd: (id) => calls.add('add $id'),
                onRemove: (id) => calls.add('remove $id'),
                onVolume: (id, v) =>
                    calls.add('volume $id ${v.toStringAsFixed(2)}'),
                selected: selected,
                onSelect: (id) => setState(() {
                  calls.add('select $id');
                  selected = id;
                }),
                onAllSounds: () => calls.add('all sounds'),
              ),
            ),
          ),
          width: box?.width ?? 390,
          haptics: haptics,
        ),
      );
      return tester.getTopLeft(find.byType(SoundOrbs));
    }

    testWidgets('a floating orb dragged into the ring is added', (
      tester,
    ) async {
      final origin = await pump(tester);
      final slot = G.slots.first.at;
      await tester.dragFrom(origin + slot, G.ringCenter - slot);
      await tester.pump(SoundOrbs.settle);
      expect(calls, ['add owl']);
      expect(haptics.played, isNotEmpty);
    });

    testWidgets('All sounds opens the library on a tap', (tester) async {
      await pump(tester);
      await tester.tap(find.text('All sounds'));
      expect(calls, ['all sounds']);
    });

    testWidgets('dropped outside the ring, nothing changes', (tester) async {
      final origin = await pump(tester);
      await tester.dragFrom(origin + G.slots.first.at, const Offset(20, 0));
      await tester.pump(SoundOrbs.settle);
      expect(calls, isEmpty);
    });

    testWidgets('a ring orb dragged out of the ring is removed', (
      tester,
    ) async {
      final origin = await pump(tester);
      await tester.dragFrom(origin + G.ringAt(0, 2), const Offset(0, -180));
      await tester.pump(SoundOrbs.settle);
      expect(calls, ['remove pad']);
    });

    testWidgets('a ring orb moved within the ring stays', (tester) async {
      final origin = await pump(tester);
      await tester.dragFrom(origin + G.ringAt(0, 2), const Offset(0, 40));
      await tester.pump(SoundOrbs.settle);
      expect(calls, isEmpty);
    });

    testWidgets('a tap selects a ring orb, again or on empty space clears', (
      tester,
    ) async {
      final origin = await pump(tester);
      await tester.tapAt(origin + G.ringAt(0, 2));
      await tester.pump();
      await tester.tapAt(origin + G.ringAt(1, 2));
      await tester.pump();
      await tester.tapAt(origin + G.ringAt(1, 2));
      await tester.pump();
      await tester.tapAt(origin + G.ringAt(0, 2));
      await tester.pump();
      await tester.tapAt(origin + const Offset(20, 300));
      await tester.pump();
      expect(calls, [
        'select pad',
        'select rain',
        'select null',
        'select pad',
        'select null',
      ]);
    });

    testWidgets('a swipe over empty space keeps the selection', (tester) async {
      final origin = await pump(tester, select: 'pad');
      await tester.dragFrom(
        origin + const Offset(20, 300),
        const Offset(0, 60),
      );
      await tester.pump(SoundOrbs.settle);
      expect(calls, isEmpty);
    });

    testWidgets('in a smaller box, taps land on the scaled orbs', (
      tester,
    ) async {
      final origin = await pump(tester, box: const Size(390, 290));
      // Scaled to a half, centred: the canvas starts 97.5 px in.
      await tester.tapAt(origin + const Offset(97.5, 0) + G.ringAt(1, 2) / 2);
      await tester.pump();
      expect(calls, ['select rain']);
    });

    testWidgets('a pinch beside the scaled canvas still sets a volume', (
      tester,
    ) async {
      final origin = await pump(tester, box: const Size(390, 290));
      final at = origin + const Offset(40, 200);
      final one = await tester.startGesture(
        at - const Offset(10, 0),
        pointer: 21,
      );
      final two = await tester.startGesture(
        at + const Offset(10, 0),
        pointer: 22,
      );
      await tester.pump();
      for (var i = 1; i <= 5; i++) {
        await one.moveBy(const Offset(-4, 0));
        await two.moveBy(const Offset(4, 0));
        await tester.pump();
      }
      await one.up();
      await two.up();
      await tester.pump(SoundOrbs.settle);
      // The nearest ring orb to the fingers is the lower one, rain.
      expect(calls, isNotEmpty);
      expect(calls.every((c) => c.startsWith('volume rain')), isTrue);
    });

    testWidgets('a tap on a floating orb selects nothing', (tester) async {
      final origin = await pump(tester);
      await tester.tapAt(origin + G.slots.first.at);
      await tester.pump();
      expect(calls, isEmpty);
    });

    testWidgets('a pinch sets the selected orb, wherever it is', (
      tester,
    ) async {
      final origin = await pump(tester, select: 'pad');
      final at = origin + G.ringAt(1, 2);
      final one = await tester.startGesture(
        at - const Offset(10, 0),
        pointer: 11,
      );
      final two = await tester.startGesture(
        at + const Offset(10, 0),
        pointer: 12,
      );
      await tester.pump();
      for (var i = 1; i <= 4; i++) {
        await one.moveBy(const Offset(2, 0));
        await two.moveBy(const Offset(-2, 0));
        await tester.pump();
      }
      await one.up();
      await two.up();
      await tester.pump(SoundOrbs.settle);
      expect(calls, isNotEmpty);
      expect(calls.every((c) => c.startsWith('volume pad')), isTrue);
      expect(calls.last, 'volume pad 0.10');
    });

    testWidgets('pinching apart raises the nearest ring orb, to full', (
      tester,
    ) async {
      final origin = await pump(tester);
      final at = origin + G.ringAt(1, 2);
      final one = await tester.startGesture(
        at - const Offset(10, 0),
        pointer: 1,
        kind: PointerDeviceKind.touch,
      );
      final two = await tester.startGesture(
        at + const Offset(10, 0),
        pointer: 2,
        kind: PointerDeviceKind.touch,
      );
      await tester.pump();
      for (var i = 1; i <= 10; i++) {
        await one.moveBy(const Offset(-4, 0));
        await two.moveBy(const Offset(4, 0));
        await tester.pump();
      }
      await one.up();
      await two.up();
      await tester.pump(SoundOrbs.settle);
      expect(calls, isNotEmpty);
      expect(calls.every((c) => c.startsWith('volume rain')), isTrue);
      expect(calls.last, 'volume rain 1.00');
    });
  });

  group('level bar', () {
    testWidgets('shows the percentage; a tap or drag sets the volume', (
      tester,
    ) async {
      final volumes = <double>[];
      await tester.pumpWidget(
        gnHarness(
          SoundLevelBar(
            orb: const SoundOrb(
              id: 'fire',
              label: 'Fireplace',
              icon: GnIcons.fire,
              volume: .6,
            ),
            onChanged: volumes.add,
            onFrequency: (_) {},
          ),
          width: 366,
        ),
      );
      expect(find.text('60%'), findsOneWidget);
      expect(find.text('How often'), findsNothing);
      expect(find.text('Fireplace'), findsOneWidget);
      final track = find.descendant(
        of: find.byType(SoundLevelBar),
        matching: find.byType(LayoutBuilder),
      );
      final box = tester.getRect(track);
      await tester.tapAt(box.centerRight - const Offset(1, 0));
      await tester.dragFrom(box.center, Offset(-box.width, 0));
      expect(volumes.first, 1);
      expect(volumes.last, .1);
    });

    testWidgets("a scatter sound's second row sets how often it plays", (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      final frequencies = <int>[];
      await tester.pumpWidget(
        gnHarness(
          SoundLevelBar(
            orb: const SoundOrb(
              id: 'owl',
              label: 'Owl',
              icon: GnIcons.owl,
              volume: .4,
              frequency: 3,
            ),
            onChanged: (_) {},
            onFrequency: frequencies.add,
          ),
          width: 366,
        ),
      );
      expect(
        tester.getSize(find.byType(SoundLevelBar)).height,
        SoundLevelBar.tallHeight,
      );
      expect(find.text('How often'), findsOneWidget);
      expect(
        tester.getSemantics(find.text('3')),
        matchesSemantics(
          label: 'How often, 3 of 5',
          isButton: true,
          isSelected: true,
          hasSelectedState: true,
          hasEnabledState: true,
          isEnabled: true,
          hasTapAction: true,
        ),
      );
      await tester.tap(find.text('5'));
      await tester.tap(find.text('1'));
      expect(frequencies, [5, 1]);
      semantics.dispose();
    });
  });
}
