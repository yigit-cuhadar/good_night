import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import 'gn_icon_button.dart';

/// The music button over the scene (GoodNight Studio › IconButton, music):
/// the speaker in an icon button, with three bars beside it that rise and
/// fall while [playing] and shrink away when it stops. [muted] dims the
/// button to 55%. A tap calls [onPressed].
class GnMusicButton extends StatefulWidget {
  const GnMusicButton({
    super.key,
    required this.playing,
    required this.muted,
    required this.onPressed,
  });

  final bool playing;
  final bool muted;
  final VoidCallback onPressed;

  /// How fast the bars go and come, and the button dims.
  static const fade = Duration(milliseconds: 200);

  /// One rise and fall of a bar.
  static const loop = Duration(seconds: 1);

  @override
  State<GnMusicButton> createState() => _GnMusicButtonState();
}

/// Bar [i]'s height as a share of its full height, [t] (0 to 1) into the
/// bars' loop: from 35% up to full and back, each bar 0.35 of the loop
/// ahead of the one before.
double musicBarAt(int i, double t) {
  final phase = (t + .35 * i) % 1;
  final rise = phase < .5 ? phase * 2 : 2 - phase * 2;
  return .35 + .65 * Curves.easeInOut.transform(rise);
}

class _GnMusicButtonState extends State<GnMusicButton>
    with TickerProviderStateMixin {
  late final _loop = AnimationController(
    vsync: this,
    duration: GnMusicButton.loop,
  );
  late final _shown = AnimationController(
    vsync: this,
    duration: GnMusicButton.fade,
    value: widget.playing ? 1 : 0,
  );
  late final _shownEased = CurvedAnimation(
    parent: _shown,
    curve: Curves.easeOut,
  );

  @override
  void initState() {
    super.initState();
    _shown.addStatusListener((status) {
      if (status == AnimationStatus.dismissed) _loop.stop();
    });
    if (widget.playing) _loop.repeat();
  }

  @override
  void didUpdateWidget(GnMusicButton old) {
    super.didUpdateWidget(old);
    if (widget.playing == old.playing) return;
    if (widget.playing) {
      if (!_loop.isAnimating) _loop.repeat();
      _shown.forward();
    } else {
      _shown.reverse();
    }
  }

  @override
  void dispose() {
    _loop.dispose();
    _shownEased.dispose();
    _shown.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      RepaintBoundary(
        child: CustomPaint(
          size: const Size(_Bars.width, _Bars.height),
          painter: _Bars(
            _loop,
            _shownEased,
            context.gn.ink.withValues(alpha: .8),
          ),
        ),
      ),
      // 6 px to the circle: its hit area adds 2.
      const SizedBox(width: 4),
      AnimatedOpacity(
        opacity: widget.muted ? .55 : 1,
        duration: GnMusicButton.fade,
        curve: Curves.easeOut,
        child: GnIconButton(
          icon: GnIcons.music,
          semanticLabel: widget.muted
              ? context.l10n.corePlayMusic
              : context.l10n.coreMuteMusic,
          onPressed: widget.onPressed,
          onScene: true,
        ),
      ),
    ],
  );
}

/// The three bars, standing on their bottom.
class _Bars extends CustomPainter {
  _Bars(this.loop, this.shown, this.color)
    : super(repaint: Listenable.merge([loop, shown]));

  final Animation<double> loop;
  final Animation<double> shown;
  final Color color;

  static const _bar = 3.0;
  static const _gap = 2.0;
  static const width = _bar * 3 + _gap * 2;
  static const height = 14.0;

  @override
  void paint(Canvas canvas, Size size) {
    final shown = this.shown.value;
    if (shown == 0) return;
    final paint = Paint()..color = color;
    for (var i = 0; i < 3; i++) {
      final h = height * musicBarAt(i, loop.value) * shown;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(i * (_bar + _gap), height - h, _bar, h),
          const Radius.circular(2),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_Bars old) =>
      old.loop != loop || old.shown != shown || old.color != color;
}
