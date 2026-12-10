import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/animation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/scene/scene_moon.dart';
import 'package:good_night/core/scene/theme_scene_art.dart';
import 'package:good_night/features/soundscape/presentation/sound_mix_widgets.dart';

void main() {
  final catalog = jsonDecode(
    File('content/sounds.json').readAsStringSync(),
  ) as Map<String, dynamic>;
  final themes = (catalog['themes'] as List).cast<Map<String, dynamic>>();
  final layers = (catalog['layers'] as List).cast<Map<String, dynamic>>();

  test("every catalog theme has a coded scene of its own", () {
    final scenes = [for (final t in themes) codedScene(t['id'] as String)];
    expect(scenes, everyElement(isNotNull));
    expect(scenes.toSet(), hasLength(scenes.length));
  });

  test('every catalog layer has an icon, not the unknown layer\'s', () {
    // Brown noise is the layer the unknown layer's icon was drawn for.
    final named = [
      for (final l in layers)
        if (l['id'] != 'brown_noise') l['id'] as String,
    ];
    for (final id in named) {
      expect(layerIcon(id), isNot(GnIcons.noiseLayer), reason: id);
    }
  });

  test('every scene paints on a short and a tall box at any moment', () {
    const moon = SceneMoon(lit: .3, litOnRight: true);
    for (final theme in SceneTheme.values) {
      for (final size in const [Size(320, 520), Size(430, 932)]) {
        for (final at in const [0.0, .37, .99]) {
          final recorder = PictureRecorder();
          final canvas = Canvas(recorder);
          for (final layer in sceneLayers(theme)) {
            SceneLayerPainter(
              layer,
              moon: moon,
              clock: AlwaysStoppedAnimation(at),
              flash: const AlwaysStoppedAnimation(.5),
            ).paint(canvas, size);
          }
          recorder.endRecording().dispose();
        }
      }
    }
  });
}
