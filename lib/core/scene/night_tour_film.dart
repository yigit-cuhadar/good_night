import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../mascot/puff_motion.dart' show PuffKeys;
import '../widgets/gn_time_format.dart';
import '../widgets/sound_glyph.dart';
import '../widgets/stage_chart.dart';
import 'film.dart';
import 'mattress_cut.dart';
import 'scene_moon.dart';
import 'tour_night.dart';

/// Seconds of the night tour's first act, the measuring, and its second,
/// the sounds.
const measuringLength = 11.28;
const soundsLength = 13.16;

/// Seconds the sounds act takes to fade in over the measuring.
const _actFade = .4;

/// The measuring act's camera [t] seconds in: wide on the bed till
/// 2.16 s, then diving into the cut by 3.6 s.
MattressView measuringViewAt(double t) => MattressView.lerp(
  MattressView.wide,
  MattressView.cut,
  filmSpan(t, 2.16, 3.6),
);

/// How far the mattress has opened [t] seconds into the measuring act.
double measuringOpenAt(double t) => filmSpan(t, 2.4, 3.6);

/// When the rings spread from the phone, two with each breath, in
/// seconds into the measuring act.
const phoneRings = [1.28, 1.52, 5.28, 5.52, 9.28, 9.52];

/// The sounds act's camera [t] seconds in: in the cut till 0.28 s, then
/// pulling back to the sky over the bed by 1.4 s.
MattressView soundsViewAt(double t) => MattressView.lerp(
  MattressView.cut,
  MattressView.sky,
  filmSpan(t, .28, 1.4),
);

/// The "Breathing, movement → Stages" card [t] seconds into the night
/// tour: how strongly it shows and how much of its lanes are drawn. It
/// fades in at 3.84-4.32 s, its lanes draw 4.08-8.64 s, and it fades out
/// 0.42-0.84 s into the sounds act.
({double opacity, double drawn}) stagesCardAt(double t) {
  if (t >= measuringLength) {
    return (opacity: 1 - filmSpan(t - measuringLength, .42, .84), drawn: 1);
  }
  return (
    opacity: filmSpan(t, 3.84, 4.32),
    drawn: filmSpan(t, 4.08, 8.64, Curves.linear),
  );
}

/// The born, risen and hanging places of the four sounds, on [filmFrame].
const _born = Offset(147, 376);
const _risen = [
  Offset(117.5, 316),
  Offset(157.5, 316),
  Offset(199.5, 316),
  Offset(233.5, 316),
];
const _hanging = [
  Offset(88, 196),
  Offset(168, 160),
  Offset(252, 204),
  Offset(320, 168),
];

/// Where the night's timeline runs, on [filmFrame].
const _timelineLeft = 30.0;
const _timelineWidth = 330.0;
const _landedY = 618.0;

/// Where sound [i] of [TourNight.sounds] lands on the timeline.
Offset soundLandsAt(int i) => Offset(
  _timelineLeft + _timelineWidth * TourNight.sounds[i].$2 / TourNight.minutes,
  _landedY,
);

/// Seconds into the sounds act when sound [i] is born at Puff, and when
/// it starts and ends landing on the timeline.
double soundBornAt(int i) => 1.4 + 1.4 * i;
double soundLandingAt(int i) => 7.56 + .84 * i;
double soundLandedAt(int i) => soundLandingAt(i) + .84;

/// Sound [i] [t] seconds into the sounds act, on [filmFrame]: born small
/// at Puff (30%), risen to 90% 0.42 s later and full size in the sky by
/// 1.4 s, hanging there, then landing on the timeline at its time,
/// shrinking to 72%.
({Offset at, double scale, double opacity}) soundGlyphAt(int i, double t) {
  final keys = _soundKeys[i];
  final born = soundBornAt(i);
  return (
    at: Offset(keys.x.at(t), keys.y.at(t)),
    scale: keys.scale.at(t),
    opacity: filmSpan(t, born, born + .42),
  );
}

/// Each sound's path and size over the act.
final _soundKeys = [
  for (var i = 0; i < TourNight.sounds.length; i++) _soundKeysOf(i),
];

