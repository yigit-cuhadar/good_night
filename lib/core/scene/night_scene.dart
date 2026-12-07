import 'package:forge_sun/sun.dart';
import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'scene_moon.dart';
import 'scene_painters.dart';
import 'scene_phase.dart';

export 'scene_moon.dart';
export 'scene_phase.dart';

/// GoodNight's living backdrop: sky, hills, moon or sun, twinkling stars and
/// fireflies. Fills its box; a change of [phase] crossfades. At night
/// [moon] stands [arc] of the way along its path, 0 rising on the left to
/// 1 setting on the right ([moonArcAt]); without one, the moon now as seen
/// from the north.
/// [NightScene.rise] is Sleep mode's still sky at rest on [phase] (night,
/// first light or dawn), run to dawn by [rise].
class NightScene extends StatefulWidget {
  const NightScene({required this.phase, this.moon, this.arc = 0, super.key})
    : rise = null;

  const NightScene.rise({
    required Animation<double> this.rise,
    required this.phase,
    required SceneMoon this.moon,
    required this.arc,
    super.key,
  });

  final ScenePhase phase;
  final SceneMoon? moon;

  SceneMoon get _moon =>
      moon ?? SceneMoon.of(MoonPhase.at(DateTime.now(), latitude: 0));
  final double arc;
  final Animation<double>? rise;

  @override
  State<NightScene> createState() => _NightSceneState();
}

class _NightSceneState extends State<NightScene> with TickerProviderStateMixin {
  late final _fade = AnimationController(
    vsync: this,
    duration: GnMotion.phase,
    value: 1,
  );
  late final _eased = _fade.drive(CurveTween(curve: Curves.easeInOut));
  late final _ambient = AnimationController(vsync: this, duration: sceneLoop);
  late ScenePhase _from = widget.phase;
  late ScenePhase _to = widget.phase;

  @override
  void initState() {
    super.initState();
    _fade.addStatusListener((status) {
      if (status == AnimationStatus.completed && _from != _to) {
        setState(() => _from = _to);
        _runAmbient();
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _runAmbient();
  }

  /// Ticks only while stars or fireflies show.
  void _runAmbient() {
    final alive =
        widget.rise == null && (sceneHasLife(_from) || sceneHasLife(_to));
    if (!alive) {
      _ambient.stop();
    } else if (!_ambient.isAnimating) {
      _ambient.repeat();
    }
  }

  @override
  void didUpdateWidget(NightScene old) {
    super.didUpdateWidget(old);
    if (old.phase == widget.phase) return;
    _from = _to;
    _to = widget.phase;
    _fade.forward(from: 0);
    _runAmbient();
  }

  @override
  void dispose() {
    _fade.dispose();
    _ambient.dispose();
    super.dispose();
  }

  SceneBackdropPainter _backdrop(ScenePhase phase) =>
      SceneBackdropPainter(phase, moon: widget._moon, arc: widget.arc);

  SceneRisePainter _rising(ScenePhase phase) => SceneRisePainter(
    widget.rise!,
    phase,
    moon: widget._moon,
    arc: widget.arc,
  );

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: widget.rise != null
        ? Stack(
            fit: StackFit.expand,
            children: [
              RepaintBoundary(child: CustomPaint(painter: _rising(_from))),
              if (_from != _to)
                FadeTransition(
                  opacity: _eased,
                  child: RepaintBoundary(
                    child: CustomPaint(painter: _rising(_to)),
                  ),
                ),
            ],
          )
        : Stack(
            fit: StackFit.expand,
            children: [
              RepaintBoundary(child: CustomPaint(painter: _backdrop(_from))),
              if (_from != _to)
                FadeTransition(
                  opacity: _eased,
                  child: RepaintBoundary(
                    child: CustomPaint(painter: _backdrop(_to)),
                  ),
                ),
              RepaintBoundary(
                child: CustomPaint(
                  painter: SceneLifePainter(
                    from: _from,
                    to: _to,
                    fade: _eased,
                    ambient: _ambient,
                  ),
                ),
              ),
            ],
          ),
  );
}
