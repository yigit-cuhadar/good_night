import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../mascot/puff.dart';
import '../widgets/widgets.dart';
import 'replay_sky.dart';
import 'scene_moon.dart';
import 'scene_phase.dart';
import 'tour_night.dart';

/// A tour beat's small picture (GoodNight Studio › TourVignette), the
/// morning report's beat: the real replay of a night ([ReplaySky]) over
/// its report, in a phone at half size, 195 × 422. It loops while it
/// shows: the replay plays, the report rests [rest], and it plays again.
/// A tap does nothing to it.
class TourVignette extends StatefulWidget {
  const TourVignette({super.key});

  static const size = Size(195, 422);

  /// How long the settled report shows before the replay starts again.
  static const rest = Duration(milliseconds: 1680);

  @override
  State<TourVignette> createState() => _TourVignetteState();
}

/// The studio's waxing gibbous, over the tour night.
const _moon = SceneMoon(lit: .75, litOnRight: true);

class _TourVignetteState extends State<TourVignette> {
  final _ring = GlobalKey();
  final _chart = GlobalKey();
  var _run = 0;
  var _playing = true;
  Timer? _resting;

  void _replayed() {
    setState(() => _playing = false);
    _resting = Timer(TourVignette.rest, () {
      if (!mounted) return;
      setState(() {
        _playing = true;
        _run++;
      });
    });
  }

  @override
  void dispose() {
    _resting?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final report = _Report(ringKey: _ring, chartKey: _chart);
    final phone = MediaQuery(
      // The phone's status bar and home indicator.
      data: MediaQuery.of(context)
          .copyWith(padding: const EdgeInsets.only(top: 46, bottom: 34)),
      child: _playing
          ? ReplaySky(
              key: ValueKey(_run),
              title: TourNight.title,
              bed: TourNight.bed,
              wake: TourNight.wake,
              moon: _moon,
              segments: TourNight.segments,
              score: TourNight.score,
              ringKey: _ring,
              chartKey: _chart,
              onDone: _replayed,
              child: report,
            )
          : report,
    );
    return ExcludeSemantics(
      child: IgnorePointer(
        child: SizedBox.fromSize(
          size: TourVignette.size,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(23),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x40000000),
                  blurRadius: 20,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(23),
              child: FittedBox(
                fit: BoxFit.fill,
                child: SizedBox.fromSize(
                  size: TourVignette.size * 2,
                  child: phone,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The tour night's report, as the replay settles into it.
class _Report extends StatelessWidget {
  const _Report({required this.ringKey, required this.chartKey});

  final GlobalKey ringKey;
  final GlobalKey chartKey;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final muted = GnType.bodySm.copyWith(color: gn.inkMuted);
    final use24h = gnUse24h(context);
    String clock(int minutes) => gnFormatTime(
      TimeOfDay.fromDateTime(TourNight.bed.add(Duration(minutes: minutes))),
      use24h: use24h,
    );
    Widget header(String title, String note) => Row(
      children: [
        Expanded(
          child: Text(title, style: GnType.title.copyWith(color: gn.ink)),
        ),
        Text(note, style: muted),
      ],
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [gn.ground, gn.groundDeep],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SceneHeader.page(
            phase: ScenePhase.dawn,
            title: TourNight.title,
            onBack: () {},
            ring: KeyedSubtree(
              key: ringKey,
              child: const GnScoreRing(
                score: TourNight.score,
                word: 'Good',
                size: GnScoreRingSize.scene,
              ),
            ),
            puff: PuffState.happy,
          ),
          Expanded(
            child: ClipRect(
              child: OverflowBox(
                alignment: Alignment.topCenter,
                maxHeight: double.infinity,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    GnSpace.gutter,
                    GnSpace.md,
                    GnSpace.gutter,
                    0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 12,
                    children: [
                      GnSourceNote(
                        icon: GnIcons.info,
                        text: 'Phone · stages estimated',
                        link: 'How we measure',
                        onLink: () {},
                      ),
                      GnCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          spacing: 10,
                          children: [
                            header('Stages', '7 h 25 min in bed'),
                            KeyedSubtree(
                              key: chartKey,
                              child: GnStageChart(
                                segments: TourNight.segments,
                                start: TimeOfDay.fromDateTime(TourNight.bed),
                              ),
                            ),
                          ],
                        ),
                      ),
                      GnCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            header('Sounds', '3 clips'),
                            for (final (title, length, at) in const [
                              ('Snoring', '12 min', 180),
                              ('Cough', null, 258),
                              ('Snoring', '8 min', 330),
                            ])
                              GnListRow(
                                icon: GnIcons.play,
                                title: title,
                                value: [?length, clock(at)].join(' · '),
                              ),
                          ],
                        ),
                      ),
                      for (final pair in const [
                        [
                          ('Time asleep', '7 h 10 min'),
                          ('Fell asleep in', '14 min'),
                        ],
                        [('Efficiency', '97 %'), ('Woke up', '2 times')],
                      ])
                        Row(
                          spacing: 10,
                          children: [
                            for (final (label, value) in pair)
                              Expanded(
                                child: GnMetric(label: label, value: value),
                              ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
