import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/rendering.dart' show RenderProxyBox;
import 'package:flutter/scheduler.dart';
import 'package:forge_core/forge_core.dart' show Equatable;
import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import '../mascot/puff.dart';
import '../mascot/puff_motion.dart' show PuffKeys;
import '../scene/star_field.dart' show starTwinkle;
import 'bottom_actions.dart';
import 'gn_bottom_controls.dart';
import 'gn_time_format.dart';
import 'text_fit.dart';

/// What a [PermissionVignette] shows.
enum PermissionPicture {
  /// A night's card slides into the phone and the lock closes.
  consent,

  /// A watch with a pulse line.
  health,

  /// Puff with sound arcs.
  microphone,

  /// A moon-shaped bell swinging among stars.
  bedtimeNudge,

  /// The sun rising over a hill inside a ring.
  alarms,

  /// One sky in a round window where the sun sets and rises, beside the
  /// year's day lengths ([VignetteSky]).
  sunTimes,
}

/// What the sun-times picture shows of one place.
class VignetteSky extends Equatable {
  const VignetteSky({
    required this.year,
    required this.today,
    required this.label,
    this.sunset,
    this.sunrise,
  });

  /// The year's day lengths in hours, at least two, evenly spaced from
  /// January to December.
  final List<double> year;

  /// How far through the year today is, from 0 to 1.
  final double today;

  /// Today's month and day length, "Dec · 9 h 35 min".
  final String label;

  /// Clock times, null until they are the place's own: the pills then say
  /// only Sunset and Sunrise.
  final String? sunset;
  final String? sunrise;

  @override
  List<Object?> get props => [year, today, label, sunset, sunrise];
}

/// The picture over a consent or a permission (GoodNight Studio ›
/// PermissionVignette), 354 × 140, animating while it shows; a tap does
/// nothing to it. [agreed] closes the consent's lock. [time] is the time
/// the bedtime nudge and the alarm show, [sky] what the sun times show.
/// [refused], the chip saying what is off, dims the picture and greys it;
/// a refused location dims nothing, and its [VignetteChip] sits under the
/// picture.
class PermissionVignette extends StatefulWidget {
  const PermissionVignette(
    this.picture, {
    super.key,
    this.agreed = false,
    this.time,
    this.sky,
    this.refused,
  }) : assert(
         (time != null) ==
             (picture == PermissionPicture.bedtimeNudge ||
                 picture == PermissionPicture.alarms),
         'Only the bedtime nudge and the alarm show a time.',
       ),
       assert(!agreed || picture == PermissionPicture.consent),
       assert(sky == null || picture == PermissionPicture.sunTimes),
       assert(
         refused == null || picture != PermissionPicture.consent,
         'Consent has no refusal: nothing is saved until it is given.',
       ),
       assert(
         refused == null || picture != PermissionPicture.sunTimes,
         'A refused location turns nothing off: the sky goes on.',
       );

  final PermissionPicture picture;
  final bool agreed;
  final String? time;

  /// Null without a place: the window alone.
  final VignetteSky? sky;
  final String? refused;

  static const size = Size(354, 140);

  @override
  State<PermissionVignette> createState() => _PermissionVignetteState();
}

/// How far a refused picture has dimmed, [seconds] after the refusal: lit
/// for 0.9 s, then dimmed by 2.1 s.
double vignetteDimAt(double seconds) =>
    Curves.easeInOut.transform(((seconds - .9) / 1.2).clamp(0, 1));

/// How long a refused picture takes to dim.
const _dimming = Duration(milliseconds: 2100);

/// How far above its place the consent's shackle stands [seconds] after
/// agreeing, in the 5 s loop that follows: it drops 7 px and locks at
/// 1.25 to 1.9 s, holds, and opens again by 5 s.
double consentShackleAt(double seconds) => _shackle.at(seconds % 5);

