import 'dart:async';
import 'dart:ui' show lerpDouble;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/scene/night_scene.dart';
import '../../../core/widgets/widgets.dart';
import '../../alarm/domain/alarm_entities.dart';
import '../domain/ended_night.dart';
import '../domain/tracked_night_usecases.dart';
import 'check_in_cubit.dart';
import 'check_in_view.dart';
import 'night_figures.dart';
import 'sleep_cubit.dart';

/// Sleep mode, dark and nearly still: the clock with tonight's alarm and
/// the dim night scene over the pill that ends the night. Holding it sets
/// the moon and raises the sun; full, the dawn fills the screen and
/// Morning check-in opens on it while the night is analysed behind it.
/// While the alarm rings or is snoozed, the dawn shows it with Snooze and
/// Hold to stop, which ends the night the same way.
class SleepPage extends StatelessWidget {
  const SleepPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => SleepCubit(sl(), sl(), sl(), sl(), sl(), sl())..start(),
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

  /// The dawn growing to fill the screen once the night has ended.
  late final _fill = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  );
  late final _filled = _fill.drive(CurveTween(curve: Curves.easeInOut));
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
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _hold.dispose();
    _fill.dispose();
    super.dispose();
  }

  Future<void> _askShort(SleepState state) async {
    unawaited(_hold.reverse());
    final cubit = context.read<SleepCubit>();
    final minutes = _now.difference(state.startedAt ?? _now).inMinutes;
    final discard = await showGnDialog<bool>(
      context,
      art: const Puff(state: PuffState.concerned, size: 72),
      title: 'A short one',
      message:
          '$minutes ${minutes == 1 ? 'minute is' : 'minutes is'} too short to '
          'measure a night. Discard it?',
      actionsBuilder: (dialogContext) => [
        GnButton(
          label: 'Discard',
          kind: GnButtonKind.danger,
          fullWidth: true,
          onPressed: () => Navigator.pop(dialogContext, true),
        ),
        GnButton(
          label: 'Keep it',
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
        _hold.forward().whenComplete(_fill.forward);
      case SleepPhase.discarded:
        context.go(Routes.home);
      case SleepPhase.asleep when state.discardFailed:
        showGnSnackbar(context, 'Could not discard the night.', error: true);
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
            animation: _fill,
            builder: (context, _) => AnimatedSwitcher(
              duration: const Duration(milliseconds: 600),
              child: _fill.isCompleted && state.ending != null
                  ? _CheckIn(
                      ending: state.ending!,
                      start: state.startedAt,
                      end: state.endedAt!,
                    )
                  : ringing != null
                  ? _Ringing(
                      alarm: ringing,
                      now: _now,
                      hold: _hold,
                      onSnooze: context.read<SleepCubit>().snooze,
                      onStop: context.read<SleepCubit>().stopAlarm,
                    )
                  : _night(context, c, state.alarm),
            ),
          ),
        ),
      ),
    );
  }

  Widget _night(BuildContext context, GnColors c, AlarmInfo? alarm) {
    final cubit = context.read<SleepCubit>();
    return LayoutBuilder(
      builder: (context, box) {
        final height = box.maxHeight;
        return AnimatedBuilder(
          animation: Listenable.merge([_hold, _filled]),
          builder: (context, _) {
            final held = _hold.value;
            final filled = _filled.value;
            // Dim at rest (34%), brighter as it is held, full at dawn.
            final opacity = lerpDouble(.34 + .36 * held * held, 1, filled)!;
            final fade = lerpDouble(.3, 0, filled)!;
            return Stack(
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: lerpDouble(height * 456 / 844, height, filled),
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
                      child: NightScene.rise(rise: _hold),
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: height * 170 / 844,
                  child: Column(
                    spacing: 12,
                    children: [
                      Text(
                        formatClock(context, _now),
                        textAlign: TextAlign.center,
                        style: _clockStyle.copyWith(
                          color: c.ink.withValues(alpha: .34),
                        ),
                      ),
                      if (alarm != null) _AlarmLine(alarm: alarm),
                    ],
                  ),
                ),
                Positioned(
                  left: 24,
                  right: 24,
                  bottom: 44 + MediaQuery.paddingOf(context).bottom / 2,
                  child: GnHoldButton(progress: _hold, onComplete: cubit.held),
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
          Text('No alarm', style: style),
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
            Text('Wake up by ${formatClock(context, local)}', style: style),
          ],
        ),
        if (window != null)
          Opacity(
            opacity: .85,
            child: Text(
              'Smart from ${formatClock(context, local.subtract(window))}',
              style: style.copyWith(fontSize: 12),
            ),
          ),
      ],
    );
  }
}