({PuffKeys x, PuffKeys y, PuffKeys scale}) _soundKeysOf(int i) {
  final born = soundBornAt(i);
  final landing = soundLandingAt(i);
  final landed = soundLandedAt(i);
  final to = soundLandsAt(i);
  PuffKeys path(double Function(Offset) axis) => PuffKeys([
    (born, axis(_born)),
    (born + .42, axis(_risen[i])),
    (born + 1.4, axis(_hanging[i])),
    (landing, axis(_hanging[i])),
    (landed, axis(to)),
  ]);
  return (
    x: path((o) => o.dx),
    y: path((o) => o.dy),
    scale: PuffKeys([
      (born, .3),
      (born + .42, .9),
      (born + 1.4, 1),
      (landing, 1),
      (landed, .72),
    ]),
  );
}

/// The night tour's moments, in seconds into the film: a ring from the
/// phone with each of [phoneRings], and each sound landing on the
/// timeline (H2 A).
final nightTourMoments = [
  for (final at in phoneRings) (at, FilmMoment.phoneRing),
  for (var i = 0; i < TourNight.sounds.length; i++)
    (measuringLength + soundLandedAt(i), FilmMoment.soundLands),
];

/// How strongly each of an act's three captions shows [t] seconds in:
/// each fades in over [fade] at its time in [ins], and out at its time
/// in [outs] (the last stays).
List<double> _captions(
  double t,
  List<double> ins,
  List<double> outs,
  double fade,
) => [
  for (var i = 0; i < ins.length; i++)
    filmSpan(t, ins[i], ins[i] + fade, Curves.linear) *
        (i < outs.length
            ? 1 - filmSpan(t, outs[i], outs[i] + fade, Curves.linear)
            : 1),
];

/// How strongly each measuring caption shows [t] seconds into the act.
List<double> measuringCaptionsAt(double t) =>
    _captions(t, const [.06, 3.18, 6.78], const [2.64, 6.48], .18);

/// How strongly each sounds caption shows [t] seconds into the act.
List<double> soundsCaptionsAt(double t) =>
    _captions(t, const [.63, 4.27, 7.63], const [3.92, 7.0], .21);

const _measuringCaptions = [
  'Your phone rests on the mattress, by your pillow.',
  'It feels your even breathing and small movements.',
  'They become your sleep stages: light, deep, awake.',
];

const _soundsCaptions = [
  'The microphone hears the night, too.',
  'Snoring, a cough, a few words in your sleep.',
  'Each lands on your night, at its time.',
];

/// Onboarding's night tour (GoodNight Studio › MattressCut and
/// SoundGlyph, O14 A), two acts on the starry sky, 24.44 s in all. The
/// measuring: the camera dives into the mattress, the phone by the pillow
/// feels each of Puff's breaths as rings and the stages draw above. The
/// sounds: the night's sounds rise from Puff and land on its timeline.
/// [moon] stands in the window. A tap calls [onSkip] and jumps to the next
/// act, or ends the film in the second; [onDone] follows its end.
/// [onMoment] marks each ring and each landing, for their haptics.
class NightTourFilm extends StatefulWidget {
  const NightTourFilm({
    super.key,
    required this.moon,
    required this.onSkip,
    required this.onDone,
    this.onMoment,
  });

  final SceneMoon moon;
  final VoidCallback onSkip;
  final VoidCallback onDone;
  final ValueChanged<FilmMoment>? onMoment;

  static final length = Duration(
    microseconds: ((measuringLength + soundsLength) * 1e6).round(),
  );

  @override
  State<NightTourFilm> createState() => _NightTourFilmState();
}

class _NightTourFilmState extends State<NightTourFilm> {
  /// Where the measuring stopped when a tap skipped it.
  double? _skippedAt;

  double _skipTo(double t) {
    if (t >= measuringLength) return double.infinity;
    _skippedAt = t;
    return measuringLength;
  }

