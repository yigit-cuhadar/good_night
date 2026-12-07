import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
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
/// under it. Without [marks] it is a quiet night's empty line.
class GnSoundLane extends StatelessWidget {
  const GnSoundLane({
    super.key,
    required this.marks,
    required this.start,
    required this.length,
  });

  final List<GnSoundMark> marks;

  /// When the night begins, and how long it lasts.
  final TimeOfDay start;
  final Duration length;

  static const _height = 30.0;

  TimeOfDay _after(Duration elapsed) {
    final minutes = (start.hour * 60 + start.minute + elapsed.inMinutes) % 1440;
    return TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final small = GnType.data.copyWith(fontSize: 11, color: c.inkMuted);
    final use24h = gnUse24h(context);
    return Semantics(
      label: marks.isEmpty
          ? 'Sounds: none'
          : 'Sounds: ${marks.length} through the night',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: _height,
            child: Row(
              children: [
                SizedBox(
                  width: GnStageChart.barsLeft,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Sounds', style: small),
                  ),
                ),
                Expanded(
                  child: CustomPaint(
                    size: const Size.fromHeight(_height),
                    painter: _LanePainter(
                      marks: marks,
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
            padding: const EdgeInsets.only(left: GnStageChart.barsLeft, top: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final at in [Duration.zero, length ~/ 2, length])
                  Text(gnFormatTime(_after(at), use24h: use24h), style: small),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LanePainter extends CustomPainter {
  const _LanePainter({
    required this.marks,
    required this.line,
    required this.colors,
  });

  final List<GnSoundMark> marks;
  final Color line;
  final Map<GnSound, Color> colors;

  static const _width = 3.0;

  @override
  void paint(Canvas canvas, Size size) {
    final middle = size.height / 2;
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
