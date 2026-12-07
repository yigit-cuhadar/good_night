import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_time_format.dart';
import 'stage_chart.dart';

/// One stage's [share] (0-1) of a period's staged minutes and its minutes
/// on an average night.
typedef GnStageShare = ({SleepStage stage, double share, Duration average});

/// StageChart's shares form: one stacked bar of the stages, then a row per
/// stage with its share and its minutes on an average night.
class GnStageShares extends StatelessWidget {
  const GnStageShares({super.key, required this.shares});

  /// Top lane first, as [SleepStage] orders them.
  final List<GnStageShare> shares;

  static const names = {
    SleepStage.awake: 'Awake',
    SleepStage.rem: 'REM',
    SleepStage.light: 'Light',
    SleepStage.deep: 'Deep',
  };

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final colors = {
      SleepStage.awake: gn.stageAwake,
      SleepStage.rem: gn.stageRem,
      SleepStage.light: gn.stageLight,
      SleepStage.deep: gn.stageDeep,
    };
    String percent(double share) => '${(share * 100).round()} %';
    return Semantics(
      label: [
        for (final s in shares)
          '${names[s.stage]} ${percent(s.share)}, '
              '${gnFormatDuration(s.average)}',
      ].join('; '),
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              height: 16,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 2,
                children: [
                  for (final s in shares)
                    if (s.share > 0)
                      Expanded(
                        flex: (s.share * 1000).round().clamp(1, 1000),
                        child: ColoredBox(color: colors[s.stage]!),
                      ),
                ],
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 7,
            children: [
              for (final s in shares)
                Row(
                  spacing: 8,
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: colors[s.stage],
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: const SizedBox.square(dimension: 10),
                    ),
                    Expanded(
                      child: Text(
                        names[s.stage]!,
                        style: GnType.body.copyWith(
                          fontSize: 14,
                          color: gn.ink,
                        ),
                      ),
                    ),
                    Text(
                      percent(s.share),
                      style: GnType.body.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        fontFeatures: const [FontFeature.tabularFigures()],
                        color: gn.ink,
                      ),
                    ),
                    SizedBox(
                      width: 84,
                      child: Text(
                        gnFormatDuration(s.average),
                        textAlign: TextAlign.right,
                        style: GnType.bodySm.copyWith(color: gn.inkMuted),
                      ),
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
