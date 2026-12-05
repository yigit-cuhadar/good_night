import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'scene_painters.dart';
import 'scene_phase.dart';

export 'scene_phase.dart';

/// GoodNight's living backdrop: sky, hills, moon or sun, twinkling stars and
/// fireflies. Fills its box; a change of [phase] crossfades. Stands still
/// under Reduce Motion.
class NightScene extends StatefulWidget {
  const NightScene({required this.phase, super.key});

  final ScenePhase phase;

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
  bool _reduced = false;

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
    _reduced = GnMotion.reduced(context);
    if (_reduced) _settle();
    _runAmbient();
  }

  /// Ticks only while stars or fireflies show and motion is allowed.
  void _runAmbient() {
    final alive = !_reduced && (sceneHasLife(_from) || sceneHasLife(_to));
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
    if (_reduced) {
      _settle();
    } else {
      _fade.forward(from: 0);
    }
    _runAmbient();
  }

  void _settle() {
    _from = _to = widget.phase;
    _fade.value = 1;
  }

  @override
  void dispose() {
    _fade.dispose();
    _ambient.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Stack(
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
              animated: !_reduced,
            ),
          ),
        ),
      ],
    ),
  );
}
