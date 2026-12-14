import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/haptics/domain/haptic_moments.dart';
import '../../features/haptics/presentation/haptics.dart';
import '../design/design.dart';
import '../l10n/l10n.dart';
import '../mascot/puff.dart';
import '../scene/sky_bodies.dart';

/// How the night felt, 1 to 5: a dawn pill filling from night to sunrise
/// with the scene's sun as its knob, the current stop's word in a bubble
/// riding the knob, Awful and Great at the ends. It snaps to a stop while
/// dragged, ticking at each ([SelectionTick]; needs a [HapticsScope] above);
/// tapping a stop jumps there.
class MoodSlider extends StatefulWidget {
  const MoodSlider({super.key, required this.value, required this.onChanged});

  /// The words of the stops, 1 to 5, in the app's language now.
  static List<String> get words {
    final l10n = currentLocalizations();
    return [
      l10n.coreMoodAwful,
      l10n.coreMoodPoor,
      l10n.coreMoodOkay,
      l10n.coreMoodGood,
      l10n.coreMoodGreat,
    ];
  }

  /// Puff along the stops, 1 to 5.
  static const puffs = [
    PuffState.concerned,
    PuffState.sleepy,
    PuffState.idle,
    PuffState.happy,
    PuffState.celebrating,
  ];

  /// Where it starts: Okay.
  static const start = 3;

  /// 1 to 5.
  final int value;
  final ValueChanged<int> onChanged;

  @override
  State<MoodSlider> createState() => _MoodSliderState();
}

class _MoodSliderState extends State<MoodSlider> {
  static const _track = 40.0;
  static const _knob = 32.0;

  /// The stops run between the centres of the pill's round ends.
  static const _end = _track / 2;
  static List<String> get words => MoodSlider.words;

  // The stop last sent: the value only comes back a frame later, and two
  // drag updates in one frame must not tick twice.
  late int _sent = widget.value;

  @override
  void didUpdateWidget(MoodSlider old) {
    super.didUpdateWidget(old);
    _sent = widget.value;
  }

  void _pick(double dx, double width) {
    final stop = ((dx - _end) / (width - 2 * _end) * 4).round().clamp(0, 4) + 1;
    if (stop == _sent) return;
    _sent = stop;
    unawaited(HapticsScope.of(context).play(const SelectionTick()));
    widget.onChanged(stop);
  }

  @override
  Widget build(BuildContext context) {
    final value = widget.value;
    final onChanged = widget.onChanged;
    final c = context.gn;
    return Semantics(
      slider: true,
      label: context.l10n.coreMoodLabel,
      value: words[value - 1],
      increasedValue: value < 5 ? words[value] : null,
      decreasedValue: value > 1 ? words[value - 2] : null,
      onIncrease: value < 5 ? () => onChanged(value + 1) : null,
      onDecrease: value > 1 ? () => onChanged(value - 1) : null,
      excludeSemantics: true,
      child: Padding(
        // The top leaves room for the bubble above the pill.
        padding: const EdgeInsets.fromLTRB(6, 44, 6, 4),
        // Low to high left to right in every language, as the track is
        // painted.
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Column(
            spacing: 10,
            children: [
              // Its fixed height answers intrinsic queries, which a
              // LayoutBuilder cannot (the check-in measures its column).
              SizedBox(
                height: _track,
                child: LayoutBuilder(
                  builder: (context, box) {
                    final width = box.maxWidth;
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTapUp: (d) => _pick(d.localPosition.dx, width),
                      onHorizontalDragUpdate: (d) =>
                          _pick(d.localPosition.dx, width),
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(end: (value - 1) / 4),
                        duration: GnMotion.quick,
                        curve: Curves.easeOut,
                        builder: (context, fraction, _) {
                          final x = _end + (width - 2 * _end) * fraction;
                          return Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Positioned.fill(
                                child: CustomPaint(
                                  painter: _DawnTrack(
                                    fill: x + _end,
                                    track: c.surfaceSunken,
                                    dawn: [c.stageDeep, c.stageLight, c.accent],
                                    stop: c.ink.withValues(alpha: .4),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: x - _knob / 2,
                                top: (_track - _knob) / 2,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: sceneSun,
                                    boxShadow: [
                                      BoxShadow(
                                        color: c.accent.withValues(alpha: .75),
                                        blurRadius: 22,
                                      ),
                                      BoxShadow(
                                        color: sceneSun.withValues(alpha: .22),
                                        spreadRadius: 5,
                                      ),
                                    ],
                                  ),
                                  child: const SizedBox.square(
                                    dimension: _knob,
                                  ),
                                ),
                              ),
                              Positioned(
                                left: x,
                                bottom: _track + 10,
                                child: FractionalTranslation(
                                  translation: const Offset(-.5, 0),
                                  child: _Bubble(words[value - 1]),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  for (final end in [words.first, words.last])
                    Text(end, style: GnType.bodySm.copyWith(color: c.inkMuted)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The picked word in a pill with a tail pointing down at the knob.
class _Bubble extends StatelessWidget {
  const _Bubble(this.word);

  final String word;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final edge = BorderSide(color: c.lineStrong);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: c.surface,
            border: Border.fromBorderSide(edge),
            borderRadius: BorderRadius.circular(999),
            boxShadow: const [
              BoxShadow(
                color: Color(0x66080418),
                blurRadius: 16,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            child: Text(word, style: GnType.pageTitle.copyWith(color: c.ink)),
          ),
        ),
        // The tail overlaps the pill's edge by 6 and covers it.
        SizedBox(
          width: 10,
          height: 4,
          child: OverflowBox(
            alignment: Alignment.bottomCenter,
            maxHeight: 10,
            child: Transform.rotate(
              angle: math.pi / 4,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: c.surface,
                  border: Border(right: edge, bottom: edge),
                ),
                child: const SizedBox.square(dimension: 10),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// The pill: sunken, shaded inside at the top, the dawn gradient laid over
/// the whole track and shown up to [fill], and the five stops.
class _DawnTrack extends CustomPainter {
  _DawnTrack({
    required this.fill,
    required this.track,
    required this.dawn,
    required this.stop,
  });

  final double fill;
  final Color track;
  final List<Color> dawn;
  final Color stop;

  @override
  void paint(Canvas canvas, Size size) {
    final radius = Radius.circular(size.height / 2);
    final pill = RRect.fromRectAndRadius(Offset.zero & size, radius);
    canvas.drawRRect(pill, Paint()..color = track);
    canvas.save();
    canvas.clipRRect(pill);
    canvas.drawPath(
      Path.combine(
        PathOperation.difference,
        Path()..addRect(pill.outerRect.inflate(8)),
        Path()..addRRect(pill.shift(const Offset(0, 1))),
      ),
      Paint()
        ..color = const Color(0x80080418)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5),
    );
    canvas.restore();
    canvas.drawRRect(
      RRect.fromLTRBR(0, 0, fill, size.height, radius),
      Paint()
        ..shader = LinearGradient(
          colors: dawn,
          stops: const [0, .5, 1],
        ).createShader(Offset.zero & size),
    );
    final end = size.height / 2;
    for (var i = 0; i < 5; i++) {
      canvas.drawCircle(
        Offset(end + (size.width - 2 * end) * i / 4, size.height / 2),
        2,
        Paint()..color = stop,
      );
    }
  }

  @override
  bool shouldRepaint(_DawnTrack old) =>
      old.fill != fill ||
      old.track != track ||
      old.stop != stop ||
      !listEquals(old.dawn, dawn);
}
