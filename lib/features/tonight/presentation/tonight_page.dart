import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_review/forge_review.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/on_resume.dart';
import '../../../core/widgets/gn_tappable.dart';
import '../../../core/widgets/widgets.dart';
import '../../night/domain/night.dart';
import '../../night/presentation/wake_target_sheet.dart';
import '../../onboarding/domain/sleep_plan.dart';
import '../../review/presentation/review_prompt.dart';
import '../../sun/presentation/morning_light_line.dart';
import '../../sun/presentation/sun_cubit.dart';
import '../../tracked_night/presentation/night_figures.dart';
import 'bed_target_sheet.dart';
import 'tonight_cubit.dart';
import 'tonight_moment.dart';

/// The Tonight tab: the scene and Puff for the time of day over tonight's
/// plan and Start sleep, or, in the morning, last night's card and the
/// morning light line. Without phone measurement the plan names where the
/// nights come from in place of Start sleep (WT A), read again on every
/// return to the app. The sky follows the app's [SunCubit], Puff the
/// sleeper's targets. Each launch and return to the app counts the day
/// for the review prompt, which may ask while Tonight is in front with
/// nothing over the tabs.
class TonightPage extends StatelessWidget {
  const TonightPage({super.key, this.now = DateTime.now});

  final DateTime Function() now;

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (_) =>
            TonightCubit(sl(), sl(), sl(), sl(), sl(), sl(), sl())..start(),
      ),
      BlocProvider(create: (_) => sl<ReviewPromptCubit>()),
    ],
    child: Builder(
      builder: (context) => OnResume(
        onResume: () {
          context.read<TonightCubit>().checkMeasurement();
          _opened(context);
        },
        child: BlocListener<TonightCubit, TonightState>(
          listenWhen: (before, now) =>
              now.saveFailure != null && now.saveFailure != before.saveFailure,
          listener: (context, _) => showGnSnackbar(
            context,
            context.l10n.tonightTargetsSaveFailed,
            kind: GnSnackbarKind.error,
          ),
          child: ReviewPromptListener(
            tab: Routes.home,
            child: _Tonight(now: now),
          ),
        ),
      ),
    ),
  );
}

/// After the frame, so a page the launch opens over the tabs is there
/// already.
void _opened(BuildContext context) =>
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!context.mounted) return;
      unawaited(
        context.read<ReviewPromptCubit>().opened(
          canAsk: reviewCanAsk(context, tab: Routes.home),
        ),
      );
    });

class _Tonight extends StatefulWidget {
  const _Tonight({required this.now});

  final DateTime Function() now;

  @override
  State<_Tonight> createState() => _TonightState();
}

class _TonightState extends State<_Tonight> {
  late var _now = widget.now();
  Timer? _timer;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // The timer may stand still while the app is away.
    _lifecycle = AppLifecycleListener(onResume: _tick);
    _scheduleNextMinute();
    _opened(context);
  }

  void _scheduleNextMinute() {
    _timer?.cancel();
    _timer = Timer(Duration(seconds: 60 - _now.second), _tick);
  }

  void _tick() {
    final day = _now.day;
    setState(() => _now = widget.now());
    // A new day follows a new pair of days.
    if (_now.day != day) context.read<TonightCubit>().start();
    _scheduleNextMinute();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = context.watch<TonightCubit>().state;
    final sun = context.watch<SunCubit>().state;
    final moment = TonightMoment.at(
      _now,
      bedtime: state.bedTime,
      wake: state.targets.wakeTime,
      sky: sun.sky,
    );
    final light = morningLight(
      _now,
      state.targets,
      state.window,
      state.nights,
      sun.on(_now),
    );
    final last = lastNight(_now, state.targets, state.window, state.nights);
    final morning =
        last != null &&
        showsLastNight(_now, state.targets, state.window, state.nights);
    return Column(
      children: [
        SceneHeader.home(
          phase: moment.phase,
          moon: moment.moon,
          arc: moment.arc,
          eyebrow: moment.weekday,
          title: switch (moment.greeting) {
            Greeting.morning => l10n.tonightGoodMorning,
            Greeting.afternoon => l10n.tonightGoodAfternoon,
            Greeting.evening => l10n.tonightGoodEvening,
          },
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
                        label: last.mood == null
                            ? l10n.tonightCheckIn
                            : l10n.tonightSeeNight,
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
                        source: _source(state.measurement, l10n),
                        // The stored targets first, so a pick never
                        // starts from the defaults.
                        onBedTap: !(state.targetsKnown && state.bedKnown)
                            ? null
                            : () async {
                                final cubit = context.read<TonightCubit>();
                                final bed = await pickBedTarget(
                                  context,
                                  state.bedTime,
                                  wake: state.targets.wakeTime,
                                  window: state.window,
                                );
                                if (bed != null) await cubit.setBed(bed);
                              },
                        onWakeTap: !state.targetsKnown
                            ? null
                            : () async {
                                final cubit = context.read<TonightCubit>();
                                final wake = await pickWakeTarget(
                                  context,
                                  state.targets.wakeTime,
                                );
                                if (wake != null) await cubit.setWake(wake);
                              },
                      ),
                      if (state.phoneMeasures)
                        GnButton(
                          label: l10n.tonightStartSleep,
                          fullWidth: true,
                          onPressed: () => context.push(Routes.nightSetup),
                        )
                      else
                        _NoPhoneNote(
                          watch: state.measurement.measured == Measured.watch,
                          onAllow: context.read<TonightCubit>().allowMicrophone,
                        ),
                    ],
            ),
          ),
        ),
      ],
    );
  }
}

