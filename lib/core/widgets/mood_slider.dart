import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../mascot/puff.dart';

/// How the night felt, 1 to 5: a track with five stops, the current stop's
/// word above it, Awful and Great at the ends. It snaps to a stop while
/// dragged; tapping a stop jumps there.
class MoodSlider extends StatelessWidget {
  const MoodSlider({super.key, required this.value, required this.onChanged});

  /// The words of the stops, 1 to 5.
  static const words = ['Awful', 'Poor', 'Okay', 'Good', 'Great'];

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

  static const _knob = 28.0;

  void _pick(double dx, double width) {
    final stop = (dx / width * 4).round().clamp(0, 4) + 1;
    if (stop != value) onChanged(stop);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final fraction = (value - 1) / 4;
    return Semantics(
      slider: true,
      label: 'How do you feel',
      value: words[value - 1],
      increasedValue: value < 5 ? words[value] : null,
      decreasedValue: value > 1 ? words[value - 2] : null,
      onIncrease: value < 5 ? () => onChanged(value + 1) : null,
      onDecrease: value > 1 ? () => onChanged(value - 1) : null,
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Column(
          spacing: 10,
          children: [
            Text(
              words[value - 1],
              style: GnType.title.copyWith(
                fontSize: 22,
                height: 26 / 22,
                color: c.ink,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              // Its fixed height answers intrinsic queries, which a
              // LayoutBuilder cannot (the check-in measures its column).
              child: SizedBox(
                height: _knob,
                child: LayoutBuilder(
                  builder: (context, box) {
                    final width = box.maxWidth;
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTapUp: (d) => _pick(d.localPosition.dx, width),
                      onHorizontalDragUpdate: (d) =>
                          _pick(d.localPosition.dx, width),
                      child: SizedBox(
                        height: _knob,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              left: 0,
                              right: 0,
                              top: 11,
                              height: 6,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: c.surfaceSunken,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                            ),
                            Positioned(
                              left: 0,
                              top: 11,
                              height: 6,
                              width: width * fraction,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: c.accent,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                            ),
                            for (var i = 0; i < 5; i++)
                              Positioned(
                                left: width * i / 4 - 3,
                                top: 11,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: i < value
                                        ? c.onAccent
                                        : c.lineStrong,
                                  ),
                                  child: const SizedBox.square(dimension: 6),
                                ),
                              ),
                            AnimatedPositioned(
                              duration: GnMotion.quick,
                              curve: Curves.easeOut,
                              left: width * fraction - _knob / 2,
                              top: 0,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: c.ink,
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0x80080418),
                                      blurRadius: 8,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: const SizedBox.square(dimension: _knob),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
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
    );
  }
}
