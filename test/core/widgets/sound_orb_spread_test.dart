import 'dart:convert';
import 'dart:io';

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '_harness.dart';

typedef G = SoundOrbsGeometry;

final Map<String, dynamic> _catalog = jsonDecode(
  File('content/sounds.json').readAsStringSync(),
) as Map<String, dynamic>;

final _layers = {
  for (final layer in _catalog['layers'] as List)
    layer['id'] as String: layer as Map<String, dynamic>,
};

Map<String, dynamic> _theme(String id) =>
    (_catalog['themes'] as List).firstWhere((t) => t['id'] == id)
        as Map<String, dynamic>;

String _name(String layer, String language) => language == 'en'
    ? _layers[layer]!['name'] as String
    : (_layers[layer]!['l10n'] as Map)[language] as String;

/// [theme]'s mix at the catalog's volumes with its inactive sounds floating
/// around it, named in [language], as the Sounds tab opens it.
Future<void> _pump(
  WidgetTester tester,
  Map<String, dynamic> theme,
  String language,
) async {
  await loadNunito(tester);
  await tester.binding.setSurfaceSize(const Size(390, 700));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(
    gnHarness(
      SizedBox(
        height: 580,
        child: SoundOrbs(
          ring: [
            for (final MapEntry(:key, :value)
                in (theme['layers'] as Map).entries)
              SoundOrb(
                id: key as String,
                label: _name(key, language),
                icon: GnIcons.pad,
                volume: (value as num).toDouble(),
              ),
          ],
          floating: [
            for (final id in theme['inactive'] as List)
              SoundOrb(
                id: id as String,
                label: _name(id, language),
                icon: GnIcons.pad,
              ),
          ],
          addedVolume: .5,
          onAdd: (_) {},
          onRemove: (_) {},
          onVolume: (_, _) {},
          selected: null,
          onSelect: (_) {},
          onAllSounds: () {},
        ),
      ),
      width: 390,
    ),
  );
}

List<String> _ring(Map<String, dynamic> theme) =>
    (theme['layers'] as Map).keys.cast<String>().toList();

/// Where the orb [id] is placed, before its float: its centre.
Offset _placed(WidgetTester tester, String id, double size) {
  final at = tester.widget<AnimatedPositioned>(find.byKey(ValueKey(id)));
  return Offset(at.left! + at.width! / 2, at.top! + size / 2);
}

/// The orb [id]'s circle as drawn now.
Rect _orb(WidgetTester tester, String id) => tester.getRect(
  find.descendant(
    of: find.byKey(ValueKey(id)),
    matching: find.byType(AnimatedContainer),
  ),
);

/// The words of [name] as drawn now: its lines without the room beside
/// them or the space a line ends with.
Rect _lines(WidgetTester tester, String name) {
  final paragraph = tester.renderObject<RenderParagraph>(
    find.descendant(of: find.text(name), matching: find.byType(RichText)),
  );
  final words = [
    for (final word in RegExp(r'\S+').allMatches(name))
      ...paragraph.getBoxesForSelection(
        TextSelection(baseOffset: word.start, extentOffset: word.end),
      ),
  ].map((box) => box.toRect()).reduce((a, b) => a.expandToInclude(b));
  return MatrixUtils.transformRect(paragraph.getTransformTo(null), words);
}

/// How far [box] is from the circle [orb] fills; negative when it lies on
/// it.
double _gap(Rect box, Rect orb) {
  final dx = ((orb.center.dx - box.center.dx).abs() - box.width / 2).clamp(
    0,
    double.infinity,
  );
  final dy = ((orb.center.dy - box.center.dy).abs() - box.height / 2).clamp(
    0,
    double.infinity,
  );
  return Offset(dx.toDouble(), dy.toDouble()).distance - orb.width / 2;
}