  @override
  Widget build(BuildContext context) => FilmPlayer(
    length: NightTourFilm.length,
    onSkip: widget.onSkip,
    onDone: widget.onDone,
    skipTo: _skipTo,
    moments: nightTourMoments,
    onMoment: widget.onMoment,
    builder: (context, seconds) => LayoutBuilder(
      builder: (context, box) => AnimatedBuilder(
        animation: seconds,
        builder: (context, _) {
          final t = seconds.value;
          final second = t - measuringLength;
          final secondIn = filmSpan(second, 0, _actFade, Curves.linear);
          return Stack(
            fit: StackFit.expand,
            children: [
              if (secondIn < 1)
                _Measuring(
                  t: math.min(t, _skippedAt ?? measuringLength),
                  box: box.biggest,
                  moon: widget.moon,
                ),
              if (second >= 0)
                Opacity(
                  opacity: secondIn,
                  child: _Sounds(
                    t: second,
                    box: box.biggest,
                    moon: widget.moon,
                    // A skipped measuring hands over its card as it was.
                    card: _skippedAt == null ? null : stagesCardAt(_skippedAt!),
                  ),
                ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 40,
                child: Opacity(
                  opacity: filmSpan(t, 0, .12, Curves.linear),
                  child: const FilmSkipHint(),
                ),
              ),
            ],
          );
        },
      ),
    ),
  );
}

class _Measuring extends StatelessWidget {
  const _Measuring({required this.t, required this.box, required this.moon});

  final double t;
  final Size box;
  final SceneMoon moon;

  @override
  Widget build(BuildContext context) {
    final card = stagesCardAt(t);
    return Stack(
      fit: StackFit.expand,
      children: [
        MattressCut(
          view: measuringViewAt(t),
          open: measuringOpenAt(t),
          moon: moon,
          rings: [for (final at in phoneRings) ?phoneRingAt(t - at)],
        ),
        _StagesCard(box: box, opacity: card.opacity, drawn: card.drawn),
        _Captions(
          box: box,
          lines: _measuringCaptions,
          shown: measuringCaptionsAt(t),
        ),
      ],
    );
  }
}

class _Sounds extends StatelessWidget {
  const _Sounds({
    required this.t,
    required this.box,
    required this.moon,
    required this.card,
  });

  final double t;
  final Size box;
  final SceneMoon moon;

  /// The card as far as it had come, when the measuring was skipped.
  final ({double opacity, double drawn})? card;

  @override
  Widget build(BuildContext context) {
    final own = stagesCardAt(measuringLength + t);
    final card = (
      opacity: math.min(own.opacity, this.card?.opacity ?? 1),
      drawn: math.min(own.drawn, this.card?.drawn ?? 1),
    );
    final fit = filmFit(box);
    return Stack(
      fit: StackFit.expand,
      children: [
        MattressCut(view: soundsViewAt(t), open: 1, moon: moon),
        _StagesCard(box: box, opacity: card.opacity, drawn: card.drawn),
        _Timeline(box: box, opacity: filmSpan(t, 6.79, 7, Curves.linear)),
        for (var i = 0; i < TourNight.sounds.length; i++)
          if (soundGlyphAt(i, t) case final g when g.opacity > 0)
            Positioned.fromRect(
              rect: Rect.fromCenter(
                center: filmPoint(box, g.at),
                width: 56,
                height: 56,
              ),
              child: Opacity(
                opacity: g.opacity,
                child: Transform.scale(
                  scale: g.scale * fit.scale,
                  child: _Glyph(TourNight.sounds[i].$1, t: t),
                ),
              ),
            ),
        _Captions(box: box, lines: _soundsCaptions, shown: soundsCaptionsAt(t)),
      ],
    );
  }
}

/// A sound's glyph; snoring's wave drifts 18 px left and back every 5 s.
class _Glyph extends StatelessWidget {
  const _Glyph(this.sound, {required this.t});

  final GnSound sound;
  final double t;

  @override
  Widget build(BuildContext context) {
    const glyph = 56.0;
    if (sound != GnSound.snoring) return GnSoundGlyph(sound, size: glyph);
    final phase = t % 5 / 2.5;
    final drift = Curves.easeInOut.transform(phase <= 1 ? phase : 2 - phase);
    return ClipRect(
      child: Transform.translate(
        offset: Offset(-18 * drift, 0),
        child: GnSoundGlyph(sound, size: glyph),
      ),
    );
  }
}

/// What the phone makes of the night: "Breathing, movement → Stages"
/// over the stage lanes, the left [drawn] of them shown.
class _StagesCard extends StatelessWidget {
  const _StagesCard({
    required this.box,
    required this.opacity,
    required this.drawn,
  });

  final Size box;
  final double opacity;
  final double drawn;

