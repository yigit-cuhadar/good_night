import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/widgets/gn_tappable.dart';
import '../../../core/widgets/widgets.dart';
import '../../night/domain/night.dart';
import '../../sun/presentation/morning_light_line.dart';
import '../../sun/presentation/sun_cubit.dart';
import '../../tracked_night/presentation/night_figures.dart';
import 'tonight_cubit.dart';
import 'tonight_moment.dart';

/// The Tonight tab: the scene and Puff for the time of day over tonight's
/// plan and Start sleep, or, in the morning, last night's card and the
/// morning light line. The sky follows the app's [SunCubit], Puff the
/// sleeper's targets.
class TonightPage extends StatelessWidget {
  const TonightPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => TonightCubit(sl(), sl(), sl())..start(),
    child: const _Tonight(),
  );
}

class _Tonight extends StatefulWidget {
  const _Tonight();

  @override
  State<_Tonight> createState() => _TonightState();
}

class _TonightState extends State<_Tonight> {
  var _now = DateTime.now();
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _scheduleNextMinute();
  }

  void _scheduleNextMinute() {
    _timer = Timer(Duration(seconds: 60 - _now.second), () {
      final day = _now.day;
      setState(() => _now = DateTime.now());
      // A new day follows a new pair of days.
      if (_now.day != day) context.read<TonightCubit>().start();
      _scheduleNextMinute();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<TonightCubit>().state;
    final sun = context.watch<SunCubit>().state;
    final moment = TonightMoment.at(
      _now,
      bedtime: state.bedTime,
      wake: state.targets.wakeTime,
      sky: sun.sky,
    );
    final light = morningLight(_now, state.nights, sun.on(_now));
    final last = lastNight(_now, state.targets, state.nights);
    final morning = last != null && showsLastNight(_now, state.nights);
    return Column(
      children: [
        SceneHeader.home(
          phase: moment.phase,
          moon: moment.moon,
          arc: moment.arc,
          eyebrow: moment.weekday,
          title: moment.greeting,
          puff: morning ? last.puff : moment.puff,
          height: morning ? 318 : 392,
          onSettings: () => context.push(Routes.settings),
        ),
        // Scrolls when large text leaves too little room under the scene.
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              GnSpace.gutter,
              GnSpace.md,
              GnSpace.gutter,
              GnSpace.md,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: morning
                  ? [
                      _LastNightCard(night: last),
                      if (light != null)
                        MorningLightLine(
                          sun: light,
                          estimated: sun.estimated,
                          now: _now,
                        ),
                      GnButton(
                        label: last.mood == null ? 'Check in' : 'See my night',
                        fullWidth: true,
                        onPressed: () => context.push(
                          last.mood == null
                              ? Routes.checkIn(last.day)
                              : Routes.report(last.day),
                        ),
                      ),
                    ]
                  : [
                      _TonightCard(
                        bedTime: state.bedTime,
                        wakeTime: state.targets.wakeTime,
                        lastNight: last,
                      ),
                      GnButton(
                        label: 'Start sleep',
                        fullWidth: true,
                        onPressed: () => context.push(Routes.nightSetup),
                      ),
                    ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Tonight's plan: the target bed and wake times, and last night's score
/// beside the title.
class _TonightCard extends StatelessWidget {
  const _TonightCard({
    required this.bedTime,
    required this.wakeTime,
    required this.lastNight,
  });

  /// Minutes after midnight.
  final int bedTime;
  final int wakeTime;
  final Night? lastNight;

  @override
  Widget build(BuildContext context) {
    final last = lastNight;
    TimeOfDay clock(int minute) =>
        TimeOfDay(hour: minute ~/ 60, minute: minute % 60);
    return GnCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Tonight',
                  style: GnType.title.copyWith(color: context.gn.ink),
                ),
              ),
              if (last != null && last.scored)
                GnChip.status('Last night ${last.score.total}'),
            ],
          ),
          GnNightTimes(bed: clock(bedTime), wake: clock(wakeTime)),
        ],
      ),
    );
  }
}

/// Last night at a glance: score, time asleep, time to fall asleep and the
/// stages; a tap opens its report.
class _LastNightCard extends StatelessWidget {
  const _LastNightCard({required this.night});

  final Night night;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    Widget fact(String value, String label) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: GnType.title.copyWith(
            fontSize: 17,
            height: 21 / 17,
            color: c.ink,
          ),
        ),
        Text(
          label,
          style: GnType.label.copyWith(
            fontWeight: FontWeight.w400,
            color: c.inkMuted,
          ),
        ),
      ],
    );
    final asleep = gnFormatDuration(Duration(minutes: night.minutesAsleep));
    final latency = night.latencyMinutes;
    return GnTappable(
      onTap: () => context.push(Routes.report(night.day)),
      child: GnCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Last night',
                    style: GnType.title.copyWith(color: c.ink),
                  ),
                ),
                Text(
                  '${formatClock(context, night.localStart)} – '
                  '${formatClock(context, night.localEnd)}',
                  style: GnType.bodySm.copyWith(color: c.inkMuted),
                ),
              ],
            ),
            Row(
              spacing: 16,
              children: [
                night.ring(GnScoreRingSize.card),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 7,
                    children: [
                      fact(asleep, night.hasStages ? 'asleep' : 'in bed'),
                      if (latency != null)
                        fact(
                          gnFormatDuration(Duration(minutes: latency)),
                          'to fall asleep',
                        ),
                    ],
                  ),
                ),
              ],
            ),
            if (night.hasStages) ...[
              GnStageChart(
                segments: night.segments,
                start: clockOf(night.localStart),
                compact: true,
              ),
              if (night.source == NightSource.phone)
                Text(
                  'Estimated from the phone',
                  style: GnType.bodySm.copyWith(color: c.inkMuted),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
