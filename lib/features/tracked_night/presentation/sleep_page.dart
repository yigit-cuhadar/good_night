import 'dart:async';
import 'dart:ui' show lerpDouble;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/scene/night_scene.dart';
import '../../../core/widgets/widgets.dart';
import '../../alarm/domain/alarm_entities.dart';
import '../../night_activity/presentation/night_lock_screen_cubit.dart';
import '../../soundscape/presentation/sleep_sounds_control.dart';
import '../../sun/presentation/sun_cubit.dart';
import '../domain/ended_night.dart';
import '../domain/tracked_night_usecases.dart';
import 'check_in_cubit.dart';
import 'check_in_view.dart';
import 'night_figures.dart';
import 'sleep_cubit.dart';

/// Sleep mode, dark and nearly still: the clock with tonight's alarm and
/// the sounds playing, and the dim night scene over the pill that ends the night. The night's moon
/// crosses from bedtime to the alarm (or the wake target); with the real
/// sun the scene rests on first light from an hour before waking or civil
/// dawn, and on the risen sun from sunrise ([sleepPhaseAt]). Holding it sets
/// the moon and raises the sun; full, the dawn fills the screen and
/// Morning check-in opens on it while the night is analysed behind it.
/// While the alarm rings or is snoozed, the same screen shows it with
/// Snooze and Hold to stop, which ends the night the same way. Tonight's
/// alarm shows on the lock screen meanwhile ([NightLockScreenCubit]).
class SleepPage extends StatelessWidget {
  const SleepPage({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (_) => SleepCubit(
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
        )..start(),
      ),
      // Tonight's alarm on the lock screen, from the first frame.
      BlocProvider(
        lazy: false,
        create: (context) =>
            NightLockScreenCubit(context.read<SleepCubit>(), sl(), sl(), sl()),
      ),
    ],
    child: const _Sleep(),
  );
}

class _Sleep extends StatefulWidget {
  const _Sleep();

  @override
  State<_Sleep> createState() => _SleepState();
}