class _PermissionVignetteState extends State<PermissionVignette>
    with TickerProviderStateMixin {
  late final Ticker _ticker;
  final _seconds = ValueNotifier(0.0);
  late final _dim = AnimationController(vsync: this, duration: _dimming);
  double? _agreedAt;
  TextPainter? _label;
  _SkyTexts? _skyTexts;

  @override
  void initState() {
    super.initState();
    if (widget.refused != null) _dim.forward();
    if (widget.agreed) _agreedAt = 0;
    _ticker = createTicker(
      (elapsed) => _seconds.value =
          elapsed.inMicroseconds / Duration.microsecondsPerSecond,
    )..start();
  }

  @override
  void didUpdateWidget(PermissionVignette old) {
    super.didUpdateWidget(old);
    if (widget.refused == null) {
      _dim.value = 0;
    } else if (old.refused == null) {
      _dim.forward(from: 0);
    }
    if (!widget.agreed) {
      _agreedAt = null;
    } else if (!old.agreed) {
      _agreedAt = _seconds.value;
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    _seconds.dispose();
    _dim.dispose();
    _label?.dispose();
    _skyTexts?.dispose();
    super.dispose();
  }

  /// The picture's fixed text, laid out once for its colours.
  TextPainter? _labelFor(GnColors gn) {
    final (String? text, double size) = switch (widget.picture) {
      PermissionPicture.health => (currentLocalizations().coreBpm(58), 12),
      PermissionPicture.bedtimeNudge => (widget.time, 15),
      PermissionPicture.alarms => (widget.time, 13),
      _ => (null, 0),
    };
    if (text == null) return null;
    final span = TextSpan(
      text: text,
      style: GnType.title.copyWith(
        fontSize: size,
        height: 1,
        color: gn.inkMuted,
      ),
    );
    if (_label?.text != span) {
      _label?.dispose();
      _label = TextPainter(text: span, textDirection: textDirectionOf(text))
        ..layout();
    }
    return _label;
  }

  /// The sun times' text, laid out again only when it or the colours
  /// change.
  _SkyTexts? _skyTextsFor(GnColors gn) {
    if (widget.picture != PermissionPicture.sunTimes) return null;
    final sky = widget.sky;
    if (_skyTexts case final texts? when texts.sky == sky && texts.gn == gn) {
      return texts;
    }
    _skyTexts?.dispose();
    return _skyTexts = _SkyTexts(sky, gn);
  }

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final picture = RepaintBoundary(
      child: SizedBox.fromSize(
        size: PermissionVignette.size,
        child: Stack(
          children: [
            if (widget.picture == PermissionPicture.microphone)
              const Positioned(
                left: 112,
                top: 8,
                child: Puff(state: PuffState.idle, size: 124),
              ),
            Positioned.fill(
              child: CustomPaint(
                painter: _VignettePainter(
                  widget.picture,
                  gn,
                  seconds: _seconds,
                  agreedAt: _agreedAt,
                  label: _labelFor(gn),
                  sky: widget.sky,
                  skyTexts: _skyTextsFor(gn),
                ),
              ),
            ),
          ],
        ),
      ),
    );
    final refused = widget.refused;
    return SizedBox(
      height: PermissionVignette.size.height,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: refused == null
            ? ExcludeSemantics(child: picture)
            : AnimatedBuilder(
                // Rebuilds only while it dims.
                animation: _dim,
                builder: (context, picture) {
                  final dim = vignetteDimAt(
                    _dim.value * _dimming.inMilliseconds / 1000,
                  );
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      ExcludeSemantics(
                        child: Opacity(
                          opacity: 1 - .72 * dim,
                          child: ColorFiltered(
                            colorFilter: ColorFilter.matrix(_greyed(dim)),
                            child: picture,
                          ),
                        ),
                      ),
                      Opacity(
                        opacity: dim,
                        child: VignetteChip(
                          refused,
                          icon: _offIcons[widget.picture]!,
                        ),
                      ),
                    ],
                  );
                },
                child: picture,
              ),
      ),
    );
  }
}

const _offIcons = {
  PermissionPicture.health: GnIcons.heart,
  PermissionPicture.microphone: GnIcons.mic,
  PermissionPicture.bedtimeNudge: GnIcons.bell,
  PermissionPicture.alarms: GnIcons.alarm,
};

/// A colour matrix [amount] of the way from the colours to grey.
List<double> _greyed(double amount) {
  final k = 1 - amount;
  List<double> row(int i) => [
    for (final (j, luma) in const [.2126, .7152, .0722].indexed)
      luma * amount + (i == j ? k : 0),
  ];
  return [...row(0), 0, 0, ...row(1), 0, 0, ...row(2), 0, 0, 0, 0, 0, 1, 0];
}

/// What a refusal turned off, over the dimmed picture, or under the sun
/// times' picture, where it says where the times come from instead.
class VignetteChip extends StatelessWidget {
  const VignetteChip(this.label, {super.key, required this.icon});

