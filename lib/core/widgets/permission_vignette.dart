import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../mascot/puff.dart';
import '../mascot/puff_motion.dart' show PuffKeys;
import '../scene/star_field.dart' show starTwinkle;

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
}

/// The picture over a consent or a permission (GoodNight Studio ›
/// PermissionVignette), 354 × 140, animating while it shows; a tap does
/// nothing to it. [agreed] closes the consent's lock. [time] is the time
/// the bedtime nudge and the alarm show. [refused], the chip saying what
/// is off, dims the picture and greys it.
class PermissionVignette extends StatefulWidget {
  const PermissionVignette(
    this.picture, {
    super.key,
    this.agreed = false,
    this.time,
    this.refused,
  }) : assert(
         (time != null) ==
             (picture == PermissionPicture.bedtimeNudge ||
                 picture == PermissionPicture.alarms),
         'Only the bedtime nudge and the alarm show a time.',
       ),
       assert(!agreed || picture == PermissionPicture.consent),
       assert(
         refused == null || picture != PermissionPicture.consent,
         'Consent has no refusal: nothing is saved until it is given.',
       );

  final PermissionPicture picture;
  final bool agreed;
  final String? time;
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
    super.dispose();
  }

  /// The picture's fixed text, laid out once for its colours.
  TextPainter? _labelFor(GnColors gn) {
    final (String? text, double size) = switch (widget.picture) {
      PermissionPicture.health => ('58 bpm', 12),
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
      _label = TextPainter(text: span, textDirection: TextDirection.ltr)
        ..layout();
    }
    return _label;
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
                        child: _OffChip(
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

/// What a refusal turned off, over the dimmed picture.
class _OffChip extends StatelessWidget {
  const _OffChip(this.label, {required this.icon});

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
  }) : super(repaint: seconds);

  final PermissionPicture picture;
  final GnColors c;
  final ValueNotifier<double> seconds;

  /// When the consent was agreed to, on [seconds]' clock.
  final double? agreedAt;

  /// The bpm or the time, laid out.
  final TextPainter? label;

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
      old.label != label;
}

/// The ask under a consent or permission's story (GoodNight Studio ›
/// Onboarding, O11 B): a panel at the bottom of the page that slides up
/// when [shown], holding the step's button and its line.
class AskPanel extends StatefulWidget {
  const AskPanel({super.key, required this.shown, required this.children});

  final bool shown;
  final List<Widget> children;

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
    final panel = DecoratedBox(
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
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: GnSpace.sm,
          children: widget.children,
        ),
      ),
    );
    return AnimatedBuilder(
      animation: _eased,
      builder: (context, panel) {
        final up = _eased.value;
        return Visibility(
          visible: up > 0,
          maintainState: true,
          child: IgnorePointer(
            ignoring: up < 1,
            child: FractionalTranslation(
              // From just below its own height.
              translation: Offset(0, 1.1 * (1 - up)),
              child: panel,
            ),
          ),
        );
      },
      child: panel,
    );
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
  const StoryRows({super.key, required this.rows, required this.onTold})
    : assert(rows.length > 0);

  final List<StoryRow> rows;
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
        spacing: 14,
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
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 12,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 1),
                    child: GnIcon(row.icon, size: 22, color: gn.accent),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 1,
                      children: [
                        Text(
                          row.title,
                          style: GnType.title.copyWith(
                            height: 22 / 16,
                            color: gn.ink,
                          ),
                        ),
                        Text(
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
