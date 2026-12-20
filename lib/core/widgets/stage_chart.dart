import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import 'gn_time_format.dart';
import 'text_fit.dart';

/// A stage of sleep, top lane to bottom lane. REM has a lane only in a
/// chart that holds it ([gnStageLanes]).
enum SleepStage { awake, rem, light, deep }

/// [stage]'s name in [l10n]'s words.
String gnStageName(SleepStage stage, AppLocalizations l10n) => switch (stage) {
  SleepStage.awake => l10n.coreStageAwake,
  SleepStage.rem => l10n.coreStageRem,
  SleepStage.light => l10n.coreStageLight,
  SleepStage.deep => l10n.coreStageDeep,
};

/// The lanes [segments] are drawn in, top to bottom: awake, light and deep,
/// with REM under awake when a segment is REM.
List<SleepStage> gnStageLanes(List<SleepSegment> segments) => [
  for (final stage in SleepStage.values)
    if (stage != SleepStage.rem ||
        segments.any((s) => s.stage == SleepStage.rem))
      stage,
];

/// Each stage's colour.
Map<SleepStage, Color> gnStageColors(GnColors gn) => {
  SleepStage.awake: gn.stageAwake,
  SleepStage.rem: gn.stageRem,
  SleepStage.light: gn.stageLight,
  SleepStage.deep: gn.stageDeep,
};

/// A stretch of one stage; a null [stage] was not measured (a pause) and
/// leaves a gap.
class SleepSegment {
  const SleepSegment(this.stage, this.duration);

  final SleepStage? stage;
  final Duration duration;
}

/// One bar of the chart: [left] and [width] in logical pixels on the lane of
/// [stage].
class GnStageBar {
  const GnStageBar(this.stage, this.left, this.width);

  final SleepStage stage;
  final double left;
  final double width;

  @override
  bool operator ==(Object other) =>
      other is GnStageBar &&
      other.stage == stage &&
      other.left == left &&
      other.width == width;

  @override
  int get hashCode => Object.hash(stage, left, width);
}

/// Lays [segments] out over [width] in proportion to their duration. Each bar
/// leaves a [gap] before the next, but is never narrower than a pixel.
List<GnStageBar> gnStageBars(
  List<SleepSegment> segments,
  double width, {
  double gap = 1.2,
}) {
  final total = segments.fold<int>(0, (sum, s) => sum + s.duration.inSeconds);
  if (total == 0) return const [];
  final bars = <GnStageBar>[];
  var elapsed = 0;
  for (final s in segments) {
    final seconds = s.duration.inSeconds;
    final stage = s.stage;
    if (seconds == 0) continue;
    if (stage == null) {
      elapsed += seconds;
      continue;
    }
    final span = seconds / total * width;
    bars.add(
      GnStageBar(
        stage,
        elapsed / total * width,
        span - gap < 1 ? 1 : span - gap,
      ),
    );
    elapsed += seconds;
  }
  return bars;
}

/// Awake, light and deep through the night (and REM from a wearable): a lane
/// each, awake on top, each stretch a rounded bar in its stage colour. The full form adds lane names,
/// three times and a legend with totals; [compact] is the bars alone.
class GnStageChart extends StatelessWidget {
  const GnStageChart({
    super.key,
    required this.segments,
    required this.start,
    this.compact = false,
  });

  final List<SleepSegment> segments;

  /// When the first segment begins.
  final TimeOfDay start;
  final bool compact;

  static const _laneNameWidth = 40.0;
  static const _laneNameGap = 8.0;

  /// The bars' height in the full form.
  static const barsHeight = 78.0;

  /// The lane names' type, the sound lane's too.
  static TextStyle laneNameStyle(GnColors gn) =>
      GnType.data.copyWith(fontSize: 11, color: gn.inkMuted);