  final String label;
  final GnIconData icon;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: gn.groundDeep,
        border: Border.all(color: gn.lineStrong),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 9),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            GnIcon(icon, size: 14, color: gn.ink),
            Text(label, style: GnType.label.copyWith(color: gn.ink)),
          ],
        ),
      ),
    );
  }
}

// The studio's motion, as (seconds, value) keys in each loop.
const _cardX = PuffKeys([(.3, 0), (.5, 140), (2.5, 0)]);
const _cardOpacity = PuffKeys([(.3, 1), (.5, 0), (1, 1)]);
const _shackle = PuffKeys([(1.25, -7), (1.9, 0), (4.5, 0), (5, -7)]);
const _halo = PuffKeys([(1.5, 0), (2.1, .25), (4.5, .25), (5, 0)]);
const _pulseDrawn = PuffKeys([(0, 1), (.6, 0), (3.6, 1)]);
const _arc = PuffKeys([(0, .15), (.72, 1), (1.8, .15)]);
const _bell = PuffKeys([(0, -9), (1.3, 9), (2.6, -9)]);
const _skySun = PuffKeys([(.4, 0), (1.6, 66), (3.6, 66), (4.8, 0)]);
const _skyNight = PuffKeys([(.6, 0), (1.6, .9), (3.4, .9), (4.6, 0)]);
const _sunsetPill = PuffKeys([(1, 0), (1.6, 1), (3.2, 1), (3.8, 0)]);
const _sunrisePill = PuffKeys([(.4, 1), (.8, 0), (4, 0), (4.8, 1)]);
const _yearDrawn = PuffKeys([(.4, 1), (.8, 0), (5, 0), (6.4, 1)]);
const _todayShown = PuffKeys([(.4, 1), (.8, 0), (6, 0), (6.6, 1)]);

/// The sun-times sky's stars: place and radius.
const _skyStars = [
  (62.0, 30.0, 1.2),
  (78.0, 48.0, .9),
  (104.0, 26.0, 1.4),
  (122.0, 44.0, 1.0),
  (136.0, 62.0, .8),
  (52.0, 60.0, .9),
  (92.0, 38.0, .8),
];

/// The sun times' text, laid out: the two pills, today's label and the
/// year's first month.
class _SkyTexts {
  _SkyTexts(this.sky, this.gn)
    : sunset = _painter(_sunset(sky?.sunset), 12, gn.ink),
      sunrise = _painter(_sunrise(sky?.sunrise), 12, gn.onAccentSoft),
      today = sky == null ? null : _painter(sky.label, 12, gn.ink),
      january = _painter(
        gnFormatShortMonth(2000, DateTime.january).toUpperCase(),
        10,
        gn.inkSubtle,
      );

  final VignetteSky? sky;
  final GnColors gn;
  final TextPainter sunset;
  final TextPainter sunrise;
  final TextPainter? today;
  final TextPainter january;

  static String _sunset(String? time) {
    final l10n = currentLocalizations();
    return time == null ? l10n.coreSunset : l10n.coreSunsetTime(time);
  }

  static String _sunrise(String? time) {
    final l10n = currentLocalizations();
    return time == null ? l10n.coreSunrise : l10n.coreSunriseTime(time);
  }

  static TextPainter _painter(String text, double size, Color colour) =>
      TextPainter(
        text: TextSpan(
          text: text,
          style: GnType.title.copyWith(
            fontSize: size,
            height: 1,
            color: colour,
          ),
        ),
        textDirection: textDirectionOf(text),
      )..layout();

  void dispose() {
    sunset.dispose();
    sunrise.dispose();
    today?.dispose();
    january.dispose();
  }
}

/// The bedtime nudge's stars: place and how far into its twinkle each
/// starts.
const _nudgeStars = [
  (96.0, 30.0, 0.0),
  (250.0, 22.0, 1.0),
  (270.0, 74.0, 2.0),
  (86.0, 96.0, .6),
  (122.0, 64.0, 1.6),
];

/// The alarm's sun, [t] seconds into its 6 s loop: how far below its
/// place, rising 56 px in 3.3 s and holding.
double _sunBelow(double t) =>
    56 * (1 - Curves.easeOut.transform((t / 3.3).clamp(0, 1)));

