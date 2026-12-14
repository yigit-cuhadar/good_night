import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import '../mascot/puff.dart';
import '../widgets/gn_time_format.dart';
import 'sky_bodies.dart';

// GoodNight Studio › SleepWave. The night is drawn in the wave's own box,
// 1080 × 260, nine hours at 120 px an hour from the bed (eight hours before
// the wake) to an hour after the wake; the scene around it in the studio's
// 390 × 844 phone, scaled to the screen's width.

/// The wave's box.
const sleepWaveSize = Size(1080, 260);

/// Where the wake time stands on the wave, in a deep valley.
const sleepWaveWakeX = 960.0;

const _perMinute = 2.0;

/// The wave's light crests and deep valleys (x, y), about 90 minutes a
/// cycle, deeper early in the night; the last light crest is about 22
/// minutes before the wake. Between two of them the wave eases like a
/// cosine.
const _extrema = <(double, double)>[
  (0, 70),
  (91, 184),
  (184, 76),
  (273, 177),
  (364, 73),
  (452, 167),
  (543, 73),
  (634, 156),
  (721, 70),
  (805, 145),
  (915.6, 65),
  (sleepWaveWakeX, 148),
  (1080, 86),
];

/// The wave's height at [x], clamped to its box: small is light sleep.
double sleepWaveY(double x) {
  final at = x.clamp(0, sleepWaveSize.width).toDouble();
  for (var i = 1; i < _extrema.length; i++) {
    final (x1, y1) = _extrema[i];
    if (at > x1) continue;
    final (x0, y0) = _extrema[i - 1];
    final t = (at - x0) / (x1 - x0);
    return y0 + (y1 - y0) * (1 - math.cos(math.pi * t)) / 2;
  }
  return _extrema.last.$2;
}

/// Where the wave is [minutes] before the wake.
double sleepWaveX(num minutes) => sleepWaveWakeX - minutes * _perMinute;

/// Where smart wake rings with [window]: the lightest moment from the
/// window's start to the wake; with no window, the wake itself.
double sleepWaveRingX(Duration window) {
  final from = sleepWaveX(window.inMinutes);
  var best = sleepWaveWakeX;
  for (final x in [
    from,
    for (final (x, _) in _extrema)
      if (x > from && x < sleepWaveWakeX) x,
  ]) {
    if (sleepWaveY(x) < sleepWaveY(best)) best = x;
  }
  return best;
}

/// The clock time smart wake rings at with [window] before [wake], both
/// in minutes after midnight: 06:38 for a 30-minute window before 07:00.
int sleepWaveRingMinute(int wake, Duration window) =>
    (wake - ((sleepWaveWakeX - sleepWaveRingX(window)) / _perMinute).round()) %
    Duration.minutesPerDay;

/// The full hours on the wave for [wake] (minutes after midnight): each
/// hour's x and its minutes after midnight.
List<(double, int)> sleepWaveHours(int wake) => [
  for (var minutes = wake - 8 * 60; minutes <= wake + 60; minutes++)
    if (minutes % 60 == 0)
      (sleepWaveX(wake - minutes), minutes % Duration.minutesPerDay),
];

/// The moments of the show felt as haptics.
enum SleepWaveBeat {
  /// The plain alarm ringing in the deep valley.
  hardRing,

  /// The dawn curtain opening.
  dawnCurtain,

  /// Puff waking in light sleep.
  puffWakes,
}

/// The two acts, then the window to pick.
enum SleepWaveAct { night, show, choice }

/// Seconds each act plays before the next.
const sleepWaveNightLength = 8.0;
const sleepWaveShowLength = 15.04;

const _beats = {
  SleepWaveBeat.hardRing: 5.52,
  SleepWaveBeat.dawnCurtain: 8.64,
  SleepWaveBeat.puffWakes: 11.92,
};

/// The beats of the show between [before] and [now] seconds, [now]
/// included.
List<SleepWaveBeat> sleepWaveBeats(double before, double now) => [
  for (final MapEntry(key: beat, value: at) in _beats.entries)
    if (at > before && at <= now) beat,
];

/// [t] mapped through [from]..[to] onto 0..1, eased.
double _span(double t, double from, double to, [Curve curve = Curves.linear]) =>
    curve.transform(((t - from) / (to - from)).clamp(0, 1));

