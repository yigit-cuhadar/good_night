import 'dart:ui' show lerpDouble;

import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import 'puff_motion.dart';
import 'puff_painter.dart';
import 'puff_pose.dart';

export 'puff_pose.dart' show PuffState;

/// GoodNight's mascot, a lamb. Screens pass a [state]; Puff draws, blends
/// between states and breathes itself. Its motion pauses where tickers are
/// off (`TickerMode`).
class Puff extends StatefulWidget {
  const Puff({
    required this.state,
    required this.size,
    this.lively = false,
    super.key,
  });

  final PuffState state;

  /// Width and height.
  final double size;

  /// Morning check-in's Puff (GoodNight Studio › Puff › Mood): ears turned
  /// with the mood, breathing at the mood's tempo with its ears, an ear
  /// flick now and then, a reaction to each new state, and Good and Great
  /// never quite still.
  final bool lively;

  @override
  State<Puff> createState() => _PuffState();
}

class _PuffState extends State<Puff> with TickerProviderStateMixin {
  late final _blend = AnimationController(
    vsync: this,
    duration: GnMotion.blend,
    value: 1,
  );
  late final _ambient = AnimationController(vsync: this, duration: puffLoop)
    ..repeat();
  late PuffPose _from = PuffPose.of(widget.state, lively: widget.lively);
  late PuffPose _to = _from;

  // The lively Puff's clock, in seconds, its breath and the states it acts
  // out: each since when it was picked.
  Ticker? _ticker;
  final _motion = ValueNotifier(PuffMotion.zero);
  var _now = 0.0;
  var _breath = 0.0;
  // Puff appears done reacting to its first state.
  late var _is = (widget.state, -PuffMood.reactionSeconds(widget.state));
  late var _was = _is;
  static final _arrival = PuffMood.reactionSeconds(PuffState.happy);

  @override
  void initState() {
    super.initState();
    if (widget.lively) _ticker = createTicker(_tick)..start();
  }

  void _tick(Duration elapsed) {
    final now = elapsed.inMicroseconds / Duration.microsecondsPerSecond;
    // A long gap (paused off screen) moves the breath on by one frame only.
    final step = (now - _now).clamp(0.0, .05);
    _now = now;
    final b = Curves.easeInOut.transform(_blend.value);
    final seconds = lerpDouble(
      PuffMood.breathSeconds(_was.$1),
      PuffMood.breathSeconds(_is.$1),
      b,
    )!;
    _breath = (_breath + step / seconds) % 1;
    _motion.value =
        PuffMood.breathing(_breath) +
        PuffMood.flick(now) +
        // The new state reacts at full strength from its first frame; only
        // the old one's reaction fades, or the quick hops would be damped.
        PuffMood.act(_was.$1, now - _was.$2) * (1 - b) +
        PuffMood.act(_is.$1, now - _is.$2) +
        // It hops in when it appears.
        (now < _arrival ? PuffMood.act(PuffState.happy, now) : PuffMotion.zero);
  }

  @override
  void didUpdateWidget(Puff old) {
    super.didUpdateWidget(old);
    assert(old.lively == widget.lively, 'A Puff stays lively or not');
    if (old.state == widget.state) return;
    // Start from the pose on screen, so a change mid-blend does not jump.
    _from = PuffPose.lerp(_from, _to, _blend.value);
    _to = PuffPose.of(widget.state, lively: widget.lively);
    _blend.forward(from: 0);
    _was = _is;
    _is = (widget.state, _now);
  }

  @override
  void dispose() {
    _ticker?.dispose();
    _motion.dispose();
    _blend.dispose();
    _ambient.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    label: switch (widget.state) {
      PuffState.idle => context.l10n.corePuffIdle,
      PuffState.sleepy => context.l10n.corePuffSleepy,
      PuffState.asleep => context.l10n.corePuffAsleep,
      PuffState.waking => context.l10n.corePuffWaking,
      PuffState.happy => context.l10n.corePuffHappy,
      PuffState.concerned => context.l10n.corePuffConcerned,
      PuffState.celebrating => context.l10n.corePuffCelebrating,
    },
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
            motion: widget.lively ? _motion : null,
          ),
        ),
      ),
    ),
  );
}
