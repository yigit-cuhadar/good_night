import 'package:material_ui/material_ui.dart';

import '../design/design.dart';

/// One node of a [TrialTimeline]: its icon, when, and what happens then.
typedef TrialStep = ({GnIconData icon, String title, String line});

/// Paywall A's story (GoodNight Studio › TrialTimeline): the [steps] down a
/// line, then the [sentence] underlined. Plays once as it opens: the line
/// fills from the first node down to the last, each node lighting as the
/// line reaches it, and the underline draws itself. A tap does nothing.
class TrialTimeline extends StatefulWidget {
  const TrialTimeline({super.key, required this.steps, required this.sentence});

  final List<TrialStep> steps;
  final String sentence;

  /// From the empty line and dim nodes until the last node is lit.
  static const play = Duration(milliseconds: 4900);

  @override
  State<TrialTimeline> createState() => _TrialTimelineState();
}

/// The motion's times, in seconds of [TrialTimeline.play].
const _total = 4.9;
Interval _at(double from, double to) =>
    Interval(from / _total, to / _total, curve: Curves.easeInOut);

/// The line holds at 8 % for its first moment, then fills.
final _line = _at(.56, 4.2);
final _underline = _at(.6, 3.6);

/// Node [i] lights as the line reaches it.
Interval _node(int i) => _at(.84 + 1.4 * i, 2.1 + 1.4 * i);

const _nodeSize = 36.0;

class _TrialTimelineState extends State<TrialTimeline>
    with SingleTickerProviderStateMixin {
  late final _play = AnimationController(
    vsync: this,
    duration: TrialTimeline.play,
  )..forward();

  @override
  void dispose() {
    _play.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          Stack(
            children: [
              // From the first node's centre to the last's.
              Positioned(
                left: _nodeSize / 2 - 1.5,
                top: _nodeSize / 2,
                bottom: _nodeSize / 2,
                width: 3,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: gn.surfaceSunken,
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: AnimatedBuilder(
                    animation: _play,
                    builder: (context, _) => FractionallySizedBox(
                      alignment: Alignment.topCenter,
                      heightFactor: .08 + .92 * _line.transform(_play.value),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: gn.accent,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 16,
                children: [
                  for (final (i, step) in widget.steps.indexed)
                    FadeTransition(
                      opacity: _play.drive(
                        Tween<double>(
                          begin: .35,
                          end: 1,
                        ).chain(CurveTween(curve: _node(i))),
                      ),
                      child: _Node(step: step),
                    ),
                ],
              ),
            ],
          ),
          Center(
            child: _Underlined(
              progress: _play.drive(CurveTween(curve: _underline)),
              child: Text(
                widget.sentence,
                textAlign: TextAlign.center,
                style: GnType.title.copyWith(fontSize: 15, color: gn.ink),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Node extends StatelessWidget {
  const _Node({required this.step});

  final TrialStep step;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Container(
          width: _nodeSize,
          height: _nodeSize,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: gn.accent, shape: BoxShape.circle),
          child: GnIcon(step.icon, size: 18, color: gn.onAccent),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                step.title,
                style: GnType.title.copyWith(fontSize: 15, color: gn.ink),
              ),
              Text(
                step.line,
                style: GnType.bodySm.copyWith(color: gn.inkMuted),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// [child] with a hand-drawn amber stroke under it, drawn left to right as
/// [progress] goes from 0 to 1.
class _Underlined extends StatelessWidget {
  const _Underlined({required this.progress, required this.child});

  final Animation<double> progress;
  final Widget child;

  @override
  Widget build(BuildContext context) => CustomPaint(
    foregroundPainter: _UnderlinePainter(
      progress: progress,
      color: context.gn.accent,
    ),
    child: Padding(padding: const EdgeInsets.only(bottom: 6), child: child),
  );
}

class _UnderlinePainter extends CustomPainter {
  _UnderlinePainter({required this.progress, required this.color})
    : super(repaint: progress);

  final Animation<double> progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    // The studio's stroke on a 330 × 10 box, stretched to the text's width
    // and set 8 px below it.
    final sx = size.width / 330;
    final top = size.height - 6 + 8 - 10;
    Offset at(double x, double y) => Offset(x * sx, top + y);
    final p1 = at(2, 6);
    final c1 = at(80, 1);
    final c2 = at(180, 9);
    final p2 = at(328, 3);
    final path = Path()
      ..moveTo(p1.dx, p1.dy)
      ..cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, p2.dx, p2.dy);
    final metric = path.computeMetrics().first;
    canvas.drawPath(
      metric.extractPath(0, metric.length * progress.value),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_UnderlinePainter old) => old.color != color;
}