/// One of the alarm's rings, [t] seconds into its 4 s loop: hidden for
/// 2 s, then growing from 60% to 210% while it flashes and fades.
({double scale, double opacity}) _chime(double t) {
  if (t < 2) return (scale: .6, opacity: 0);
  final grow = Curves.easeOut.transform((t - 2) / 2);
  final opacity = t < 2.32
      ? .8 * Curves.easeOut.transform((t - 2) / .32)
      : .8 * (1 - Curves.easeOut.transform((t - 2.32) / 1.68));
  return (scale: lerpDouble(.6, 2.1, grow)!, opacity: opacity);
}

class _VignettePainter extends CustomPainter {
  _VignettePainter(
    this.picture,
    this.c, {
    required this.seconds,
    required this.agreedAt,
    required this.label,
    required this.sky,
    required this.skyTexts,
  }) : super(repaint: seconds);

  final PermissionPicture picture;
  final GnColors c;
  final ValueNotifier<double> seconds;

  /// When the consent was agreed to, on [seconds]' clock.
  final double? agreedAt;

  /// The bpm or the time, laid out.
  final TextPainter? label;

  final VignetteSky? sky;
  final _SkyTexts? skyTexts;

  bool get agreed => agreedAt != null;

  static final _pulse = () {
    final path = Path()
      ..moveTo(150, 74)
      ..relativeLineTo(10, 0)
      ..relativeLineTo(5, -12)
      ..relativeLineTo(7, 24)
      ..relativeLineTo(6, -30)
      ..relativeLineTo(6, 26)
      ..relativeLineTo(4, -8)
      ..relativeLineTo(16, 0);
    return path.computeMetrics().first;
  }();

  static const _moonlight = Color(0xFFFFE9B8);
  static const _moonShade = Color(0xFFF2D79A);

  @override
  void paint(Canvas canvas, Size size) {
    final s = seconds.value;
    switch (picture) {
      case PermissionPicture.consent:
        _consent(canvas, s);
      case PermissionPicture.health:
        _health(canvas, s % 6);
      case PermissionPicture.microphone:
        _microphone(canvas, s);
      case PermissionPicture.bedtimeNudge:
        _bedtimeNudge(canvas, s);
      case PermissionPicture.alarms:
        _alarms(canvas, s);
      case PermissionPicture.sunTimes:
        _sunTimes(canvas, s % 10);
    }
  }

  Paint _fill(Color colour) => Paint()..color = colour;

  Paint _stroke(Color colour, double width) => Paint()
    ..color = colour
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  RRect _rect(double x, double y, double w, double h, double r) =>
      RRect.fromRectAndRadius(Rect.fromLTWH(x, y, w, h), Radius.circular(r));

  void _consent(Canvas canvas, double s) {
    final t = s % 5;
    final phone = _rect(145, 10, 64, 124, 13);
    canvas
      ..drawRRect(phone, _fill(c.surface))
      ..drawRRect(phone, _stroke(c.lineStrong, 2))
      ..drawRRect(_rect(168, 16, 18, 4, 2), _fill(c.lineStrong));

    // The night's card, leaving and coming home while the story plays.
    final x = agreed ? 0.0 : _cardX.at(t);
    final opacity = agreed ? 1.0 : _cardOpacity.at(t);
    canvas
      ..saveLayer(null, Paint()..color = Color.fromRGBO(0, 0, 0, opacity))
      ..translate(x, 0);
    final card = _rect(156, 34, 42, 30, 6);
    canvas
      ..drawRRect(card, _fill(c.accentSoft))
      ..drawRRect(card, _stroke(c.accent, 1.5))
      ..drawRRect(_rect(162, 52, 6, 7, 1.5), _fill(c.stageDeep))
      ..drawRRect(_rect(171, 45, 6, 14, 1.5), _fill(c.stageLight))
      ..drawRRect(_rect(180, 49, 6, 10, 1.5), _fill(c.stageLight))
      ..drawRRect(_rect(189, 41, 5, 18, 1.5), _fill(c.stageAwake))
      ..restore();

    if (agreed) {
      canvas.drawCircle(
        const Offset(177, 100),
        26,
        _fill(c.accent.withValues(alpha: _halo.at((s - agreedAt!) % 5))),
      );
      final shackle = Path()
        ..moveTo(169, 96)
        ..lineTo(169, 89)
        ..arcToPoint(const Offset(185, 89), radius: const Radius.circular(8))
        ..lineTo(185, 96);
      canvas.drawPath(
        shackle.shift(Offset(0, consentShackleAt(s - agreedAt!))),
        _stroke(c.accent, 3),
      );
    } else {
      final open = Path()
        ..moveTo(169, 89)
        ..lineTo(169, 82)
        ..arcToPoint(const Offset(185, 82), radius: const Radius.circular(8))
        ..lineTo(185, 83);
      canvas.drawPath(open, _stroke(c.inkMuted, 3));
    }
    canvas
      ..drawRRect(
        _rect(164, 95, 26, 20, 5),
        _fill(agreed ? c.accent : c.inkMuted),
      )
      ..drawCircle(const Offset(177, 104), 2.6, _fill(c.surface));
  }