/// Where the camera stands: the wave's box moved [x] across and its top at
/// [y] in the studio's phone, grown [scale] times.
typedef SleepWaveCamera = ({double x, double y, double scale});

const SleepWaveCamera _nightStart = (x: 87, y: 360, scale: 1);
const SleepWaveCamera _showStart = (x: -357, y: 360, scale: 1);
const SleepWaveCamera _showEnd = (x: -1137, y: 240, scale: 1.5);

/// Seconds the show's camera glides.
const _glide = 6.08;

/// The glide across: it leaves at the speed the night's run arrives with
/// (a cubic's first slope is b / a), so the two acts are one movement,
/// then eases to rest.
const _glideAcross = Cubic(.45, .195, .4, 1);

/// How the scene stands [t] seconds into [act]; opacities and progress
/// 0 to 1. The choice is the show's end, answering the window picked.
class SleepWaveFrame {
  const SleepWaveFrame({
    required this.camera,
    required this.legend,
    required this.curtain,
    required this.whatIf,
    required this.travel,
    required this.marker,
    required this.rings,
    required this.sun,
    required this.glow,
    required this.dawn,
    required this.awake,
  });

  /// The night: the camera runs along the wave from the bed towards the
  /// window, linear and until the show takes over, under the "light",
  /// "deep" and "about 90 min" legend.
  factory SleepWaveFrame.night(double t) => SleepWaveFrame(
    camera: (
      x: lerpDouble(
        _nightStart.x,
        _showStart.x,
        _span(t, 0, sleepWaveNightLength),
      )!,
      y: _nightStart.y,
      scale: 1,
    ),
    legend: 1,
    curtain: 0,
    whatIf: 0,
    travel: 0,
    marker: 0,
    rings: 0,
    sun: 0,
    glow: 0,
    dawn: 0,
    awake: false,
  );

  /// The show: the camera glides on and in, the plain alarm's "what if",
  /// the dawn curtain opening, the marker riding to the light crest, the
  /// sun rising into the dawn sky and Puff waking.
  factory SleepWaveFrame.show(double t) {
    final glide = _span(t, 0, _glide, Curves.easeInOut);
    return SleepWaveFrame(
      camera: (
        x: lerpDouble(
          _showStart.x,
          _showEnd.x,
          _span(t, 0, _glide, _glideAcross),
        )!,
        y: lerpDouble(_showStart.y, _showEnd.y, glide)!,
        scale: lerpDouble(_showStart.scale, _showEnd.scale, glide)!,
      ),
      // The night's legend cross-fades away as the show begins.
      legend: 1 - _span(t, 0, .4),
      curtain: _span(t, 8.64, 9.92, Curves.easeInOut),
      whatIf: _span(t, 5.52, 5.76) * (1 - _span(t, 8.32, 8.56)),
      travel: _span(t, 9.52, 11.52),
      marker: t >= 9.52 ? 1 : 0,
      rings: _span(t, 11.28, 11.52),
      sun: _span(t, 11.52, 13.12, Curves.easeInOut),
      glow: _span(t, 12.24, 12.48),
      dawn: _span(t, 11.52, 13.76),
      awake: t >= 11.92,
    );
  }

  /// The choice: the show's end; [smart] is 1 with a window and 0 with
  /// none, when the plain alarm rings in the valley, the sun sinks and
  /// Puff is groggy.
  factory SleepWaveFrame.choice(double smart) => SleepWaveFrame(
    camera: _showEnd,
    legend: 0,
    curtain: 1,
    whatIf: 0,
    travel: 1,
    marker: 0,
    rings: smart,
    sun: smart,
    glow: smart,
    dawn: 1,
    awake: smart > .5,
  );

  final SleepWaveCamera camera;
  final double legend;
  final double curtain;

  /// The plain alarm "what if": in the valley and in its inset.
  final double whatIf;

  /// How far the marker has ridden to the light crest.
  final double travel;

  /// The riding marker shown.
  final double marker;

  /// The crest's ring, dot and time.
  final double rings;

  /// The sun risen.
  final double sun;

  /// The warm light around the sun.
  final double glow;

  /// The dawn sky over the night.
  final double dawn;

  final bool awake;
}