  /// Where the bars start in the full form of a chart [width] wide: past
  /// the widest lane name in the app's language, the sound lane's among
  /// them, as the two share one time axis. Never nearer than the English
  /// names need, nor further than two fifths of the chart, where a longer
  /// name is cut short.
  static double barsLeft(BuildContext context, double width) {
    final l10n = context.l10n;
    final widest = gnWidestText(context, [
      for (final stage in SleepStage.values) gnStageName(stage, l10n),
      l10n.coreSounds,
    ], laneNameStyle(context.gn));
    return math.min(math.max(_laneNameWidth, widest), width * .4) +
        _laneNameGap;
  }

  Duration _total(SleepStage stage) => segments
      .where((s) => s.stage == stage)
      .fold(Duration.zero, (sum, s) => sum + s.duration);

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final use24h = gnUse24h(context);
    final colors = gnStageColors(gn);
    final lanes = gnStageLanes(segments);
    final l10n = context.l10n;
    final length = segments.fold(Duration.zero, (sum, s) => sum + s.duration);
    final small = laneNameStyle(gn);

    Widget bars(double width) => CustomPaint(
      size: Size(width, compact ? 42 : barsHeight),
      painter: _StagePainter(
        bars: gnStageBars(segments, width),
        lanes: lanes,
        colors: colors,
      ),
    );

    final summary = [
      for (final stage in lanes)
        l10n.coreStageDuration(
          gnStageName(stage, l10n),
          gnFormatDuration(_total(stage)),
        ),
    ].join(', ');

    return Semantics(
      label: l10n.coreStagesLabel(summary),
      excludeSemantics: true,
      child: compact
          ? LayoutBuilder(builder: (context, box) => bars(box.maxWidth))
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // The lanes and their times run left to right in every
                // language, as the painter draws them.
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: LayoutBuilder(
                    builder: (context, box) {
                      final left = barsLeft(context, box.maxWidth);
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(
                            height: barsHeight,
                            child: Row(
                              spacing: _laneNameGap,
                              children: [
                                SizedBox(
                                  width: left - _laneNameGap,
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      for (final stage in lanes)
                                        Text(
                                          gnStageName(stage, l10n),
                                          style: small,
                                          softWrap: false,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                    ],
                                  ),
                                ),
                                bars(box.maxWidth - left),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: left, top: 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                for (final (_, at) in gnNightAxis(
                                  start,
                                  length,
                                ))
                                  Text(
                                    gnFormatTime(at, use24h: use24h),
                                    style: small,
                                  ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                const SizedBox(height: GnSpace.sm + 2),
                Wrap(
                  spacing: 10,
                  runSpacing: 4,
                  children: [
                    for (final stage in lanes)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 5,
                        children: [
                          DecoratedBox(
                            decoration: BoxDecoration(
                              color: colors[stage],
                              borderRadius: BorderRadius.circular(3),
                            ),
                            child: const SizedBox.square(dimension: 9),
                          ),
                          Text(
                            l10n.coreStageDuration(
                              gnStageName(stage, l10n),
                              gnFormatDuration(_total(stage)),
                            ),
                            style: GnType.data.copyWith(color: gn.inkMuted),
                          ),
                        ],
                      ),
                  ],
                ),
              ],
            ),
    );
  }
}

class _StagePainter extends CustomPainter {
  const _StagePainter({
    required this.bars,
    required this.lanes,
    required this.colors,
  });

  final List<GnStageBar> bars;
  final List<SleepStage> lanes;
  final Map<SleepStage, Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final lane = size.height / lanes.length;
    for (final bar in bars) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            bar.left,
            lanes.indexOf(bar.stage) * lane + 2,
            bar.width,
            lane - 4,
          ),
          const Radius.circular(3),
        ),
        Paint()..color = colors[bar.stage]!,
      );
    }
  }

  @override
  bool shouldRepaint(_StagePainter old) =>
      old.bars.length != bars.length ||
      !_sameBars(old.bars) ||
      !listEquals(old.lanes, lanes) ||
      !mapEquals(old.colors, colors);

  bool _sameBars(List<GnStageBar> other) {
    for (var i = 0; i < bars.length; i++) {
      if (bars[i] != other[i]) return false;
    }
    return true;
  }
}