  @override
  Widget build(BuildContext context) {
    if (opacity <= 0) return const SizedBox.shrink();
    final gn = context.gn;
    final lane = GnType.data.copyWith(fontSize: 11, color: gn.inkMuted);
    final head = GnType.title.copyWith(fontSize: 14, color: gn.ink);
    return Positioned(
      left: 22,
      right: 22,
      top: filmPoint(box, const Offset(0, 112)).dy,
      child: Opacity(
        opacity: opacity,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: gn.surface.withValues(alpha: .8),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Row(
                  spacing: 8,
                  children: [
                    GnIcon(GnIcons.movement, size: 18, color: gn.stageLight),
                    Flexible(
                      child: Text(
                        'Breathing, movement',
                        style: head,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text('→', style: head.copyWith(color: gn.inkSubtle)),
                    Text('Stages', style: head),
                  ],
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    SizedBox(
                      width: 40,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (final name in ['Awake', 'Light', 'Deep'])
                            SizedBox(
                              height: 26,
                              child: Text(
                                name,
                                style: lane.copyWith(height: 22 / 11),
                              ),
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ClipRect(
                        clipper: _Reveal(drawn),
                        child: RepaintBoundary(
                          child: CustomPaint(
                            size: const Size.fromHeight(78),
                            painter: _LanesPainter(gn),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Shows the left [fraction] of its child.
class _Reveal extends CustomClipper<Rect> {
  const _Reveal(this.fraction);

  final double fraction;

  @override
  Rect getClip(Size size) =>
      Offset.zero & Size(size.width * fraction, size.height);

  @override
  bool shouldReclip(_Reveal old) => old.fraction != fraction;
}

/// The tour night's stages in their three lanes, filling the box.
class _LanesPainter extends CustomPainter {
  const _LanesPainter(this.c);

  final GnColors c;

  static const _lanes = [SleepStage.awake, SleepStage.light, SleepStage.deep];

  @override
  void paint(Canvas canvas, Size size) {
    final lane = size.height / _lanes.length;
    final colors = gnStageColors(c);
    for (final bar in gnStageBars(TourNight.segments, size.width)) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            bar.left,
            _lanes.indexOf(bar.stage) * lane + 2,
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
  bool shouldRepaint(_LanesPainter old) => old.c != c;
}

/// The night's timeline from bed to wake, which the sounds land on.
class _Timeline extends StatelessWidget {
  const _Timeline({required this.box, required this.opacity});

  final Size box;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    if (opacity <= 0) return const SizedBox.shrink();
    final gn = context.gn;
    final use24h = gnUse24h(context);
    final fit = filmFit(box);
    final top = filmPoint(box, const Offset(0, 640)).dy;
    final small = GnType.label.copyWith(fontSize: 11, color: gn.inkMuted);
    final times = [
      TimeOfDay.fromDateTime(TourNight.bed),
      gnNightMiddle(
        TimeOfDay.fromDateTime(TourNight.bed),
        TourNight.wake.difference(TourNight.bed),
      ),
      TimeOfDay.fromDateTime(TourNight.wake),
    ];
    return Positioned.fill(
      child: Opacity(
        opacity: opacity,
        child: Stack(
          children: [
            Positioned(
              left: _timelineLeft * fit.scale,
              width: _timelineWidth * fit.scale,
              top: top,
              height: 2,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: gn.lineStrong,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ),
            for (final (i, at) in times.indexed)
              Positioned(
                left: (_timelineLeft + _timelineWidth * i / 2) * fit.scale - 30,
                width: 60,
                top: top + 14,
                child: Text(
                  gnFormatTime(at, use24h: use24h),
                  textAlign: TextAlign.center,
                  style: small,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// An act's three captions in one place, each [shown] as strongly as its
/// entry.
class _Captions extends StatelessWidget {
  const _Captions({
    required this.box,
    required this.lines,
    required this.shown,
  });

  final Size box;
  final List<String> lines;
  final List<double> shown;

  @override
  Widget build(BuildContext context) {
    final style = GnType.title.copyWith(
      fontSize: 22,
      height: 30 / 22,
      color: context.gn.ink,
    );
    return Positioned(
      left: 24,
      right: 24,
      top: filmPoint(box, const Offset(0, 700)).dy,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          for (final (i, line) in lines.indexed)
            if (shown[i] > 0)
              Opacity(
                opacity: shown[i],
                child: Text(line, textAlign: TextAlign.center, style: style),
              ),
        ],
      ),
    );
  }
}
