import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/scene/replay_sky.dart';
import 'package:good_night/core/scene/scene_moon.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

const _night = [
  (SleepStage.awake, 14),
  (SleepStage.light, 35),
  (SleepStage.deep, 50),
  (SleepStage.light, 45),
  (SleepStage.awake, 3),
  (SleepStage.light, 40),
  (SleepStage.deep, 45),
  (SleepStage.light, 70),
  (SleepStage.deep, 30),
  (SleepStage.light, 90),
  (SleepStage.awake, 23),
];

final _segments = [
  for (final (stage, minutes) in _night)
    SleepSegment(stage, Duration(minutes: minutes)),
];

/// A stand-in report with the ring and the chart the replay lands on; the
/// replay starts again after it settles.
class _Replay extends StatefulWidget {
  const _Replay();

  @override
  State<_Replay> createState() => _ReplayState();
}

class _ReplayState extends State<_Replay> {
  final _ring = GlobalKey();
  final _chart = GlobalKey();
  var _run = 0;
  var _playing = true;

  @override
  Widget build(BuildContext context) {
    final report = ColoredBox(
      color: context.gn.ground,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 140, 18, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 24,
          children: [
            GnScoreRing(
              key: _ring,
              score: 82,
              word: 'Good',
              size: GnScoreRingSize.scene,
            ),
            GnStageChart(
              key: _chart,
              segments: _segments,
              start: const TimeOfDay(hour: 23, minute: 40),
            ),
          ],
        ),
      ),
    );
    return SizedBox(
      width: 390,
      height: 844,
      child: _playing
          ? ReplaySky(
              key: ValueKey(_run),
              title: 'Friday night',
              bed: DateTime.utc(2026, 12, 4, 23, 40),
              wake: DateTime.utc(2026, 12, 5, 7, 5),
              moon: const SceneMoon(lit: .2, litOnRight: false),
              segments: _segments,
              sounds: const [
                ReplaySound(
                  GnSound.talking,
                  Duration(minutes: 100),
                  Duration(seconds: 20),
                ),
                ReplaySound(
                  GnSound.snoring,
                  Duration(minutes: 180),
                  Duration(minutes: 12),
                ),
                ReplaySound(
                  GnSound.cough,
                  Duration(minutes: 258),
                  Duration(seconds: 5),
                ),
                ReplaySound(
                  GnSound.snoring,
                  Duration(minutes: 330),
                  Duration(minutes: 8),
                ),
                ReplaySound(
                  GnSound.noise,
                  Duration(minutes: 395),
                  Duration(seconds: 3),
                ),
              ],
              score: 82,
              ringKey: _ring,
              chartKey: _chart,
              onDone: () {
                setState(() => _playing = false);
                Future.delayed(const Duration(seconds: 2), () {
                  if (!mounted) return;
                  setState(() {
                    _playing = true;
                    _run++;
                  });
                });
              },
              child: report,
            )
          : report,
    );
  }
}

@widgetbook.UseCase(name: 'First opening', type: ReplaySky)
Widget replaySky(BuildContext context) => const _Replay();