  void _health(Canvas canvas, double t) {
    canvas
      ..drawRRect(_rect(157, 2, 40, 22, 6), _fill(c.surfaceSunken))
      ..drawRRect(_rect(157, 116, 40, 22, 6), _fill(c.surfaceSunken));
    final body = _rect(137, 22, 80, 96, 22);
    canvas
      ..drawRRect(body, _fill(c.groundDeep))
      ..drawRRect(body, _stroke(c.lineStrong, 3));
    final drawn = _pulseDrawn.at(t);
    if (drawn > 0) {
      canvas.drawPath(
        _pulse.extractPath(0, _pulse.length * drawn),
        _stroke(c.accent, 3),
      );
    }
    _text(canvas, const Offset(177, 104), centred: true);
  }

  void _microphone(Canvas canvas, double t) {
    const arcs = [
      (Offset(236, 72), 14.0),
      (Offset(250, 75), 26.0),
      (Offset(264, 78), 38.0),
    ];
    for (final (i, (centre, r)) in arcs.indexed) {
      canvas.drawArc(
        Rect.fromCircle(center: centre, radius: r),
        -math.pi / 2,
        math.pi,
        false,
        _stroke(c.accent.withValues(alpha: _arc.at((t - .3 * i) % 1.8)), 3),
      );
    }
  }

  void _bedtimeNudge(Canvas canvas, double t) {
    for (final (x, y, start) in _nudgeStars) {
      canvas.drawCircle(
        Offset(x, y),
        1.6,
        _fill(
          const Color(0xFFFFF4D8).withValues(alpha: starTwinkle(t + start)),
        ),
      );
    }
    // The bell swings about its top.
    canvas
      ..save()
      ..translate(177, 14)
      ..rotate(_bell.at(t % 2.6) * math.pi / 180)
      ..translate(-177, -14)
      ..drawLine(
        const Offset(177, 14),
        const Offset(177, 26),
        Paint()
          ..color = c.lineStrong
          ..strokeWidth = 2,
      );
    final bell = Path()
      ..moveTo(155, 86)
      ..lineTo(155, 64)
      ..arcToPoint(const Offset(199, 64), radius: const Radius.circular(22))
      ..lineTo(199, 86)
      ..lineTo(206, 95)
      ..lineTo(148, 95)
      ..close();
    final shade = Path()
      ..moveTo(188, 46)
      ..arcToPoint(const Offset(199, 64), radius: const Radius.circular(22))
      ..lineTo(199, 86)
      ..lineTo(206, 95)
      ..lineTo(192, 95)
      ..arcToPoint(
        const Offset(188, 46),
        radius: const Radius.circular(30),
        clockwise: false,
      )
      ..close();
    canvas
      ..drawPath(bell, _fill(_moonlight))
      ..drawPath(shade, _fill(_moonShade))
      ..drawCircle(const Offset(170, 62), 4, _fill(_moonShade))
      ..drawCircle(const Offset(180, 76), 2.6, _fill(_moonShade))
      ..drawCircle(const Offset(177, 104), 6, _fill(_moonlight))
      ..restore();
    _text(canvas, const Offset(252, 120));
  }

