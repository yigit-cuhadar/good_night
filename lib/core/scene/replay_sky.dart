import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import '../widgets/gn_time_format.dart';
import '../widgets/sound_glyph.dart';
import '../widgets/stage_chart.dart';
import 'scene_moon.dart';
import 'sky_bodies.dart';

/// A sound of the night replayed: what it was, how long after bed it
/// began and how long it lasted.
class ReplaySound {
  const ReplaySound(this.sound, this.after, this.length);

  final GnSound sound;
  final Duration after;
  final Duration length;
}

/// A report's first opening: the night plays again on the starry sky over
/// [child], the report. The night's [moon] draws an arc while a big clock runs from
/// [bed] to [wake]; under the ground line the stage bands draw in step and
/// [sounds] pop up at their times as amber chips; at
/// sunrise the score ring fills, then the ring and the bands glide to the
/// report's own ([ringKey], [chartKey]) and the sky fades away. 8.82 s in
/// all; when [skippable], "Tap to skip" shows and a tap jumps to the
/// settled report. [onDone] follows either.
class ReplaySky extends StatefulWidget {
  const ReplaySky({
    super.key,
    required this.title,
    required this.bed,
    required this.wake,
    required this.moon,
    required this.segments,
    required this.sounds,
    required this.score,
    required this.ringKey,
    required this.chartKey,
    required this.onDone,
    required this.child,
    this.skippable = true,
  });

  /// "Friday night".
  final String title;

  /// Local clock times.
  final DateTime bed;
  final DateTime wake;

  /// The moon of the night replayed.
  final SceneMoon moon;
  final List<SleepSegment> segments;

  /// Each gets a chip on the night's line at its time.
  final List<ReplaySound> sounds;

  /// Null when the night has no score: the ring stays empty.
  final int? score;

  /// The report's ScoreRing and its full StageChart (absent without
  /// stages).
  final GlobalKey ringKey;
  final GlobalKey chartKey;
  final VoidCallback onDone;
  final Widget child;

  /// False where it only illustrates a replay, as onboarding's tour does.
  final bool skippable;

  static const length = Duration(milliseconds: 8820);

  @override
  State<ReplaySky> createState() => _ReplaySkyState();
}

/// [t] seconds mapped through [from]..[to] onto 0..1, eased.
double _span(
  double t,
  double from,
  double to, [
  Curve curve = Curves.easeInOut,
]) => curve.transform(((t - from) / (to - from)).clamp(0, 1));

