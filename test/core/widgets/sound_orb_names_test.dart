import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '_harness.dart';

typedef G = SoundOrbsGeometry;

/// The catalog's languages drawn in the system's font, which tests do not
/// have (`spec/languages.md`).
const _systemFont = {
  'ar',
  'el',
  'he',
  'hi',
  'ja',
  'ko',
  'th',
  'zh-Hant',
  'zh-Hans',
};

/// Every sound name of the catalog in the languages drawn in Nunito.
List<String> _names() {
  final catalog = jsonDecode(File('content/sounds.json').readAsStringSync());
  return [
    for (final layer in catalog['layers'] as List)
      if (layer['trial'] != true) ...[
        layer['name'] as String,
        for (final MapEntry(:key, :value)
            in (layer['l10n'] as Map).cast<String, String>().entries)
          if (!_systemFont.contains(key)) value,
      ],
  ];
}

Future<void> _loadNunito(WidgetTester tester) => tester.runAsync(
  () => (FontLoader(
    'Nunito',
  )..addFont(rootBundle.load('assets/fonts/Nunito-ExtraBold.ttf'))).load(),
);

void main() {
  testWidgets('every sound name of every Nunito language fits two lines '
      'under its orb, at any text size', (tester) async {
    await _loadNunito(tester);
    late TextStyle style;
    await tester.pumpWidget(
      gnHarness(
        Builder(
          builder: (context) {
            style = DefaultTextStyle.of(context).style
                .merge(orbLabelStyle(context, Colors.white));
            return const SizedBox();
          },
        ),
      ),
    );
    final names = _names();
    expect(names.length, greaterThan(500));

    int linesOf(String text, double size) {
      final painter = TextPainter(
        text: TextSpan(
          text: text,
          style: style.copyWith(fontSize: size),
        ),
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
      )..layout(maxWidth: G.labelWidth);
      return painter.computeLineMetrics().length;
    }

    for (final scale in [1.0, 1.35, 2.0, 3.0]) {
      for (final name in names) {
        final size = G.labelSizeOf(name, style, TextScaler.linear(scale));
        final painter = TextPainter(
          text: TextSpan(
            text: name,
            style: style.copyWith(fontSize: size),
          ),
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.center,
        )..layout(maxWidth: G.labelWidth);
        final lines = painter.computeLineMetrics().length;
        final reason = '"$name" at $scale× is $size';
        expect(size, greaterThanOrEqualTo(G.labelMinSize), reason: reason);
        expect(lines, lessThanOrEqualTo(2), reason: reason);
        expect(
          lines * size,
          lessThanOrEqualTo(2 * G.labelSize),
          reason: reason,
        );
        for (final word in name.split(' ')) {
          expect(linesOf(word, size), 1, reason: '$reason: $word breaks');
        }
      }
    }
  });

  testWidgets('on the ring, every name stands within its width on at most '
      'two lines, at standard and large text', (tester) async {
    await _loadNunito(tester);
    await tester.binding.setSurfaceSize(const Size(390, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final names = _names().toSet().toList();
    for (final scale in [1.0, 3.0]) {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      for (var i = 0; i < names.length; i += 6) {
        final ring = names.skip(i).take(6).toList();
        await tester.pumpWidget(
          gnHarness(
            SizedBox(
              height: 580,
              child: SoundOrbs(
                ring: [
                  for (final (n, name) in ring.indexed)
                    SoundOrb(
                      id: '$n',
                      label: name,
                      icon: GnIcons.pad,
                      volume: .5,
                    ),
                ],
                floating: const [],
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
        for (final name in ring) {
          final box = tester.getSize(find.text(name));
          expect(box.width, lessThanOrEqualTo(G.labelWidth), reason: name);
          expect(
            box.height,
            lessThanOrEqualTo((2 * G.labelSize * 16 / 12).ceil()),
            reason: '"$name" at $scale×',
          );
        }
      }
    }
    await tester.pumpWidget(const SizedBox());
  });
}