  void _alarms(Canvas canvas, double t) {
    const sun = Offset(177, 64);
    for (final delay in const [0.0, 1.0]) {
      final ring = _chime((t - delay) % 4);
      if (ring.opacity <= 0) continue;
      canvas.drawCircle(
        sun,
        30 * ring.scale,
        _stroke(c.accent.withValues(alpha: ring.opacity), 2 * ring.scale),
      );
    }
    const ring = Offset(177, 70);
    canvas
      ..save()
      ..clipPath(Path()..addOval(Rect.fromCircle(center: ring, radius: 64)))
      ..drawRect(const Rect.fromLTWH(113, 6, 128, 128), _fill(c.surface));
    final risen = sun.translate(0, _sunBelow(t % 6));
    canvas
      ..drawCircle(risen, 40, _fill(c.accent.withValues(alpha: .18)))
      ..drawCircle(risen, 24, _fill(c.accent))
      ..drawPath(
        Path()
          ..moveTo(100, 104)
          ..cubicTo(130, 82, 170, 78, 200, 90)
          ..cubicTo(230, 102, 236, 96, 260, 92)
          ..lineTo(260, 142)
          ..lineTo(100, 142)
          ..close(),
        _fill(c.surfaceSunken),
      )
      ..drawPath(
        Path()
          ..moveTo(100, 120)
          ..cubicTo(140, 106, 190, 108, 260, 118)
          ..lineTo(260, 138)
          ..lineTo(100, 138)
          ..close(),
        _fill(c.lineStrong.withValues(alpha: .6)),
      )
      ..restore()
      ..drawCircle(ring, 64, _stroke(c.line, 1.5));
    _text(canvas, const Offset(268, 126));
  }

  void _sunTimes(Canvas canvas, double t) {
    const window = Offset(92, 70);
    canvas
      ..save()
      ..clipPath(Path()..addOval(Rect.fromCircle(center: window, radius: 60)))
      ..drawRect(const Rect.fromLTWH(32, 10, 120, 120), _fill(c.surface));
    final sun = Offset(92, 58 + _skySun.at(t));
    canvas
      ..drawCircle(sun, 34, _fill(c.accent.withValues(alpha: .18)))
      ..drawCircle(sun, 19, _fill(c.accent));
    final night = _skyNight.at(t);
    if (night > 0) {
      canvas.saveLayer(null, Paint()..color = Color.fromRGBO(0, 0, 0, night));
      canvas.drawRect(
        const Rect.fromLTWH(32, 10, 120, 120),
        _fill(const Color(0xFF0C0920)),
      );
      for (final (x, y, r) in _skyStars) {
        canvas.drawCircle(Offset(x, y), r, _fill(const Color(0xFFFFF4D8)));
      }
      canvas
        ..drawCircle(const Offset(122, 40), 9, _fill(_moonlight))
        ..restore();
    }
    canvas
      ..drawPath(
        Path()
          ..moveTo(32, 104)
          ..cubicTo(58, 88, 92, 84, 118, 96)
          ..cubicTo(144, 108, 142, 102, 152, 98)
          ..lineTo(152, 146)
          ..lineTo(32, 146)
          ..close(),
        _fill(c.surfaceSunken),
      )
      ..drawPath(
        Path()
          ..moveTo(32, 118)
          ..cubicTo(68, 106, 110, 108, 152, 116)
          ..lineTo(152, 144)
          ..lineTo(32, 144)
          ..close(),
        _fill(c.lineStrong.withValues(alpha: .6)),
      )
      ..restore()
      ..drawCircle(window, 60, _stroke(c.line, 1.5));

    final texts = skyTexts!;
    _pill(canvas, texts.sunset, _sunsetPill.at(t), fill: c.groundDeep);
    _pill(canvas, texts.sunrise, _sunrisePill.at(t), fill: c.accentSoft);

    for (var x = 196.0; x < 344; x += 6) {
      canvas.drawLine(
        Offset(x, 104),
        Offset(math.min(x + 2, 344), 104),
        Paint()..color = c.line,
      );
    }
    texts.january.paint(canvas, Offset(196, 122 - _baseline(texts.january)));
    final sky = this.sky;
    if (sky == null) return;
    final curve = _yearCurve(sky.year);
    final drawn = _yearDrawn.at(t);
    if (drawn > 0) {
      final metric = curve.computeMetrics().first;
      canvas.drawPath(
        metric.extractPath(0, metric.length * drawn),
        _stroke(c.accent, 3),
      );
    }
    final shown = _todayShown.at(t);
    if (shown > 0) {
      canvas.saveLayer(null, Paint()..color = Color.fromRGBO(0, 0, 0, shown));
      canvas.drawCircle(_yearPoint(sky.year, sky.today), 5, _fill(c.accent));
      final today = texts.today!;
      today.paint(canvas, Offset(344 - today.width, 124 - _baseline(today)));
      canvas.restore();
    }
  }

