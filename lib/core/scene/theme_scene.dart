import 'dart:async';
import 'dart:io';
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
/// own scene, or the still [picture] a theme from the catalog brings (a
/// file, DL8 B), filling its box; a change of scene crossfades. While
/// [thunder] plays, the Storm scene flashes softly at the thunder layer's
/// pace ([StormFlashes]). The moon is tonight's, as seen from the north.
class ThemeScene extends StatefulWidget {
  const ThemeScene({
    required this.theme,
    this.picture,
    this.thunder = false,
    super.key,
  });

  final SceneTheme theme;

  /// Drawn instead of [theme]'s scene when set: scaled to cover the box,
  /// its ground on the box's bottom, as the coded scenes stand.
  final String? picture;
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
  late _Scene _from = (theme: widget.theme, picture: widget.picture);
  late _Scene _to = _from;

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
    final scene = (theme: widget.theme, picture: widget.picture);
    final changed = scene != _to;
    if (changed) {
      _from = _to;
      _to = scene;
      _fade.forward(from: 0);
    }
    if (changed || old.thunder != widget.thunder) {
      _schedule();
    }
  }

  /// Plans the next flash while the Storm scene shows and thunder plays;
  /// otherwise stops flashing, so the next storm starts afresh.
  void _schedule() {
    final storming =
        _to == (theme: SceneTheme.storm, picture: null) && widget.thunder;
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

  Widget _scene(_Scene scene) => switch (scene) {
    (picture: final path?, theme: _) => Image.file(
      File(path),
      fit: BoxFit.cover,
      alignment: Alignment.bottomCenter,
      gaplessPlayback: true,
    ),
    (:final theme, picture: null) => _coded(theme),
  };

  Widget _coded(SceneTheme theme) => Stack(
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

typedef _Scene = ({SceneTheme theme, String? picture});
