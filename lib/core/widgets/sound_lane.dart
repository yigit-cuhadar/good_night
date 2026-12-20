import 'package:flutter/foundation.dart' show listEquals;
import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import 'gn_time_format.dart';
import 'sound_glyph.dart';
import 'stage_chart.dart';

/// One sound on the [GnSoundLane]: what it was and where in the night it
/// began, 0 at the start, 1 at the end.
class GnSoundMark {
  const GnSoundMark(this.sound, this.at);

  final GnSound sound;
  final double at;

  @override
  bool operator ==(Object other) =>
      other is GnSoundMark && other.sound == sound && other.at == at;

  @override
  int get hashCode => Object.hash(sound, at);
}

/// The night's sounds on the stage chart's time axis: a "Sounds" lane name,
/// a line through the night with a tick per sound in its glyph's colour
/// (talking and coughs tallest, a loud noise shortest), and the times
/// under it. Without [marks] it is a quiet night's empty line. [shaded]
/// stretches (from, to, 0 to 1 as [marks]) sit on a sunken band: when the
/// night was not listened to.
class GnSoundLane extends StatelessWidget {
  const GnSoundLane({
    super.key,
    required this.marks,
    this.shaded = const [],
    required this.start,
    required this.length,
  });

  final List<GnSoundMark> marks;
  final List<(double, double)> shaded;

  /// When the night begins, and how long it lasts.
  final TimeOfDay start;
  final Duration length;

  static const _height = 30.0;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final small = GnStageChart.laneNameStyle(c);
    final use24h = gnUse24h(context);
    return Semantics(
      label: marks.isEmpty
          ? context.l10n.coreSoundsNone
          : context.l10n.coreSoundsCount(marks.length),
      excludeSemantics: true,
      // Its times run left to right in every language, as the stage chart's.
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: LayoutBuilder(
          builder: (context, box) {
            final left = GnStageChart.barsLeft(context, box.maxWidth);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: _height,
                  child: Row(
                    children: [
                      SizedBox(
                        width: left,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            context.l10n.coreSounds,
                            style: small,
                            softWrap: false,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      Expanded(
                        child: CustomPaint(
                          size: const Size.fromHeight(_height),
                          painter: _LanePainter(
                            marks: marks,
                            shaded: shaded,
                            band: c.surfaceSunken,
                            line: c.lineStrong,
                            colors: {
                              for (final sound in GnSound.values)
                                sound: GnSoundGlyph.colorOf(c, sound),
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: left, top: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      for (final (_, at) in gnNightAxis(start, length))
                        Text(gnFormatTime(at, use24h: use24h), style: small),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _LanePainter extends CustomPainter {
  const _LanePainter({
    required this.marks,
    required this.shaded,
    required this.band,
    required this.line,
    required this.colors,
  });

  final List<GnSoundMark> marks;
  final List<(double, double)> shaded;
  final Color band;
  final Color line;
  final Map<GnSound, Color> colors;

  static const _width = 3.0;

  @override
  void paint(Canvas canvas, Size size) {
    final middle = size.height / 2;
    for (final (from, to) in shaded) {
      final left = from.clamp(0, 1) * size.width;
      final right = to.clamp(0, 1) * size.width;
      if (right <= left) continue;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTRB(left, 2, right, size.height - 2),
          const Radius.circular(5),
        ),
        Paint()..color = band,
      );
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, middle - .75, size.width, 1.5),
        const Radius.circular(.75),
      ),
      Paint()..color = line,
    );
    for (final mark in marks) {
      final height = switch (mark.sound) {
        GnSound.cough || GnSound.talking => 20.0,
        GnSound.snoring => 14.0,
        GnSound.noise => 12.0,
      };
      final x = (mark.at.clamp(0, 1) * size.width).clamp(
        _width / 2,
        size.width - _width / 2,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(x, middle),
            width: _width,
            height: height,
          ),
          const Radius.circular(_width / 2),
        ),
        Paint()..color = colors[mark.sound]!,
      );
    }
  }

  @override
  bool shouldRepaint(_LanePainter old) =>
      old.line != line ||
      old.band != band ||
      !listEquals(old.shaded, shaded) ||
      !_same(old.marks) ||
      old.colors.length != colors.length;

  bool _same(List<GnSoundMark> other) {
    if (other.length != marks.length) return false;
    for (var i = 0; i < marks.length; i++) {
      if (other[i] != marks[i]) return false;
    }
    return true;
  }
}
