import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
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

  /// Keeps the report as it moves in and out of the replay.
  final _report = GlobalKey();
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
    final report = _Report(key: _report, ringKey: _ring, chartKey: _chart);
    final phone = MediaQuery(
      // The phone's status bar and home indicator.
      data: MediaQuery.of(context)
          .copyWith(padding: const EdgeInsets.only(top: 46, bottom: 34)),
      child: _playing
          ? ReplaySky(
              key: ValueKey(_run),
              title: context.l10n.coreTourNightTitle,
              bed: TourNight.bed,
              wake: TourNight.wake,
              moon: _moon,
              segments: TourNight.segments,
              sounds: [
                for (final (sound, at, length) in TourNight.sounds)
                  ReplaySound(sound, Duration(minutes: at), length),
              ],
              score: TourNight.score,
              ringKey: _ring,
              chartKey: _chart,
              onDone: _replayed,
              skippable: false,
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
                  child: Stack(
                    fit: StackFit.expand,
                    children: [phone, const _StatusBar()],
                  ),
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
  const _Report({super.key, required this.ringKey, required this.chartKey});

  final GlobalKey ringKey;
  final GlobalKey chartKey;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final l10n = context.l10n;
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
            title: l10n.coreTourNightTitle,
            onBack: () {},
            ring: KeyedSubtree(
              key: ringKey,
              child: GnScoreRing(
                score: TourNight.score,
                word: l10n.coreTourScoreWord,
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
                        text: l10n.coreTourSource,
                        link: l10n.coreTourHowWeMeasure,
                        onLink: () {},
                      ),
                      GnCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          spacing: 10,
                          children: [
                            header(
                              l10n.coreTourStages,
                              l10n.coreTourInBed(
                                gnFormatDuration(
                                  Duration(minutes: TourNight.minutes),
                                ),
                              ),
                            ),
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
                            header(l10n.coreSounds, l10n.coreClips(3)),
                            for (final (sound, length, at) in const [
                              (GnSound.snoring, Duration(minutes: 12), 180),
                              (GnSound.cough, null, 258),
                              (GnSound.snoring, Duration(minutes: 8), 330),
                            ])
                              GnListRow(
                                icon: GnIcons.play,
                                title: gnSoundName(sound, l10n),
                                value: [
                                  if (length != null) gnFormatDuration(length),
                                  clock(at),
                                ].join(' · '),
                              ),
                          ],
                        ),
                      ),
                      for (final pair in [
                        [
                          (
                            l10n.coreTourTimeAsleep,
                            gnFormatDuration(const Duration(minutes: 430)),
                          ),
                          (
                            l10n.coreTourFellAsleepIn,
                            gnFormatDuration(const Duration(minutes: 14)),
                          ),
                        ],
                        [
                          (l10n.coreTourEfficiency, l10n.coreSharePercent(97)),
                          (l10n.coreTourWokeUp, l10n.coreTimes(2)),
                        ],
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

/// The little phone's status bar, at a still 07:08.
class _StatusBar extends StatelessWidget {
  const _StatusBar();

  @override
  Widget build(BuildContext context) {
    const white = Color(0xFFFFFFFF);
    Widget bar(double height) => Container(
      width: 3,
      height: height,
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(1),
      ),
    );
    return Align(
      alignment: Alignment.topCenter,
      child: SizedBox(
        height: 50,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(36, 6, 30, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '07:08',
                style: GnType.label.copyWith(fontSize: 15, color: white),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                spacing: 3,
                children: [
                  bar(5),
                  bar(8),
                  bar(11),
                  Container(
                    width: 22,
                    height: 11,
                    margin: const EdgeInsets.only(left: 5),
                    padding: const EdgeInsets.fromLTRB(1.5, 1.5, 4, 1.5),
                    decoration: BoxDecoration(
                      border: Border.all(color: white, width: 1.5),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: white,
                        borderRadius: BorderRadius.circular(1),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