  /// A pill under the window, centred on it, at [opacity].
  void _pill(
    Canvas canvas,
    TextPainter text,
    double opacity, {
    required Color fill,
  }) {
    if (opacity <= 0) return;
    final width = text.width + 20;
    final pill = _rect(92 - width / 2, 122, width, 22, 11);
    canvas
      ..saveLayer(null, Paint()..color = Color.fromRGBO(0, 0, 0, opacity))
      ..drawRRect(pill, _fill(fill));
    if (fill == c.groundDeep) canvas.drawRRect(pill, _stroke(c.lineStrong, 1));
    text.paint(canvas, Offset(92 - text.width / 2, 137 - _baseline(text)));
    canvas.restore();
  }

  /// The year's day lengths as a line from x 196 to 340, the shortest day
  /// at y 98.5 and the longest at 33.5; a year that changes little (near
  /// the equator) spans at least two hours, so it stays nearly flat.
  static Path _yearCurve(List<double> year) {
    final path = Path();
    for (final (i, _) in year.indexed) {
      final point = _yearPoint(year, i / (year.length - 1));
      i == 0
          ? path.moveTo(point.dx, point.dy)
          : path.lineTo(point.dx, point.dy);
    }
    return path;
  }

  /// The point [at] (0 to 1) of the way through [year] on its curve.
  static Offset _yearPoint(List<double> year, double at) {
    final low = year.reduce(math.min);
    final high = year.reduce(math.max);
    final mid = (low + high) / 2;
    final span = math.max(high - low, 2);
    final index = at * (year.length - 1);
    final i = index.floor().clamp(0, year.length - 2);
    final hours = lerpDouble(year[i], year[i + 1], index - i)!;
    return Offset(196 + 144 * at, 66 - (hours - mid) / span * 65);
  }

  static double _baseline(TextPainter painter) =>
      painter.computeDistanceToActualBaseline(TextBaseline.alphabetic);

  /// The [label] with its baseline at [at], starting there or [centred]
  /// on it.
  void _text(Canvas canvas, Offset at, {bool centred = false}) {
    final painter = label!;
    final baseline = painter.computeDistanceToActualBaseline(
      TextBaseline.alphabetic,
    );
    painter.paint(
      canvas,
      Offset(at.dx - (centred ? painter.width / 2 : 0), at.dy - baseline),
    );
  }

  @override
  bool shouldRepaint(_VignettePainter old) =>
      old.picture != picture ||
      old.c != c ||
      old.seconds != seconds ||
      old.agreedAt != agreedAt ||
      old.label != label ||
      old.sky != sky ||
      old.skyTexts != skyTexts;
}

/// The ask under a consent or permission's story (GoodNight Studio ›
/// Onboarding, O11 B): a panel at the bottom of the page that slides up
/// when [shown], holding the step's button and its line. Placed under the
/// story in a column that reaches the screen's bottom, it takes its room
/// from the story as it rises, so the story scrolls above it; its buttons
/// sit where [BottomActions] pins every step's.
class AskPanel extends StatefulWidget {
  const AskPanel({
    super.key,
    required this.shown,
    required this.children,
    this.onHeight,
  });

  final bool shown;
  final List<Widget> children;

  /// Told the panel's whole height after a layout that changed it, also
  /// while it is still hidden.
  final ValueChanged<double>? onHeight;

  @override
  State<AskPanel> createState() => _AskPanelState();
}

class _AskPanelState extends State<AskPanel>
    with SingleTickerProviderStateMixin {
  late final _slide = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 1),
    value: widget.shown ? 1 : 0,
  );
  late final _eased = _slide.drive(CurveTween(curve: Curves.easeInOut));

  @override
  void didUpdateWidget(AskPanel old) {
    super.didUpdateWidget(old);
    if (old.shown != widget.shown) {
      widget.shown ? _slide.forward() : _slide.reverse();
    }
  }

  @override
  void dispose() {
    _slide.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    Widget panel = GnBottomControls(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: gn.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x59080418),
              offset: Offset(0, -10),
              blurRadius: 30,
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            GnSpace.gutter,
            GnSpace.gutter,
            GnSpace.gutter,
            BottomActions.bottom(context),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: GnSpace.sm,
            children: widget.children,
          ),
        ),
      ),
    );
    if (widget.onHeight case final onHeight?) {
      panel = _HeightReporter(onHeight: onHeight, child: panel);
    }
    return AnimatedBuilder(
      animation: _eased,
      builder: (context, panel) {
        final up = _eased.value;
        return Visibility(
          visible: up > 0,
          maintainState: true,
          child: IgnorePointer(
            ignoring: up < 1,
            // Rising from the bottom edge, the rest still below it.
            child: Align(
              alignment: Alignment.topCenter,
              heightFactor: up,
              child: panel,
            ),
          ),
        );
      },
      child: panel,
    );
  }
}

