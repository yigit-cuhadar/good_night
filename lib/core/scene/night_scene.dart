import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'scene_painters.dart';
import 'scene_phase.dart';

export 'scene_phase.dart';

/// GoodNight's living backdrop: sky, hills, moon or sun, twinkling stars and
/// fireflies. Fills its box; a change of [phase] crossfades.
/// [NightScene.rise] is Sleep mode's still night, run to dawn by [rise].
class NightScene extends StatefulWidget {
  const NightScene({required this.phase, super.key}) : rise = null;

  const NightScene.rise({required Animation<double> this.rise, super.key})
    : phase = ScenePhase.night;

  final ScenePhase phase;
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

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: widget.rise != null
        ? RepaintBoundary(
            child: CustomPaint(painter: SceneRisePainter(widget.rise!)),
          )
        : Stack(
            fit: StackFit.expand,
            children: [
              RepaintBoundary(
                child: CustomPaint(painter: SceneBackdropPainter(_from)),
              ),
              if (_from != _to)
                FadeTransition(
                  opacity: _eased,
                  child: RepaintBoundary(
                    child: CustomPaint(painter: SceneBackdropPainter(_to)),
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
