import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// A beat of a film where onboarding's haptic map puts a haptic
/// (design/decisions.md, Onboarding haptics, H2 A).
enum FilmMoment {
  /// A ring spreads from the phone on the mattress.
  phoneRing,

  /// A sound lands on the night's timeline.
  soundLands,
}

/// The studio's phone, which the films are laid out on.
const filmFrame = Size(390, 844);

/// [filmFrame] fitted whole into [box] and centred in it: where it starts
/// and its scale. A screen wider for its height than the frame, as an
/// iPhone SE, shows it smaller rather than cut at the top and bottom.
({double left, double top, double scale}) filmFit(Size box) {
  final scale = math.min(
    box.width / filmFrame.width,
    box.height / filmFrame.height,
  );
  return (
    left: (box.width - filmFrame.width * scale) / 2,
    top: (box.height - filmFrame.height * scale) / 2,
    scale: scale,
  );
}

/// [point] on [filmFrame], fitted to [box] ([filmFit]).
Offset filmPoint(Size box, Offset point) {
  final fit = filmFit(box);
  return Offset(
    fit.left + point.dx * fit.scale,
    fit.top + point.dy * fit.scale,
  );
}

/// [t] seconds mapped through [from]..[to] onto 0..1, eased by [curve].
double filmSpan(
  double t,
  double from,
  double to, [
  Curve curve = Curves.easeInOut,
]) => curve.transform(((t - from) / (to - from)).clamp(0, 1));

/// The moments of [moments], each at its second, that fall after [from]
/// and at or before [to], in order.
List<FilmMoment> filmMomentsBetween(
  List<(double, FilmMoment)> moments,
  double from,
  double to,
) => [
  for (final (at, moment) in moments)
    if (at > from && at <= to) moment,
];

/// How late a moment may be marked, about three frames: those passed
/// further back, as when the app resumes, pass without a call.
const filmMomentLate = .05;

/// Plays a film of [length] once, building each frame from its clock in
/// seconds ([builder]). It calls [onMoment] as the clock passes each of
/// [moments], unless it is passed later than [filmMomentLate]. A tap does
/// nothing to it. At the end it calls [onDone] and lets taps through to
/// what it shows.
class FilmPlayer extends StatefulWidget {
  const FilmPlayer({
    super.key,
    required this.length,
    required this.builder,
    required this.onDone,
    this.moments = const [],
    this.onMoment,
  });

  final Duration length;
  final Widget Function(BuildContext context, Animation<double> seconds)
  builder;
  final VoidCallback onDone;
  final List<(double, FilmMoment)> moments;
  final ValueChanged<FilmMoment>? onMoment;

  @override
  State<FilmPlayer> createState() => _FilmPlayerState();
}

class _FilmPlayerState extends State<FilmPlayer>
    with SingleTickerProviderStateMixin {
  late final _clock = AnimationController(vsync: this, duration: widget.length);
  late final _seconds = _clock.drive(
    Tween(begin: 0.0, end: widget.length.inMicroseconds / 1e6),
  );
  var _last = 0.0;
  var _done = false;

  @override
  void initState() {
    super.initState();
    _clock
      ..addListener(_tick)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) _finish();
      })
      ..forward();
  }

  void _tick() {
    final now = _seconds.value;
    if (widget.onMoment case final onMoment?) {
      filmMomentsBetween(
        widget.moments,
        math.max(_last, now - filmMomentLate),
        now,
      ).forEach(onMoment);
    }
    _last = now;
  }

  void _finish() {
    if (_done) return;
    setState(() => _done = true);
    widget.onDone();
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      IgnorePointer(ignoring: !_done, child: widget.builder(context, _seconds));
}