void main() {
  testWidgets('every theme in English stands on the studio\'s ring, to the '
      'pixel', (tester) async {
    for (final theme
        in (_catalog['themes'] as List).cast<Map<String, dynamic>>()) {
      await _pump(tester, theme, 'en');
      final ring = _ring(theme);
      for (final (i, id) in ring.indexed) {
        final size = G.orbSize(
          ((theme['layers'] as Map)[id] as num).toDouble(),
        );
        expect(
          _placed(tester, id, size),
          G.ringAt(i, ring.length),
          reason: '${theme['id']} $id',
        );
      }
    }
    await tester.pumpWidget(const SizedBox());
  });

  // Rainy cabin: Roof rain on top at 0.9, Fireplace under it at full.
  for (final (language, spread, names) in [
    ('de', 67.0, ['Regen auf dem Dach']),
    ('ms', 66.0, ['Hujan di bumbung', 'Pendiang api']),
    ('vi', 65.0, ['Mưa trên mái']),
  ]) {
    testWidgets('Rainy cabin in $language: the ring opens to $spread and '
        '${names.join(' and ')} stay clear of the other orbs', (tester) async {
      final theme = _theme('rainy_cabin');
      final ring = _ring(theme);
      final others = [...ring, ...(theme['inactive'] as List).cast<String>()];
      await _pump(tester, theme, language);
      for (final name in names) {
        expect(ring.map((id) => _name(id, language)), contains(name));
      }

      // On the studio's ring the top orb's name lay on the orb under it.
      const roofSize = 36 + 40 * .9;
      final roofName = tester.getRect(find.text(_name('roof_rain', language)));
      final nameOnStudioRing = _lines(
        tester,
        _name('roof_rain', language),
      ).shift(Offset(0, spread - G.ringSpread));
      expect(roofName.width, G.labelWidth);
      expect(
        _gap(
          nameOnStudioRing,
          Rect.fromCircle(
            center: tester.getTopLeft(find.byType(SoundOrbs)) + G.ringAt(1, 3),
            radius: 38,
          ),
        ),
        lessThan(0),
      );

      // Only as far as needed, and inside the dashed ring.
      for (final (i, id) in ring.indexed) {
        final size = G.orbSize(
          ((theme['layers'] as Map)[id] as num).toDouble(),
        );
        final at = _placed(tester, id, size);
        expect(
          (at - G.ringAt(i, 3, spread: spread)).distance,
          lessThan(1e-9),
          reason: id,
        );
        expect(
          (at - G.ringCenter).distance + size / 2,
          lessThan(G.ringRadius),
          reason: id,
        );
      }
      expect(_placed(tester, 'roof_rain', roofSize).dy, 350 - spread);

      // Through a whole float, no ring name touches another orb.
      for (var moment = 0; moment < 25; moment++) {
        for (final id in ring) {
          final name = _lines(tester, _name(id, language));
          for (final other in others.where((other) => other != id)) {
            expect(
              _gap(name, _orb(tester, other)),
              greaterThan(0),
              reason: '${_name(id, language)} on $other, ${moment * 200} ms',
            );
          }
        }
        await tester.pump(const Duration(milliseconds: 200));
      }
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('in every language Nunito draws, no theme\'s name touches '
      'another orb as they float', (tester) async {
    // The others are drawn in a system font the tests do not have.
    const system = {
      'ar', 'el', 'he', 'hi', 'ja', 'ko', 'th', 'zh-Hant', 'zh-Hans', //
    };
    final languages = (_layers.values.first['l10n'] as Map).keys
        .cast<String>()
        .where((language) => !system.contains(language));
    for (final theme
        in (_catalog['themes'] as List).cast<Map<String, dynamic>>()) {
      final ring = _ring(theme);
      final others = [...ring, ...(theme['inactive'] as List).cast<String>()];
      for (final language in languages) {
        await _pump(tester, theme, language);
        for (var second = 0; second < 5; second++) {
          for (final id in ring) {
            final name = _lines(tester, _name(id, language));
            for (final other in others.where((other) => other != id)) {
              expect(
                _gap(name, _orb(tester, other)),
                greaterThan(-.01),
                reason: '${_name(id, language)} on $other, $second s',
              );
            }
          }
          await tester.pump(const Duration(seconds: 1));
        }
        await tester.pumpWidget(const SizedBox());
      }
    }
  });

  group('ringSpreadFor', () {
    const short = Size(40, 15);

    test('a ring whose names are clear keeps the studio\'s spread', () {
      for (final count in [2, 3, 4]) {
        expect(
          G.ringSpreadFor([
            for (var i = 0; i < count; i++)
              (size: 56.0, name: short, floats: true),
          ]),
          G.ringSpread,
        );
      }
      expect(
        G.ringSpreadFor([
          for (var i = 0; i < 6; i++) (size: 40.0, name: short, floats: true),
        ]),
        G.ringSpread + 12,
      );
      expect(G.ringSpreadFor([(size: 76, name: short, floats: true)]), 60);
    });

    test('a name on the orb under it opens the ring by the least that '
        'clears it', () {
      List<({double size, Size name, bool floats})> ring(double height) => [
        (size: 72, name: Size(55, height), floats: true),
        (size: 76, name: short, floats: true),
        (size: 46, name: short, floats: true),
      ];
      expect(G.ringSpreadFor(ring(15)), G.ringSpread);
      final spread = G.ringSpreadFor(ring(30));
      expect(spread, inExclusiveRange(G.ringSpread, G.ringRadius - 38));
      // A taller name needs more.
      expect(G.ringSpreadFor(ring(36)), greaterThan(spread));
    });

    test('a name no spread within the dashed ring clears moves nothing', () {
      expect(
        G.ringSpreadFor([
          (size: 76, name: const Size(70, 200), floats: true),
          (size: 76, name: short, floats: true),
        ]),
        G.ringSpread,
      );
    });

    test('the ring does not open onto an orb around it', () {
      final ring = [
        (size: 72.0, name: const Size(55, 30), floats: true),
        (size: 76.0, name: short, floats: true),
        (size: 46.0, name: short, floats: true),
      ];
      final open = G.ringSpreadFor(ring);
      // An orb standing where the second orb's name comes to at that
      // spread, and clear of it on the studio's ring.
      final under = G.ringAt(1, 3, spread: open) + const Offset(0, 38 + 4 + 15);
      expect(
        G.ringSpreadFor(
          ring,
          around: [(at: under + const Offset(0, 21), size: 40, n: null)],
        ),
        isNot(open),
      );
    });
  });
}