class _SleepState extends State<_Sleep>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  late final _hold = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  );

  /// Once the night has ended, the dawn grows to fill the screen and then
  /// draws up into Morning check-in's header: one glide on one curve, so
  /// the sun rises without stopping between the two.
  late final _dawn = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1700),
  );
  late final _dawned = _dawn.drive(CurveTween(curve: Curves.easeInOutCubic));

  /// The share of [_dawn] spent filling the screen; the sun climbs about
  /// this share of its path there, so it keeps one speed.
  static const _fillShare = .3;
  var _now = DateTime.now();
  Timer? _timer;

  /// The alarm the ringing screen shows; see [build].
  AlarmInfo? _ringing;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _scheduleNextMinute();
  }

  void _scheduleNextMinute() {
    _timer = Timer(Duration(seconds: 60 - _now.second), () {
      setState(() => _now = DateTime.now());
      context.read<SleepCubit>().check();
      _scheduleNextMinute();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    setState(() => _now = DateTime.now());
    context.read<SleepCubit>().check();
    context.read<NightLockScreenCubit>().shown();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _hold.dispose();
    _dawn.dispose();
    super.dispose();
  }

  Future<void> _askShort(SleepState state) async {
    unawaited(_hold.reverse());
    final cubit = context.read<SleepCubit>();
    final minutes = _now.difference(state.startedAt ?? _now).inMinutes;
    final discard = await showGnDialog<bool>(
      context,
      art: const Puff(state: PuffState.concerned, size: 72),
      title: context.l10n.trackedNightShortTitle,
      message: context.l10n.trackedNightShortMessage(minutes),
      actionsBuilder: (dialogContext) => [
        GnButton(
          label: dialogContext.l10n.trackedNightDiscard,
          kind: GnButtonKind.danger,
          fullWidth: true,
          onPressed: () => Navigator.pop(dialogContext, true),
        ),
        GnButton(
          label: dialogContext.l10n.trackedNightKeepIt,
          kind: GnButtonKind.text,
          onPressed: () => Navigator.pop(dialogContext, false),
        ),
      ],
    );
    switch (discard) {
      case true:
        await cubit.discard();
      case false:
        cubit.keep();
      case null:
        cubit.resume();
    }
  }

  void _onPhase(BuildContext context, SleepState state) {
    switch (state.phase) {
      case SleepPhase.confirmShort:
        _askShort(state);
      case SleepPhase.ended:
        // Ended by itself, the scene still runs to dawn.
        _hold.forward().whenComplete(_dawn.forward);
      case SleepPhase.discarded:
        context.go(Routes.home);
      case SleepPhase.asleep when state.discardFailed:
        showGnSnackbar(
          context,
          context.l10n.trackedNightDiscardFailed,
          kind: GnSnackbarKind.error,
        );
      case SleepPhase.asleep || SleepPhase.discarding:
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final state = context.watch<SleepCubit>().state;
    // The ringing alarm stays on screen once the night it ended has ended,
    // so the dawn fills from it into the check-in.
    final alarm = state.alarm;
    if (state.phase == SleepPhase.asleep) {
      _ringing = (alarm?.sounding ?? false) ? alarm : null;
    } else if (state.phase != SleepPhase.ended) {
      _ringing = null;
    }
    final ringing = _ringing;
    return PopScope(
      canPop: false,
      child: BlocListener<SleepCubit, SleepState>(
        listenWhen: (before, now) => before.phase != now.phase,
        listener: _onPhase,
        child: Scaffold(
          backgroundColor: c.sleepGround,
          body: AnimatedBuilder(
            animation: _dawn,
            builder: (context, _) => AnimatedSwitcher(
              duration: const Duration(milliseconds: 600),
              // The docked dawn is the check-in's header to the pixel, so
              // it stays opaque under the check-in fading in over it.
              transitionBuilder: (child, animation) => child is _CheckIn
                  ? FadeTransition(opacity: animation, child: child)
                  : child,
              child: _dawn.isCompleted && state.ending != null
                  ? _CheckIn(
                      key: const ValueKey('check-in'),
                      ending: state.ending!,
                      start: state.startedAt,
                      end: state.endedAt!,
                    )
                  : _night(context, c, state, ringing),
            ),
          ),
        ),
      ),
    );
  }

  /// The scene at rest now: the sky by [sleepPhaseAt] and the moon's place
  /// by [moonArcAt] from the target bed time, both up to the alarm's time,
  /// or the wake target without one.
  Widget _scene(BuildContext context, SleepState state) {
    final alarm = state.alarm;
    final sun = context.watch<SunCubit>().state;
    final at = alarm == null || alarm.phase == AlarmPhase.none
        ? null
        : alarm.at?.toLocal();
    final targets = state.targets;
    return NightScene.rise(
      rise: _hold,
      phase: sleepPhaseAt(
        _now,
        sun.on(_now),
        wake: at == null ? targets.wakeTime : at.hour * 60 + at.minute,
      ),
      moon: SceneMoon.of(sun.moonAt(_now)),
      arc: moonArcAt(
        _now,
        bedtime: state.bedTime,
        wake: targets.wakeTime,
        end: at,
      ),
    );
  }

  /// Sleep mode's scene, clock and pill; while [ringing], the same screen
  /// says so and offers Snooze over Hold to stop.
  Widget _night(
    BuildContext context,
    GnColors c,
    SleepState state,
    AlarmInfo? ringing,
  ) {
    final alarm = state.alarm;
    final cubit = context.read<SleepCubit>();
    final snoozed = ringing?.phase == AlarmPhase.snoozed;
    return LayoutBuilder(
      key: ValueKey(ringing != null),
      builder: (context, box) {
        final height = box.maxHeight;
        return AnimatedBuilder(
          animation: Listenable.merge([_hold, _dawned]),
          builder: (context, _) {
            final held = _hold.value;
            final dawned = _dawned.value;
            final filled = (dawned / _fillShare).clamp(0.0, 1.0);
            final docked = ((dawned - _fillShare) / (1 - _fillShare)).clamp(
              0.0,
              1.0,
            );
            // Dim at rest (34%), brighter as it is held, full at dawn.
            final opacity = lerpDouble(.34 + .36 * held * held, 1, filled)!;
            final fade = lerpDouble(.3, 0, filled)!;
            // Rising from the bottom, then drawing up into the header.
            final scene = lerpDouble(
              lerpDouble(height * 456 / 844, height, filled),
              CheckInView.headerHeight,
              docked,
            )!;
            final words = 1 - const Interval(0, .35).transform(docked);
            return Stack(
              children: [
                Positioned.fill(
                  child: ColoredBox(color: c.ground.withValues(alpha: docked)),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: docked > 0 ? 0 : height - scene,
                  height: scene,
                  child: Opacity(
                    opacity: opacity,
                    child: ShaderMask(
                      blendMode: BlendMode.dstIn,
                      shaderCallback: (rect) => LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: const [Color(0x00000000), Color(0xFF000000)],
                        stops: [0, fade],
                      ).createShader(rect),
                      child: _scene(context, state),
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: height * 170 / 844,
                  child: Opacity(
                    opacity: words,
                    child: Column(
                      spacing: 12,
                      children: [
                        Text(
                          formatClock(context, _now),
                          textAlign: TextAlign.center,
                          style: _clockStyle.copyWith(
                            color: c.ink.withValues(
                              alpha: ringing == null
                                  ? .34
                                  : snoozed
                                  ? .6
                                  : 1,
                            ),
                          ),
                        ),
                        if (ringing != null)
                          _RingingLine(alarm: ringing)
                        else if (alarm != null)
                          _AlarmLine(alarm: alarm),
                        if (ringing == null) SleepSoundsControl(now: _now),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 24,
                  right: 24,
                  bottom: 44 + MediaQuery.paddingOf(context).bottom / 2,
                  child: GnBottomControls(
                    child: Opacity(
                      opacity: words,
                      child: ringing == null
                          ? GnHoldButton(
                              progress: _hold,
                              onComplete: cubit.held,
                            )
                          : _RingingPills(
                              alarm: ringing,
                              canSnooze: state.canSnooze,
                              hold: _hold,
                              onSnooze: cubit.snooze,
                              onStop: cubit.stopAlarm,
                            ),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

const _clockStyle = TextStyle(
  fontFamily: GnType.family,
  fontSize: 72,
  height: 1,
  fontWeight: FontWeight.w700,
  letterSpacing: -1.4,
  fontFeatures: [FontFeature.tabularFigures()],
);

/// Under Sleep mode's clock: "Wake up by 07:00" and "Smart from 06:30",
/// or "No alarm".
class _AlarmLine extends StatelessWidget {
  const _AlarmLine({required this.alarm});

  final AlarmInfo alarm;

  @override
  Widget build(BuildContext context) {
    final color = context.gn.inkMuted.withValues(alpha: .42);
    final style = GnType.bodySm.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w700,
      color: color,
    );
    final at = alarm.at;
    final window = alarm.window;
    if (at == null || alarm.phase == AlarmPhase.none) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 6,
        children: [
          GnIcon(GnIcons.alarm, size: 16, color: color),
          Text(context.l10n.trackedNightNoAlarm, style: style),
        ],
      );
    }
    final local = at.toLocal();
    return Column(
      spacing: 3,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 6,
          children: [
            GnIcon(GnIcons.alarm, size: 16, color: color),
            Text(
              context.l10n.trackedNightWakeUpByTime(
                formatClock(context, local),
              ),
              style: style,
            ),
          ],
        ),
        if (window != null)
          Opacity(
            opacity: .85,
            child: Text(
              context.l10n.trackedNightSmartFrom(
                formatClock(context, local.subtract(window)),
              ),
              style: style.copyWith(fontSize: 12),
            ),
          ),
      ],
    );
  }
}

/// Under the clock while the alarm rings with the app open (Studio ›
/// Alarm ringing): "Good morning" with when it was set and rang, or
/// "Snoozed" with when it rings again.
class _RingingLine extends StatelessWidget {
  const _RingingLine({required this.alarm});

  final AlarmInfo alarm;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final l10n = context.l10n;
    final snoozed = alarm.phase == AlarmPhase.snoozed;
    final at = alarm.at?.toLocal();
    final rangAt = alarm.rangAt?.toLocal();
    final again = alarm.ringsAgainAt?.toLocal();
    String clock(DateTime local) => formatClock(context, local);
    final line = snoozed
        ? again == null
              ? null
              : l10n.trackedNightRingsAgainAt(clock(again))
        : switch ((at, rangAt)) {
            (final at?, final rangAt?) => l10n.trackedNightWakeUpByRangAt(
              clock(at),
              clock(rangAt),
            ),
            (final at?, null) => l10n.trackedNightWakeUpByTime(clock(at)),
            (null, final rangAt?) => l10n.trackedNightRangAt(clock(rangAt)),
            (null, null) => null,
          };
    return Column(
      spacing: 6,
      children: [
        Text(
          snoozed ? l10n.trackedNightSnoozed : l10n.trackedNightGoodMorning,
          style: GnType.heading.copyWith(
            fontSize: 26,
            height: 32 / 26,
            fontWeight: FontWeight.w800,
            color: c.ink,
          ),
        ),
        if (line != null)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 6,
            children: [
              GnIcon(GnIcons.alarm, size: 16, color: c.inkMuted),
              Text(
                line,
                style: GnType.bodySm.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: c.inkMuted,
                ),
              ),
            ],
          ),
      ],
    );
  }
}

/// The ringing alarm's pills: Snooze (gone when it may not snooze and
/// while snoozed) over Hold to stop.
class _RingingPills extends StatelessWidget {
  const _RingingPills({
    required this.alarm,
    required this.canSnooze,
    required this.hold,
    required this.onSnooze,
    required this.onStop,
  });

  final AlarmInfo alarm;
  final bool canSnooze;
  final AnimationController hold;
  final VoidCallback onSnooze;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    final snoozed = alarm.phase == AlarmPhase.snoozed;
    final snooze = alarm.snooze;
    return Column(
      spacing: 14,
      children: [
        if (!snoozed && canSnooze && snooze != null)
          GnButton(
            label: context.l10n.trackedNightSnooze(gnFormatDuration(snooze)),
            fullWidth: true,
            onPressed: onSnooze,
          )
        else if (!snoozed)
          SizedBox(
            height: 44,
            child: Center(
              child: Text(
                context.l10n.trackedNightNoSnoozesLeft,
                style: GnType.bodySm.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: context.gn.inkMuted,
                ),
              ),
            ),
          ),
        GnHoldButton(
          progress: hold,
          onComplete: onStop,
          label: context.l10n.trackedNightHoldToStop,
          bright: true,
        ),
      ],
    );
  }
}

/// Morning check-in on the dawn, while [ending] finishes; then the report.
class _CheckIn extends StatelessWidget {
  const _CheckIn({
    super.key,
    required this.ending,
    required this.start,
    required this.end,
  });

  final Future<Result<EndedNight>> ending;
  final DateTime? start;
  final DateTime end;

  @override
  Widget build(BuildContext context) {
    final bed = start ?? end;
    return BlocProvider(
      create: (_) {
        var first = true;
        // The first load is the analysis already running; a retry after a
        // failure ends the night again.
        return CheckInCubit(
          () {
            if (!first) return sl<EndNight>()();
            first = false;
            return ending;
          },
          sl(),
          sl(),
        )..start();
      },
      child: ColoredBox(
        color: context.gn.ground,
        child: CheckInView(
          title: nightTitle(bed),
          start: bed,
          end: end,
          onDone: (ended) =>
              context.go(Routes.report(ended.night.day), extra: ended),
          onLeave: () => context.go(Routes.home),
        ),
      ),
    );
  }
}
