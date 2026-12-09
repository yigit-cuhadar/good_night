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

  test('each orb floats on its own beat', () {
    expect(G.floatAt(0, 0), Offset.zero);
    expect(G.floatAt(0, .5), const Offset(4, -10));
    expect(G.floatAt(1, 0), isNot(Offset.zero));
  });

  group('gestures', () {
    late List<String> calls;
    late FakeHapticPlayer haptics;

    Future<Offset> pump(WidgetTester tester) async {
      calls = [];
      haptics = FakeHapticPlayer();
      await tester.binding.setSurfaceSize(const Size(400, 700));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(
        gnHarness(
          SoundOrbs(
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
            onAllSounds: () => calls.add('all sounds'),
          ),
          width: 390,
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
}