/// The source line of nights from the watch alone: "Apple Watch · via
/// Apple Health" on iOS, "Your watch · via Health Connect" otherwise; null
/// while the phone measures or with no watch.
String? _source(Measurement measurement, AppLocalizations l10n) {
  if (measurement.measured != Measured.watch) return null;
  return measurement.watch == PlanWatch.appleWatch &&
          defaultTargetPlatform == TargetPlatform.iOS
      ? l10n.tonightSourceAppleWatch(healthSourceName)
      : l10n.tonightSourceWatch(healthSourceName);
}

/// Tonight's plan: the target bed and wake times, last night's score
/// beside the title, and [source] under a hairline when given. A tap on
/// either time opens its wheel ([onBedTap], [onWakeTap]; TT).
class _TonightCard extends StatelessWidget {
  const _TonightCard({
    required this.bedTime,
    required this.wakeTime,
    required this.lastNight,
    required this.source,
    required this.onBedTap,
    required this.onWakeTap,
  });

  /// Minutes after midnight.
  final int bedTime;
  final int wakeTime;
  final Night? lastNight;
  final String? source;

  /// Null until the stored targets are read.
  final VoidCallback? onBedTap;
  final VoidCallback? onWakeTap;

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
                  context.l10n.tonightTitle,
                  style: GnType.title.copyWith(color: context.gn.ink),
                ),
              ),
              if (last != null && last.scored)
                GnChip.status(
                  context.l10n.tonightLastNightScore(last.score.total),
                ),
            ],
          ),
          GnNightTimes(
            bed: clock(bedTime),
            wake: clock(wakeTime),
            onBedTap: onBedTap,
            onWakeTap: onWakeTap,
          ),
          if (source case final source?)
            DecoratedBox(
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: context.gn.line)),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: GnSourceNote(icon: GnIcons.watch, text: source),
              ),
            ),
        ],
      ),
    );
  }
}

/// In place of Start sleep while the microphone is refused: where the
/// nights come from ([watch], or the Journal) and "Allow the microphone",
/// which asks for it or opens the system settings (WT A).
class _NoPhoneNote extends StatelessWidget {
  const _NoPhoneNote({required this.watch, required this.onAllow});

  final bool watch;
  final VoidCallback onAllow;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final l10n = context.l10n;
    final link = l10n.tonightAllowMicrophone;
    final sentence = watch
        ? l10n.tonightNoPhoneWatch
        : l10n.tonightNoPhoneJournal;
    // The link's place in the sentence, which styles it apart.
    const marker = '\u0000';
    final [before, after] = sentence(marker).split(marker);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: GnTappable(
        onTap: onAllow,
        semanticLabel: sentence(link),
        child: Text.rich(
          TextSpan(
            text: before,
            children: [
              TextSpan(
                text: link,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: c.ink,
                  decoration: TextDecoration.underline,
                  decorationColor: c.accent,
                ),
              ),
              TextSpan(text: after),
            ],
          ),
          textAlign: TextAlign.center,
          style: GnType.bodySm.copyWith(color: c.inkMuted),
        ),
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
                    context.l10n.tonightLastNight,
                    style: GnType.title.copyWith(color: c.ink),
                  ),
                ),
                Text(
                  context.l10n.tonightTimeRange(
                    formatClock(context, night.localStart),
                    formatClock(context, night.localEnd),
                  ),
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
                      fact(
                        asleep,
                        night.hasStages
                            ? context.l10n.tonightAsleep
                            : context.l10n.tonightInBed,
                      ),
                      if (latency != null)
                        fact(
                          gnFormatDuration(Duration(minutes: latency)),
                          context.l10n.tonightToFallAsleep,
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
                  context.l10n.tonightEstimated,
                  style: GnType.bodySm.copyWith(color: c.inkMuted),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