/// The alarm ringing or snoozed with the app open (Studio › Alarm
/// ringing): the dawn, the clock, "Good morning" and when it rang, Puff
/// waking, the Snooze pill (gone at the snooze limit) and Hold to stop;
/// snoozed, when it rings again.
class _Ringing extends StatelessWidget {
  const _Ringing({
    required this.alarm,
    required this.now,
    required this.hold,
    required this.onSnooze,
    required this.onStop,
  });

  final AlarmInfo alarm;
  final DateTime now;
  final AnimationController hold;
  final VoidCallback onSnooze;
  final VoidCallback onStop;

  /// The dawn's glow over the sleep ground (Studio › Alarm ringing).
  static const _glow = Color(0xFFF6BC90);

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final snoozed = alarm.phase == AlarmPhase.snoozed;
    final snooze = alarm.snooze;
    final at = alarm.at?.toLocal();
    final rangAt = alarm.rangAt?.toLocal();
    final again = alarm.ringsAgainAt?.toLocal();
    final line = snoozed
        ? again == null
              ? null
              : 'Rings again at ${formatClock(context, again)}'
        : [
            if (at != null) 'Wake up by ${formatClock(context, at)}',
            if (rangAt != null) 'rang at ${formatClock(context, rangAt)}',
          ].join(' · ');
    return LayoutBuilder(
      builder: (context, box) {
        final height = box.maxHeight;
        return Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(.44, .76),
                    radius: 1.1,
                    colors: [
                      _glow.withValues(alpha: snoozed ? .12 : .3),
                      _glow.withValues(alpha: 0),
                    ],
                    stops: const [0, .72],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: height * 456 / 844,
              child: Opacity(
                opacity: snoozed ? .5 : .78,
                child: ShaderMask(
                  blendMode: BlendMode.dstIn,
                  shaderCallback: (rect) => const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x00000000), Color(0xFF000000)],
                    stops: [0, .3],
                  ).createShader(rect),
                  child: const NightScene(phase: ScenePhase.dawn),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: height * 150 / 844,
              child: Column(
                children: [
                  Text(
                    formatClock(context, now),
                    textAlign: TextAlign.center,
                    style: _clockStyle.copyWith(
                      color: c.ink.withValues(alpha: snoozed ? .6 : 1),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    snoozed ? 'Snoozed' : 'Good morning',
                    style: GnType.heading.copyWith(
                      fontSize: 26,
                      height: 32 / 26,
                      fontWeight: FontWeight.w800,
                      color: c.ink,
                    ),
                  ),
                  if (line != null && line.isNotEmpty) ...[
                    const SizedBox(height: 6),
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
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: height * 548 / 844,
              child: Center(
                child: Puff(
                  state: snoozed ? PuffState.sleepy : PuffState.waking,
                  size: 120,
                ),
              ),
            ),
            Positioned(
              left: 24,
              right: 24,
              bottom: 44 + MediaQuery.paddingOf(context).bottom / 2,
              child: Column(
                spacing: 14,
                children: [
                  if (!snoozed && alarm.canSnooze && snooze != null)
                    GnButton(
                      label: 'Snooze ${snooze.inMinutes} min',
                      fullWidth: true,
                      onPressed: onSnooze,
                    )
                  else if (!snoozed)
                    SizedBox(
                      height: 44,
                      child: Center(
                        child: Text(
                          'No snoozes left',
                          style: GnType.bodySm.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: c.inkMuted,
                          ),
                        ),
                      ),
                    ),
                  GnHoldButton(
                    progress: hold,
                    onComplete: onStop,
                    label: 'Hold to stop',
                    bright: true,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Morning check-in on the dawn, while [ending] finishes; then the report.
class _CheckIn extends StatelessWidget {
  const _CheckIn({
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
        return CheckInCubit(() {
          if (!first) return sl<EndNight>()();
          first = false;
          return ending;
        }, sl())..start();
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