class _ReplaySkyState extends State<ReplaySky>
    with SingleTickerProviderStateMixin {
  late final _clock = AnimationController(
    vsync: this,
    duration: ReplaySky.length,
  );
  final _box = GlobalKey();
  var _done = false;

  @override
  void initState() {
    super.initState();
    _clock
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) _finish();
      })
      ..forward();
  }

  void _finish() {
    if (_done) return;
    _done = true;
    _clock.stop();
    widget.onDone();
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  /// [key]'s box in this widget's coordinates.
  Rect? _rectOf(GlobalKey key) {
    final target = key.currentContext?.findRenderObject() as RenderBox?;
    final self = _box.currentContext?.findRenderObject() as RenderBox?;
    if (target == null || self == null || !target.hasSize) return null;
    final topLeft = self.globalToLocal(target.localToGlobal(Offset.zero));
    return topLeft & target.size;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    return GestureDetector(
      key: _box,
      behavior: HitTestBehavior.opaque,
      onTap: widget.skippable ? _finish : null,
      child: AnimatedBuilder(
        animation: _clock,
        child: widget.child,
        builder: (context, report) {
          final t = _clock.value * ReplaySky.length.inMilliseconds / 1000;
          final skyIn = _span(t, 0, .32);
          final skyOut = _span(t, 7.67, 8.4);
          final rise = _span(t, 7.77, 8.51);
          return LayoutBuilder(
            builder: (context, box) {
              final size = box.biggest;
              final layout = _Layout(size);
              final ringFrom = layout.ring;
              final bandsFrom = layout.bands;
              final glide = _span(t, 7.67, 8.51);
              final gone = 1 - _span(t, 8.51, 8.82);
              // Only the glide needs the report's places; before it the
              // report may still be moving in under a new replay.
              final ringTo = glide > 0 ? _rectOf(widget.ringKey) : null;
              final chart = glide > 0 ? _rectOf(widget.chartKey) : null;
              final barsLeft = chart == null
                  ? 0.0
                  : GnStageChart.barsLeft(context, chart.width);
              final bandsTo = chart == null
                  ? null
                  : Rect.fromLTWH(
                      chart.left + barsLeft,
                      chart.top,
                      chart.width - barsLeft,
                      GnStageChart.barsHeight,
                    );
              return Stack(
                fit: StackFit.expand,
                children: [
                  Opacity(
                    opacity: t < 7.77 ? 1 - skyIn : rise,
                    child: Transform.translate(
                      offset: Offset(0, 16 * (t < 7.77 ? skyIn : 1 - rise)),
                      child: report,
                    ),
                  ),
                  IgnorePointer(
                    child: Opacity(
                      opacity: skyIn * (1 - skyOut),
                      child: CustomPaint(
                        size: size,
                        painter: _SkyPainter(
                          t: t,
                          layout: layout,
                          colors: c,
                          moon: widget.moon,
                        ),
                      ),
                    ),
                  ),
                  IgnorePointer(
                    child: Opacity(
                      opacity: skyIn * (1 - skyOut),
                      child: _Words(
                        t: t,
                        layout: layout,
                        title: widget.title,
                        bed: widget.bed,
                        wake: widget.wake,
                        skippable: widget.skippable,
                      ),
                    ),
                  ),
                  IgnorePointer(
                    child: Opacity(
                      opacity: skyIn * (1 - skyOut),
                      child: _Chips(
                        t: t,
                        layout: layout,
                        sounds: widget.sounds,
                        night: widget.wake.difference(widget.bed),
                      ),
                    ),
                  ),
                  if (widget.segments.isNotEmpty)
                    _place(
                      Rect.lerp(bandsFrom, bandsTo ?? bandsFrom, glide)!,
                      opacity: skyIn * (bandsTo == null ? 1 - skyOut : gone),
                      child: ClipRect(
                        clipper: _Reveal(_span(t, .42, 6.41, Curves.linear)),
                        child: CustomPaint(
                          painter: _BandsPainter(widget.segments, c),
                        ),
                      ),
                    ),
                  _place(
                    Rect.lerp(ringFrom, ringTo ?? ringFrom, glide)!,
                    opacity: _span(t, 5.99, 6.62) * gone,
                    child: CustomPaint(
                      painter: _RingPainter(
                        fraction:
                            (widget.score ?? 0) / 100 * _span(t, 6.62, 7.67),
                        colors: c,
                      ),
                      child: Center(
                        child: Opacity(
                          opacity: _span(t, 6.98, 7.14),
                          child: Text(
                            widget.score?.toString() ?? '–',
                            style: GnType.score.copyWith(
                              fontSize: 35,
                              height: 1,
                              color: const Color(0xFFFFFFFF),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Widget _place(Rect rect, {required double opacity, required Widget child}) =>
      Positioned.fromRect(
        rect: rect,
        child: IgnorePointer(
          child: Opacity(opacity: opacity.clamp(0, 1), child: child),
        ),
      );
}

/// The studio's 390 × 844 frame, scaled to the box.
class _Layout {
  _Layout(this.size) : x = size.width / 390, y = size.height / 844;

  final Size size;
  final double x;
  final double y;

  Offset at(double dx, double dy) => Offset(dx * x, dy * y);
  double get ground => 438 * y;
  Offset get moonCentre => at(195, 430);
  double get moonRadius => 160 * x;
  Rect get bands => Rect.fromLTWH(30 * x, 468 * y, 330 * x, 95 * x);
  Rect get ring => Rect.fromLTWH(136 * x, 231 * y, 118, 118);
}

class _Words extends StatelessWidget {
  const _Words({
    required this.t,
    required this.layout,
    required this.title,
    required this.bed,
    required this.wake,
    required this.skippable,
  });

  final double t;
  final _Layout layout;
  final String title;
  final DateTime bed;
  final DateTime wake;
  final bool skippable;

  /// Nine clock times from bed to wake, a step every 0.81 s from 1.03 s.
  String _clock(bool use24h) {
    final step = t < 1.03 ? 0 : math.min(8, 1 + ((t - 1.03) / .81).floor());
    final minutes = wake.difference(bed).inMinutes;
    var at = bed.add(Duration(minutes: minutes * step ~/ 8));
    final rounded = at.subtract(Duration(minutes: at.minute % 5));
    if (step > 0 && step < 8 && !rounded.isBefore(bed)) at = rounded;
    return gnFormatTime(TimeOfDay.fromDateTime(at), use24h: use24h);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final use24h = gnUse24h(context);
    final small = GnType.label.copyWith(fontSize: 11, color: c.inkMuted);
    final bands = layout.bands;
    final start = TimeOfDay.fromDateTime(bed);
    final length = wake.difference(bed);
    return Stack(
      children: [
        Positioned(
          left: 0,
          right: 0,
          top: 100 * layout.y,
          child: Column(
            spacing: 2,
            children: [
              Text(
                title.toUpperCase(),
                style: GnType.label.copyWith(
                  color: c.inkMuted,
                  letterSpacing: 1,
                ),
              ),
              Text(
                _clock(use24h),
                style: GnType.score.copyWith(
                  fontSize: 44,
                  height: 50 / 44,
                  color: c.ink,
                ),
              ),
            ],
          ),
        ),
        for (final (place, at) in gnNightAxis(start, length))
          Positioned(
            left: bands.left + bands.width * place - 30,
            width: 60,
            top: 604 * layout.y,
            child: Text(
              gnFormatTime(at, use24h: use24h),
              textAlign: TextAlign.center,
              style: small,
            ),
          ),
        if (skippable)
          Positioned(
            left: 0,
            right: 0,
            bottom: 40,
            child: Opacity(
              opacity: _span(t, .58, .73) * (1 - _span(t, 7.25, 7.4)),
              child: Text(
                context.l10n.coreTapToSkip,
                textAlign: TextAlign.center,
                style: GnType.bodySm.copyWith(color: c.inkMuted),
              ),
            ),
          ),
      ],
    );
  }
}

/// When a sound [after] bed in a night of [length] pops up: as the
/// playhead, drawn 0.42-6.41 s, reaches its time.
double replaySoundAt(Duration after, Duration length) =>
    .42 + 5.99 * after.inSeconds / length.inSeconds;

/// How large a sound's chip is [since] seconds after it pops up: it grows
/// to 130% in 0.16 s and settles to 100% in 0.16 s.
double replayChipScale(double since) => since < 0
    ? 0
    : since < .16
    ? 1.3 * _span(since, 0, .16)
    : 1.3 - .3 * _span(since, .16, .32);

/// The sounds on the night's line under the bands: a mark as long as the
/// sound, with a chip of its kind above it.
class _Chips extends StatelessWidget {
  const _Chips({
    required this.t,
    required this.layout,
    required this.sounds,
    required this.night,
  });

  final double t;
  final _Layout layout;
  final List<ReplaySound> sounds;
  final Duration night;

  static GnIconData _icon(GnSound sound) => switch (sound) {
    GnSound.snoring => GnIcons.snoring,
    GnSound.cough => GnIcons.cough,
    GnSound.talking => GnIcons.talking,
    GnSound.noise => GnIcons.noise,
  };

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final bands = layout.bands;
    return Stack(
      children: [
        for (final sound in sounds)
          if (replayChipScale(t - replaySoundAt(sound.after, night))
              case final scale when scale > 0) ...[
            Positioned(
              left:
                  bands.left +
                  bands.width * sound.after.inSeconds / night.inSeconds -
                  2,
              top: 585 * layout.y - 5,
              child: Transform.scale(
                scale: scale,
                child: Container(
                  width: math.max(
                    4,
                    bands.width * sound.length.inSeconds / night.inSeconds,
                  ),
                  height: 10,
                  decoration: BoxDecoration(
                    color: c.accent,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ),
            Positioned.fromRect(
              rect: Rect.fromCenter(
                center: Offset(
                  bands.left +
                      bands.width * sound.after.inSeconds / night.inSeconds,
                  566 * layout.y,
                ),
                width: 26,
                height: 26,
              ),
              child: Transform.scale(
                scale: scale,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: c.accent,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: c.accent.withValues(alpha: .6),
                        blurRadius: 14,
                      ),
                    ],
                  ),
                  child: Center(
                    child: GnIcon(
                      _icon(sound.sound),
                      size: 15.6,
                      color: c.onAccent,
                    ),
                  ),
                ),
              ),
            ),
          ],
      ],
    );
  }
}

class _Star {
  const _Star(this.u, this.v, this.r, this.o, this.phase);

  final double u;
  final double v;
  final double r;
  final double o;
  final double phase;
}

final _stars = () {
  final rnd = math.Random(5);
  return [
    for (var i = 0; i < 60; i++)
      _Star(
        rnd.nextDouble(),
        rnd.nextDouble(),
        .6 + rnd.nextDouble() * 1.1,
        .3 + rnd.nextDouble() * .6,
        rnd.nextDouble() * 3,
      ),
  ];
}();

/// The sky, the stars, the moon's arc, the dawn, the sun, the ground and
/// the playhead.
class _SkyPainter extends CustomPainter {
  const _SkyPainter({
    required this.t,
    required this.layout,
    required this.colors,
    required this.moon,
  });

  final double t;
  final _Layout layout;
  final GnColors colors;
  final SceneMoon moon;

  static const _dawn = Color(0xFFF6BC90);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [nightSkyTop, colors.groundDeep],
        ).createShader(rect),
    );
    final star = Paint();
    for (final s in _stars) {
      final twinkle = .6 + .4 * math.sin(2 * math.pi * (t / 3 + s.phase));
      canvas.drawCircle(
        Offset(s.u * size.width, s.v * size.height),
        s.r,
        star..color = const Color(0xFFFFF4D8).withValues(alpha: s.o * twinkle),
      );
    }
    final dawn = _span(t, 5.99, 7.46);
    if (dawn > 0) {
      canvas.drawRect(
        rect,
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(.7, .04),
            radius: .9,
            colors: [
              colors.accent.withValues(alpha: .38 * dawn),
              colors.accent.withValues(alpha: 0),
            ],
          ).createShader(rect),
      );
      final band = Rect.fromLTWH(
        0,
        size.height * .3,
        size.width,
        size.height * .3,
      );
      canvas.drawRect(
        band,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              _dawn.withValues(alpha: 0),
              _dawn.withValues(alpha: .18 * dawn),
              _dawn.withValues(alpha: 0),
            ],
            stops: const [0, .73, 1],
          ).createShader(band),
      );
    }
    // The moon's path, dotted, and the moon on it.
    final centre = layout.moonCentre;
    final radius = layout.moonRadius;
    final dot = Paint()..color = colors.ink.withValues(alpha: .3);
    for (var a = math.pi; a <= 2 * math.pi; a += 9 / radius) {
      canvas.drawCircle(
        centre + Offset(math.cos(a), math.sin(a)) * radius,
        .75,
        dot,
      );
    }
    final travel = _span(t, .42, 6.41, Curves.linear);
    final moonAt = Offset.fromDirection(math.pi + math.pi * travel, radius);
    final moonAlpha = _span(t, .52, .73, Curves.linear);
    paintMoon(canvas, centre + moonAt, 16, moon, opacity: moonAlpha);
    // The sun waits under the ground and rises at the end.
    final sun = layout.at(329, 473) - Offset(0, 92 * _span(t, 5.99, 7.25));
    paintSun(canvas, sun, 25, opacity: _span(t, 0, 6.3, Curves.linear));
    final w = size.width;
    double gy(double v) => v * layout.y;
    final ground = Path()
      ..moveTo(0, gy(438))
      ..cubicTo(
        70 * layout.x,
        gy(420),
        140 * layout.x,
        gy(446),
        214 * layout.x,
        gy(432),
      )
      ..cubicTo(288 * layout.x, gy(418), 330 * layout.x, gy(418), w, gy(436));
    canvas
      ..drawPath(
        Path.from(ground)
          ..lineTo(w, size.height)
          ..lineTo(0, size.height)
          ..close(),
        Paint()..color = colors.groundDeep,
      )
      ..drawPath(
        ground,
        Paint()
          ..color = colors.lineStrong
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
    final bands = layout.bands;
    canvas.drawLine(
      Offset(bands.left, bands.bottom + 22 * layout.y),
      Offset(bands.right, bands.bottom + 22 * layout.y),
      Paint()
        ..color = colors.line
        ..strokeWidth = 2,
    );
    final head = _span(t, .73, .74) * (1 - _span(t, 6.72, 6.93));
    if (head > 0) {
      final x = bands.left + bands.width * travel;
      canvas.drawLine(
        Offset(x, bands.top - 6),
        Offset(x, bands.top - 6 + 150 * layout.y),
        Paint()
          ..color = colors.ink.withValues(alpha: head)
          ..strokeWidth = 2,
      );
    }
  }

  @override
  bool shouldRepaint(_SkyPainter old) =>
      old.t != t ||
      old.colors != colors ||
      old.layout.size != layout.size ||
      old.moon != moon;
}

/// Shows the left [fraction] of its child.
class _Reveal extends CustomClipper<Rect> {
  const _Reveal(this.fraction);

  final double fraction;

  @override
  Rect getClip(Size size) =>
      Offset.zero & Size(size.width * fraction, size.height);

  @override
  bool shouldReclip(_Reveal old) => old.fraction != fraction;
}

/// The stage bands in their lanes, filling the box.
class _BandsPainter extends CustomPainter {
  const _BandsPainter(this.segments, this.colors);

  final List<SleepSegment> segments;
  final GnColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    final lanes = gnStageLanes(segments);
    final lane = size.height / lanes.length;
    final fill = gnStageColors(colors);
    for (final bar in gnStageBars(segments, size.width)) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            bar.left,
            lanes.indexOf(bar.stage) * lane + lane * .08,
            bar.width,
            lane * .84,
          ),
          const Radius.circular(3),
        ),
        Paint()..color = fill[bar.stage]!,
      );
    }
  }

  @override
  bool shouldRepaint(_BandsPainter old) =>
      old.segments != segments || old.colors != colors;
}

/// The score ring as it reads on the scene: a white track, the amber arc.
class _RingPainter extends CustomPainter {
  const _RingPainter({required this.fraction, required this.colors});

  final double fraction;
  final GnColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 11 / 118;
    final rect = Rect.fromCircle(
      center: size.center(Offset.zero),
      radius: (size.width - stroke) / 2,
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      rect,
      0,
      2 * math.pi,
      false,
      paint..color = const Color(0x2EFFFFFF),
    );
    if (fraction > 0) {
      canvas.drawArc(
        rect,
        -math.pi / 2,
        2 * math.pi * fraction,
        false,
        paint..color = colors.accent,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.fraction != fraction || old.colors != colors;
}