/// The captions of [act] for [wake] and the window's start [from], with
/// their seconds in and out (null: it stays) and the fade's length.
List<(String, double, double?)> _captions(
  SleepWaveAct act,
  String wake,
  String from,
  AppLocalizations l10n,
) => switch (act) {
  SleepWaveAct.night => [
    (l10n.coreSleepWaveWaves, .06, 2.46),
    (l10n.coreSleepWaveLightDeep, 2.7, 5.1),
    (l10n.coreSleepWaveHeavy, 5.34, null),
  ],
  SleepWaveAct.show => [
    (l10n.coreSleepWaveWakeUpBy(wake), .08, 5.12),
    (l10n.coreSleepWaveValley(wake), 5.52, 8.32),
    (l10n.coreSleepWaveWaits(from), 8.72, 11.84),
    (l10n.coreSleepWaveEarly, 12.24, null),
  ],
  SleepWaveAct.choice => const [],
};

/// How much a caption in at [inAt] and out at [outAt] shows [t] seconds
/// in, fading over [fade] seconds.
double sleepWaveCaption(double t, double inAt, double? outAt, double fade) =>
    _span(t, inAt, inAt + fade) *
    (outAt == null ? 1 : 1 - _span(t, outAt, outAt + fade));

/// Smart wake's scene (GoodNight Studio › SleepWave): the night as one
/// wave, played in two acts that a tap does nothing to, then held at dawn
/// for the window to be picked, answering [window] (zero is Off). [wake]
/// is minutes after midnight. [onBeat] plays the show's moments;
/// [onChoice] follows the show once. Fills its box, which is the whole
/// screen.
class SleepWave extends StatefulWidget {
  const SleepWave({
    super.key,
    required this.wake,
    required this.window,
    required this.onBeat,
    required this.onChoice,
  });

  final int wake;
  final Duration window;
  final ValueChanged<SleepWaveBeat> onBeat;
  final VoidCallback onChoice;

  @override
  State<SleepWave> createState() => _SleepWaveState();
}

class _SleepWaveState extends State<SleepWave>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;

  /// Seconds since the scene began, for the loops.
  final _now = ValueNotifier(0.0);
  var _act = SleepWaveAct.night;

  /// When [_act] began, in [_now]'s seconds.
  var _actStart = 0.0;

  /// The show's last second whose beats were played.
  var _beaten = 0.0;

  /// The window the film plays, fixed once it starts.
  late final _filmWindow = widget.window;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_tick)..start();
  }

  void _tick(Duration elapsed) {
    final now = elapsed.inMicroseconds / 1e6;
    final t = now - _actStart;
    switch (_act) {
      case SleepWaveAct.night when t >= sleepWaveNightLength:
        _begin(SleepWaveAct.show, now);
      case SleepWaveAct.show when t >= sleepWaveShowLength:
        _begin(SleepWaveAct.choice, now);
      case SleepWaveAct.show:
        sleepWaveBeats(_beaten, t).forEach(widget.onBeat);
        _beaten = t;
      case _:
    }
    _now.value = now;
  }

  void _begin(SleepWaveAct act, double now) {
    setState(() {
      _act = act;
      _actStart = now;
      _beaten = 0;
    });
    if (act == SleepWaveAct.choice) widget.onChoice();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _now.dispose();
    super.dispose();
  }

  String _clock(int minutes) => gnFormatTime(
    TimeOfDay(hour: minutes ~/ 60 % 24, minute: minutes % 60),
    use24h: gnUse24h(context),
  );

  @override
  Widget build(BuildContext context) {
    final choosing = _act == SleepWaveAct.choice;
    final window = choosing ? widget.window : _filmWindow;
    return TweenAnimationBuilder<double>(
      tween: Tween(end: (window.inMinutes > 0 ? 1 : 0).toDouble()),
      duration: const Duration(milliseconds: 270),
      curve: Curves.easeInOut,
      builder: (context, smart, _) => TweenAnimationBuilder<double>(
        tween: Tween(end: window.inMinutes.toDouble()),
        duration: const Duration(milliseconds: 270),
        curve: Curves.easeInOut,
        builder: (context, minutes, _) => ListenableBuilder(
          listenable: _now,
          builder: (context, _) => LayoutBuilder(
            builder: (context, box) {
              final t = _now.value - _actStart;
              final frame = switch (_act) {
                SleepWaveAct.night => SleepWaveFrame.night(t),
                SleepWaveAct.show => SleepWaveFrame.show(t),
                SleepWaveAct.choice => SleepWaveFrame.choice(smart),
              };
              return _Scene(
                size: box.biggest,
                act: _act,
                t: t,
                now: _now.value,
                frame: frame,
                wake: widget.wake,
                windowMinutes: minutes,
                smart: smart,
                clock: _clock,
              );
            },
          ),
        ),
      ),
    );
  }
}

