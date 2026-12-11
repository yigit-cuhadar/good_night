import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';

/// Paywall C's story (GoodNight Studio › TrialShield): a shield drops over
/// a payment card, which fades back, and says [title] over [line] ("Nothing
/// charged", "before day 7"); [below] says when payment starts and how
/// much. Plays once as it opens and stays. A tap does nothing.
class TrialShield extends StatefulWidget {
  const TrialShield({
    super.key,
    required this.title,
    required this.line,
    required this.below,
  });

  final String title;
  final String line;

  /// Under the picture, centred: usually a [Text.rich] with the price bold.
  final Widget below;

  /// Until the shield has settled on the card.
  static const play = Duration(milliseconds: 2560);

  @override
  State<TrialShield> createState() => _TrialShieldState();
}

/// The motion's times, in seconds of [TrialShield.play].
const _total = 2.56;
double _of(double seconds) => seconds / _total;

/// The shield drops from above onto the card, overshooting 6 px at 103 %,
/// then settles.
final _drop = Interval(_of(1.12), _of(2.08), curve: Curves.easeInOut);
final _settle = Interval(_of(2.08), _of(2.56), curve: Curves.easeInOut);

/// The card fades back as the shield comes down.
final _cardBack = Interval(_of(1.44), _of(2.4), curve: Curves.easeInOut);

class _TrialShieldState extends State<TrialShield>
    with SingleTickerProviderStateMixin {
  late final _play = AnimationController(
    vsync: this,
    duration: TrialShield.play,
  )..forward();

  @override
  void dispose() {
    _play.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        SizedBox(
          height: 176,
          child: AnimatedBuilder(
            animation: _play,
            builder: (context, _) {
              final t = _play.value;
              final drop = _drop.transform(t);
              final settle = _settle.transform(t);
              final back = _cardBack.transform(t);
              return Stack(
                alignment: Alignment.topCenter,
                children: [
                  Positioned(
                    top: 52,
                    child: Opacity(
                      opacity: 1 - .82 * back,
                      child: ImageFiltered(
                        imageFilter: ImageFilter.blur(
                          sigmaX: 2 * back,
                          sigmaY: 2 * back,
                        ),
                        child: const _Card(),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 4,
                    child: Opacity(
                      opacity: drop,
                      child: Transform.translate(
                        offset: Offset(0, -150 + 156 * drop - 6 * settle),
                        child: Transform.scale(
                          scale: .7 + .33 * drop - .03 * settle,
                          child: ImageFiltered(
                            imageFilter: ImageFilter.blur(
                              sigmaX: 1 - drop,
                              sigmaY: 1 - drop,
                            ),
                            child: _Shield(
                              title: widget.title,
                              line: widget.line,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: DefaultTextStyle.merge(
            textAlign: TextAlign.center,
            style: GnType.body.copyWith(
              fontSize: 14,
              height: 20 / 14,
              color: gn.inkMuted,
            ),
            child: widget.below,
          ),
        ),
      ],
    );
  }
}

/// The payment card the shield covers.
class _Card extends StatelessWidget {
  const _Card();

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return Container(
      width: 124,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [gn.surfaceSunken, gn.surface],
        ),
        border: Border.all(color: gn.lineStrong),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            top: 20,
            height: 12,
            child: ColoredBox(color: gn.line),
          ),
          Positioned(
            left: 14,
            bottom: 14,
            width: 22,
            height: 16,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: gn.accent.withValues(alpha: .6),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Shield extends StatelessWidget {
  const _Shield({required this.title, required this.line});

  final String title;
  final String line;

  /// The shield's inside, less its stroke and 3 px, where it narrows at
  /// the bottom of the title's row and of the line's.
  static const _titleWidth = 104.0;
  static const _lineWidth = 92.0;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return SizedBox(
      width: 148,
      height: 168,
      child: CustomPaint(
        painter: _ShieldPainter(fill: gn.accentSoft, stroke: gn.accent),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 2,
            children: [
              GnIcon(GnIcons.check, size: 26, color: gn.success),
              _OneLine(
                title,
                width: _titleWidth,
                style: GnType.title.copyWith(
                  fontSize: 15,
                  height: 19 / 15,
                  color: gn.ink,
                ),
              ),
              _OneLine(
                line,
                width: _lineWidth,
                style: GnType.label.copyWith(
                  height: 15 / 12,
                  color: gn.onAccentSoft,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// [text] centred on one line, scaled down to fit [width].
class _OneLine extends StatelessWidget {
  const _OneLine(this.text, {required this.width, required this.style});

  final String text;
  final double width;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(text, maxLines: 1, softWrap: false, style: style),
    ),
  );
}

/// The studio's shield, drawn on a 24 × 27 grid.
class _ShieldPainter extends CustomPainter {
  const _ShieldPainter({required this.fill, required this.stroke});

  final Color fill;
  final Color stroke;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24, size.height / 27);
    final path = Path()
      ..moveTo(12, 1.2)
      ..relativeLineTo(9.6, 3.8)
      ..relativeLineTo(0, 6.9)
      ..relativeCubicTo(0, 5.8, -4, 10.5, -9.6, 12)
      ..relativeCubicTo(-5.6, -1.5, -9.6, -6.2, -9.6, -12)
      ..lineTo(2.4, 5)
      ..close();
    canvas
      ..drawPath(path, Paint()..color = fill)
      ..drawPath(
        path,
        Paint()
          ..color = stroke
          ..style = PaintingStyle.stroke
          ..strokeWidth = .9,
      );
  }

  @override
  bool shouldRepaint(_ShieldPainter old) =>
      old.fill != fill || old.stroke != stroke;
}
