import 'dart:async';
import 'dart:math' as math;

import 'package:forge_sun/sun.dart';
import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'scene_moon.dart';
import 'scene_painters.dart';
import 'storm_flash.dart';
import 'theme_scene_art.dart';

export 'theme_scene_art.dart' show SceneTheme;

/// The Sounds tab's backdrop (GoodNight Studio › ThemeScene): [theme]'s
/// own scene, filling its box; a change of theme crossfades. While
/// [thunder] plays, the Storm scene flashes softly at the thunder layer's
/// pace ([StormFlashes]). The moon is tonight's, as seen from the north.
class ThemeScene extends StatefulWidget {
  const ThemeScene({required this.theme, this.thunder = false, super.key});

  final SceneTheme theme;
  final bool thunder;

  @override
  State<ThemeScene> createState() => _ThemeSceneState();
}

class _ThemeSceneState extends State<ThemeScene> with TickerProviderStateMixin {
  late final _fade = AnimationController(
    vsync: this,
    duration: GnMotion.theme,
    value: 1,
  );
  late final _eased = _fade.drive(CurveTween(curve: Curves.easeInOut));
  late final _clock = AnimationController(vsync: this, duration: sceneLoop)
    ..repeat();
  late final _flash = AnimationController(
    vsync: this,
    duration: stormFlashLength,
  );
  final _flashes = StormFlashes(math.Random());
  final _moon = SceneMoon.of(MoonPhase.at(DateTime.now(), latitude: 0));
  Timer? _nextFlash;
  late SceneTheme _from = widget.theme;
  late SceneTheme _to = widget.theme;

  @override
  void initState() {
    super.initState();
    _fade.addStatusListener((status) {
      if (status == AnimationStatus.completed && _from != _to) {
        setState(() => _from = _to);
      }
    });
    _schedule();
  }

  @override
  void didUpdateWidget(ThemeScene old) {
    super.didUpdateWidget(old);
    if (old.theme != widget.theme) {
      _from = _to;
      _to = widget.theme;
      _fade.forward(from: 0);
    }
    if (old.theme != widget.theme || old.thunder != widget.thunder) {
      _schedule();
    }
  }

  /// Plans the next flash while the Storm scene shows and thunder plays;
  /// otherwise stops flashing, so the next storm starts afresh.
  void _schedule() {
    final storming = _to == SceneTheme.storm && widget.thunder;
    if (storming && _nextFlash != null) return;
    _nextFlash?.cancel();
    _nextFlash = null;
    if (!storming) {
      _flashes.reset();
      return;
    }
    _nextFlash = Timer(_flashes.next(), () {
      _nextFlash = null;
      _flash.forward(from: 0);
      _schedule();
    });
  }

  @override
  void dispose() {
    _nextFlash?.cancel();
    _fade.dispose();
    _clock.dispose();
    _flash.dispose();
    super.dispose();
  }

  Widget _scene(SceneTheme theme) => Stack(
    fit: StackFit.expand,
    children: [
      for (final layer in sceneLayers(theme))
        RepaintBoundary(
          child: CustomPaint(
            painter: SceneLayerPainter(
              layer,
              moon: _moon,
              clock: _clock,
              flash: _flash,
            ),
          ),
        ),
    ],
  );

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: ClipRect(
      child: Stack(
        fit: StackFit.expand,
        children: [
          _scene(_from),
          if (_from != _to) FadeTransition(opacity: _eased, child: _scene(_to)),
        ],
      ),
    ),
  );
}