/// The studio's phone mapped onto the screen: across by the width, the
/// top part ([top]) from the top and the wave, captions and sheet
/// ([bottom]) from the bottom, so a taller screen opens the space between.
class _Layout {
  _Layout(this.size) : s = size.width / 390;

  final Size size;
  final double s;

  double top(double y) => s * y;
  double bottom(double y) => size.height - s * (844 - y);

  /// Where the wave's point ([x], [y]) stands on the screen through
  /// [camera].
  Offset onScreen(SleepWaveCamera camera, double x, double y) => Offset(
    s * (camera.x + camera.scale * x),
    bottom(camera.y) + s * camera.scale * y,
  );
}

const _starlight = Color(0xFFFFF4D8);
const _dawnTop = Color(0xFF3C4A9A);
const _dawnMiddle = Color(0xFF5A4C9A);
const _dawnWarm = Color(0xFFF6BC90);

class _Scene extends StatelessWidget {
  const _Scene({
    required this.size,
    required this.act,
    required this.t,
    required this.now,
    required this.frame,
    required this.wake,
    required this.windowMinutes,
    required this.smart,
    required this.clock,
  });

  final Size size;
  final SleepWaveAct act;
  final double t;
  final double now;
  final SleepWaveFrame frame;
  final int wake;
  final double windowMinutes;
  final double smart;
  final String Function(int minutes) clock;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final l10n = context.l10n;
    final layout = _Layout(size);
    final s = layout.s;
    final valley = layout.onScreen(
      frame.camera,
      sleepWaveWakeX,
      sleepWaveY(sleepWaveWakeX),
    );
    final plain = act == SleepWaveAct.choice ? 1 - smart : .6 * frame.whatIf;
    final from = clock(wake - windowMinutes.round());
    final captions = [
      if (act == SleepWaveAct.show)
        for (final caption in _captions(SleepWaveAct.night, '', '', l10n))
          if (caption.$3 == null) (caption.$1, frame.legend),
      for (final (text, inAt, outAt) in _captions(act, clock(wake), from, l10n))
        (
          text,
          sleepWaveCaption(
            t,
            inAt,
            outAt,
            act == SleepWaveAct.night ? .18 : .24,
          ),
        ),
    ];
    return Stack(
      fit: StackFit.expand,
      children: [
        Opacity(
          opacity: frame.dawn,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  _dawnTop,
                  _dawnMiddle,
                  Color.lerp(c.groundDeep, _dawnMiddle, .4)!,
                ],
                stops: const [0, .45, 1],
              ),
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(.64, -.48),
                  radius: .9,
                  colors: [
                    _dawnWarm.withValues(alpha: .7),
                    _dawnWarm.withValues(alpha: 0),
                  ],
                  stops: const [0, .7],
                ),
              ),
            ),
          ),
        ),
        Opacity(
          opacity: frame.glow,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(.68, -.56),
                radius: .75,
                colors: [
                  c.accent.withValues(alpha: .24),
                  c.accent.withValues(alpha: 0),
                ],
                stops: const [0, .7],
              ),
            ),
          ),
        ),
        CustomPaint(
          painter: _WavePainter(
            frame: frame,
            layout: layout,
            wake: wake,
            windowMinutes: windowMinutes,
            plain: plain,
            plainLabel: act == SleepWaveAct.show,
            seconds: now,
            colors: c,
            clock: clock,
          ),
        ),
        if (plain > 0)
          Positioned(
            left: valley.dx - 17,
            top: valley.dy - 64,
            width: 34,
            height: 34,
            child: Opacity(
              opacity: plain,
              child: Transform.rotate(
                // ±16° four times a second (0.22 s a shake).
                angle: 16 * math.pi / 180 * math.sin(2 * math.pi * now / .22),
                alignment: const Alignment(0, -.7),
                child: GnIcon(GnIcons.alarm, size: 34, color: c.danger),
              ),
            ),
          ),
        Positioned(
          left: 0,
          right: 0,
          top: layout.top(140),
          child: Center(
            child: Puff(
              state: frame.awake
                  ? PuffState.happy
                  : act == SleepWaveAct.choice
                  ? PuffState.concerned
                  : PuffState.asleep,
              size: 110 * s,
            ),
          ),
        ),
        if (frame.whatIf > 0)
          Positioned(
            left: 18 * s,
            top: layout.top(112),
            width: 122 * s,
            child: Opacity(
              opacity: frame.whatIf,
              child: _WhatIf(wake: clock(wake)),
            ),
          ),
        for (final (text, opacity) in captions)
          if (opacity > 0)
            Positioned(
              left: 24,
              right: 24,
              top: layout.bottom(act == SleepWaveAct.night ? 700 : 686),
              child: Opacity(
                opacity: opacity,
                child: Text(
                  text,
                  textAlign: TextAlign.center,
                  style: GnType.heading.copyWith(
                    fontSize: 22,
                    height: 30 / 22,
                    color: c.ink,
                  ),
                ),
              ),
            ),
      ],
    );
  }
}

