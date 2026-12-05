import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'puff_painter.dart';
import 'puff_pose.dart';

export 'puff_pose.dart' show PuffState;

/// GoodNight's mascot, a lamb. Screens pass a [state]; Puff draws, blends
/// between states and breathes itself, and stands still under Reduce Motion.
class Puff extends StatefulWidget {
  const Puff({required this.state, required this.size, super.key});

  final PuffState state;

  /// Width and height.
  final double size;

  @override
  State<Puff> createState() => _PuffState();
}

class _PuffState extends State<Puff> with TickerProviderStateMixin {
  late final _blend = AnimationController(
    vsync: this,
    duration: GnMotion.blend,
    value: 1,
  );
  late final _ambient = AnimationController(vsync: this, duration: puffLoop);
  late PuffPose _from = PuffPose.of(widget.state);
  late PuffPose _to = _from;
  bool _reduced = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduced = GnMotion.reduced(context);
    if (_reduced) {
      _ambient.stop();
      _settle();
    } else if (!_ambient.isAnimating) {
      _ambient.repeat();
    }
  }

  @override
  void didUpdateWidget(Puff old) {
    super.didUpdateWidget(old);
    if (old.state == widget.state) return;
    // Start from the pose on screen, so a change mid-blend does not jump.
    _from = PuffPose.lerp(_from, _to, _blend.value);
    _to = PuffPose.of(widget.state);
    if (_reduced) {
      _settle();
    } else {
      _blend.forward(from: 0);
    }
  }

  void _settle() {
    _from = _to = PuffPose.of(widget.state);
    _blend.value = 1;
  }

  @override
  void dispose() {
    _blend.dispose();
    _ambient.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Puff, ${widget.state.name}',
    image: true,
    child: ExcludeSemantics(
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size.square(widget.size),
          painter: PuffPainter(
            from: _from,
            to: _to,
            blend: _blend,
            ambient: _ambient,
            animated: !_reduced,
          ),
        ),
      ),
    ),
  );
}