/// Calls [onHeight] after the frame that laid [child] out at a new height.
class _HeightReporter extends SingleChildRenderObjectWidget {
  const _HeightReporter({required this.onHeight, required super.child});

  final ValueChanged<double> onHeight;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderHeightReporter(onHeight);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderHeightReporter renderObject,
  ) => renderObject.onHeight = onHeight;
}

class _RenderHeightReporter extends RenderProxyBox {
  _RenderHeightReporter(this.onHeight);

  ValueChanged<double> onHeight;
  double? _reported;

  @override
  void performLayout() {
    super.performLayout();
    final height = size.height;
    if (height == _reported) return;
    _reported = height;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (attached) onHeight(height);
    });
  }
}

/// One line of a consent or permission's story: an amber icon, a bold
/// [title] and what it means.
class StoryRow {
  const StoryRow({required this.icon, required this.title, required this.body});

  final GnIconData icon;
  final String title;
  final String body;
}

/// Seconds after a story starts that its row [index] begins to appear.
double storyRowStart(int index) => .5 + 1.6 * index;

/// Seconds a row takes to appear.
const storyRowLength = .6;

/// Seconds after a story of [rows] starts that it is told and the ask
/// slides up.
double storyToldAt(int rows) => storyRowStart(rows - 1) + 1.4;

/// A consent or permission's story (GoodNight Studio › Onboarding, O11 B):
/// its [rows] appear one by one, rising into place, and [onTold] is called
/// once the last has been read, when the [AskPanel] slides up.
class StoryRows extends StatefulWidget {
  const StoryRows({
    super.key,
    required this.rows,
    required this.onTold,
    this.stacked = false,
  }) : assert(rows.length > 0);

  final List<StoryRow> rows;

  /// The icons over their titles, so that large text has the whole width.
  final bool stacked;
  final VoidCallback onTold;

  @override
  State<StoryRows> createState() => _StoryRowsState();
}

class _StoryRowsState extends State<StoryRows>
    with SingleTickerProviderStateMixin {
  late final double _length = storyToldAt(widget.rows.length);
  late final _story =
      AnimationController(
          vsync: this,
          duration: Duration(milliseconds: (_length * 1000).round()),
        )
        ..addStatusListener((status) {
          if (status == AnimationStatus.completed) widget.onTold();
        })
        ..forward();

  @override
  void dispose() {
    _story.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GnSpace.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: widget.stacked ? 40 : 14,
        children: [
          for (final (i, row) in widget.rows.indexed)
            AnimatedBuilder(
              animation: _story,
              builder: (context, child) {
                final shown = Curves.easeInOut.transform(
                  ((_story.value * _length - storyRowStart(i)) / storyRowLength)
                      .clamp(0, 1),
                );
                return Opacity(
                  opacity: shown,
                  child: Transform.translate(
                    offset: Offset(0, 8 * (1 - shown)),
                    child: child,
                  ),
                );
              },
              child: Flex(
                direction: widget.stacked ? Axis.vertical : Axis.horizontal,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: widget.stacked ? GnSpace.xs : 12,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 1),
                    child: GnIcon(
                      row.icon,
                      size: widget.stacked ? 44 : 22,
                      color: gn.accent,
                    ),
                  ),
                  Flexible(
                    flex: widget.stacked ? 0 : 1,
                    fit: FlexFit.tight,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 1,
                      children: [
                        GnWordFitText(
                          row.title,
                          style: GnType.title.copyWith(
                            height: 22 / 16,
                            color: gn.ink,
                          ),
                        ),
                        GnWordFitText(
                          row.body,
                          style: GnType.body.copyWith(
                            fontSize: 14,
                            height: 20 / 14,
                            color: gn.inkMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