/// The plain alarm's "what if": Puff groggy at the wake.
class _WhatIf extends StatelessWidget {
  const _WhatIf({required this.wake});

  final String wake;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    return CustomPaint(
      painter: _DashedBox(c.lineStrong),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: c.surface.withValues(alpha: .75),
          borderRadius: BorderRadius.circular(GnRadius.md),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          child: Column(
            spacing: GnSpace.xs,
            children: [
              Text(
                context.l10n.coreSleepWaveWhatIf,
                style: GnType.label.copyWith(
                  fontSize: 10,
                  letterSpacing: 1,
                  color: c.inkMuted,
                ),
              ),
              const Puff(state: PuffState.concerned, size: 64),
              Text(
                context.l10n.coreSleepWavePlain(wake),
                textAlign: TextAlign.center,
                style: GnType.label.copyWith(
                  fontWeight: FontWeight.w800,
                  height: 15 / 12,
                  color: c.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashedBox extends CustomPainter {
  const _DashedBox(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final outline = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          (Offset.zero & size).deflate(.75),
          const Radius.circular(GnRadius.md),
        ),
      );
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    for (final metric in outline.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 8) {
        canvas.drawPath(metric.extractPath(d, d + 4), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBox old) => old.color != color;
}

/// How bright the deep valleys glow [seconds] in: 0.8 to 0.35 and back
/// every 4 s.
double sleepWaveDeepGlow(double seconds) =>
    .575 + .225 * math.cos(2 * math.pi * seconds / 4);

/// A crest ring's size (0.7 to 2.3 times its 40 px) and opacity (0.7 to 0)
/// [seconds] into its 2.4 s pulse.
(double, double) sleepWavePulse(double seconds) {
  final p = Curves.easeOut.transform(seconds / 2.4 % 1);
  return (lerpDouble(.7, 2.3, p)!, .7 * (1 - p));
}

/// The wave and what stands on it in a [frame]: the deep valleys glowing,
/// the hours, the wake's dashed line, the night's legend, the dawn
/// curtain of [windowMinutes], the plain alarm's dot at [plain], the
/// riding marker and the crest's ring with its time, and the sun.
/// [seconds] drives the loops (the glow, the rings).
class _WavePainter extends CustomPainter {
  const _WavePainter({
    required this.frame,
    required this.layout,
    required this.wake,
    required this.windowMinutes,
    required this.plain,
    required this.plainLabel,
    required this.seconds,
    required this.colors,
    required this.clock,
  });

  final SleepWaveFrame frame;
  final _Layout layout;
  final int wake;
  final double windowMinutes;
  final double plain;
  final bool plainLabel;
  final double seconds;
  final GnColors colors;
  final String Function(int minutes) clock;

  @override
  void paint(Canvas canvas, Size size) {
    final c = colors;
    final s = layout.s;
    final camera = frame.camera;
    paintSun(
      canvas,
      Offset(s * 329, layout.top(179) + s * 120 * (1 - frame.sun)),
      29 * s,
      opacity: frame.sun,
    );
    canvas
      ..save()
      ..translate(s * camera.x, layout.bottom(camera.y))
      ..scale(s * camera.scale);
    _paintWave(canvas);
    canvas.restore();

    final ringX = sleepWaveRingX(Duration(minutes: windowMinutes.round()));
    if (frame.rings > 0) {
      final at = layout.onScreen(camera, ringX, sleepWaveY(ringX));
      for (var i = 0; i < 3; i++) {
        final (grow, opacity) = sleepWavePulse(seconds - .8 * i);
        canvas.drawCircle(
          at,
          20 * grow,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2
            ..color = c.accent.withValues(alpha: opacity * frame.rings),
        );
      }
      _dot(canvas, at, c.accent, frame.rings, glow: 16);
      _text(
        canvas,
        clock(
          sleepWaveRingMinute(wake, Duration(minutes: windowMinutes.round())),
        ),
        GnType.bodySm.copyWith(
          fontWeight: FontWeight.w800,
          color: c.ink.withValues(alpha: frame.rings),
        ),
        Offset(at.dx - 16, at.dy),
        align: _Align.endMiddle,
      );
    }
    if (frame.marker > 0 && frame.rings < 1) {
      final x = lerpDouble(ringX - 87.6, ringX, frame.travel)!;
      _dot(
        canvas,
        layout.onScreen(camera, x, sleepWaveY(x)),
        _starlight,
        frame.marker * (1 - frame.rings),
        radius: 9,
        glow: 16,
        glowColor: sceneMoonlight,
      );
    }
    if (plain > 0) {
      final valley = layout.onScreen(
        camera,
        sleepWaveWakeX,
        sleepWaveY(sleepWaveWakeX),
      );
      _dot(canvas, valley, c.danger, plain, glow: 14);
      // The alarm's rays, around its 34 px icon above the dot.
      final icon = valley.translate(-17, -64);
      final ray = Paint()
        ..color = c.danger.withValues(alpha: plain)
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round;
      for (final (x0, y0, x1, y1) in const [
        (-3.8, 7.2, -11.0, 3.8),
        (3.5, -1.6, -1.2, -8.1),
        (30.4, -1.7, 35.0, -8.2),
        (37.7, 7.0, 44.9, 3.5),
        (39.0, 23.8, 46.6, 26.2),
        (-5.0, 23.6, -12.7, 25.9),
      ]) {
        canvas.drawLine(icon.translate(x0, y0), icon.translate(x1, y1), ray);
      }
      if (plainLabel) {
        _text(
          canvas,
          currentLocalizations().coreSleepWavePlainAlarm,
          GnType.label.copyWith(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: c.inkMuted.withValues(alpha: plain),
          ),
          valley.translate(0, 16),
          align: _Align.topCenter,
        );
      }
    }
  }

  void _paintWave(Canvas canvas) {
    final c = colors;
    final wave = Path()..moveTo(0, sleepWaveY(0));
    for (var x = 2.0; x <= sleepWaveSize.width; x += 2) {
      wave.lineTo(x, sleepWaveY(x));
    }
    final above = Path.from(wave)
      ..lineTo(sleepWaveSize.width, 30)
      ..lineTo(0, 30)
      ..close();
    final below = Path.from(wave)
      ..lineTo(sleepWaveSize.width, 202)
      ..lineTo(0, 202)
      ..close();
    const deep = Rect.fromLTWH(0, 125, 1080, 69);

    canvas
      ..save()
      ..clipPath(above)
      ..drawRect(
        deep,
        Paint()
          ..color = c.stageDeep.withValues(alpha: sleepWaveDeepGlow(seconds))
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
      )
      ..drawRect(deep, Paint()..color = c.stageDeep.withValues(alpha: .7))
      ..restore()
      ..drawPath(below, Paint()..color = c.surface.withValues(alpha: .35))
      ..drawPath(
        wave,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..color = c.stageLight,
      );

    final small = GnType.label.copyWith(fontSize: 11, color: c.inkSubtle);
    final strong = small.copyWith(fontWeight: FontWeight.w800, color: c.ink);
    for (final (x, minutes) in sleepWaveHours(wake)) {
      // The wake's own label stands at the dashed line.
      if ((x - sleepWaveWakeX).abs() < 40) continue;
      _text(canvas, clock(minutes), small, Offset(x, 218), align: _Align.base);
    }
    _text(
      canvas,
      clock(wake),
      strong,
      const Offset(sleepWaveWakeX, 218),
      align: _Align.base,
    );
    final dash = Paint()
      ..color = c.inkMuted
      ..strokeWidth = 1.5;
    for (var y = 24.0; y < 198; y += 7) {
      canvas.drawLine(
        Offset(sleepWaveWakeX, y),
        Offset(sleepWaveWakeX, math.min(y + 3, 198)),
        dash,
      );
    }
    _text(
      canvas,
      currentLocalizations().coreSleepWaveWakeBy(clock(wake)),
      strong,
      const Offset(sleepWaveWakeX, 16),
      align: _Align.baseNearEnd,
    );

    if (frame.legend > 0) {
      final a = frame.legend;
      _text(
        canvas,
        currentLocalizations().coreSleepWaveLight,
        small.copyWith(color: c.inkSubtle.withValues(alpha: a)),
        const Offset(2, 56),
        align: _Align.baseStart,
      );
      _text(
        canvas,
        currentLocalizations().coreSleepWaveDeep,
        small.copyWith(color: c.stageLight.withValues(alpha: a)),
        const Offset(2, 196),
        align: _Align.baseStart,
      );
      canvas.drawPath(
        Path()
          ..moveTo(180, 53)
          ..lineTo(180, 46)
          ..lineTo(360, 46)
          ..lineTo(360, 53),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5
          ..color = c.accent.withValues(alpha: a),
      );
      _text(
        canvas,
        currentLocalizations().coreSleepWaveCycle,
        strong.copyWith(color: c.accent.withValues(alpha: a)),
        const Offset(270, 39),
        align: _Align.base,
      );
    }

    final width = windowMinutes * _perMinute * frame.curtain;
    if (width > 0) {
      final curtain = Rect.fromLTRB(
        sleepWaveWakeX - width,
        30,
        sleepWaveWakeX,
        190,
      );
      final shape = RRect.fromRectAndCorners(
        curtain,
        topLeft: const Radius.circular(12),
        topRight: const Radius.circular(12),
      );
      canvas
        ..save()
        ..clipRRect(shape)
        ..drawRect(
          curtain,
          Paint()
            ..shader = LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                c.accent.withValues(alpha: .08),
                c.accent.withValues(alpha: .4),
              ],
            ).createShader(curtain),
        );
      final stripe = Paint()..color = c.accent.withValues(alpha: .1);
      // Stripes from the wake back, so they hold still as it opens.
      for (var x = sleepWaveWakeX - 5; x > curtain.left - 5; x -= 11) {
        canvas.drawRect(Rect.fromLTRB(x, 30, x + 5, 190), stripe);
      }
      canvas.restore();
    }
  }

  void _dot(
    Canvas canvas,
    Offset at,
    Color color,
    double opacity, {
    double radius = 8,
    required double glow,
    Color? glowColor,
  }) {
    canvas
      ..drawCircle(
        at,
        radius + glow / 2,
        Paint()
          ..color = (glowColor ?? color).withValues(alpha: .6 * opacity)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, glow / 2),
      )
      ..drawCircle(
        at,
        radius,
        Paint()..color = color.withValues(alpha: opacity),
      );
  }

  static void _text(
    Canvas canvas,
    String text,
    TextStyle style,
    Offset at, {
    required _Align align,
  }) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: textDirectionOf(text),
    )..layout();
    final base = painter.computeDistanceToActualBaseline(
      TextBaseline.alphabetic,
    );
    final origin = switch (align) {
      _Align.base => at.translate(-painter.width / 2, -base),
      // Centred, but reaching at most [_nearEnd] past [at], so a long
      // translation stays in the film's last frame.
      _Align.baseNearEnd => at.translate(
        -math.max(painter.width / 2, painter.width - _nearEnd),
        -base,
      ),
      _Align.baseStart => at.translate(0, -base),
      _Align.topCenter => at.translate(-painter.width / 2, 0),
      _Align.endMiddle => at.translate(-painter.width, -painter.height / 2),
    };
    painter
      ..paint(canvas, origin)
      ..dispose();
  }

  @override
  bool shouldRepaint(_WavePainter old) => true;
}

/// Where a label stands against its point: centred on its baseline, from
/// the point on its baseline, centred under it, or ending at it.
enum _Align { base, baseNearEnd, baseStart, topCenter, endMiddle }

/// How far the wake label may reach past the wake line: in the show's
/// last frame, zoomed 1.5 times, the line stands 87 of the studio's 390
/// points from the screen's end.
const _nearEnd = 50.0;
