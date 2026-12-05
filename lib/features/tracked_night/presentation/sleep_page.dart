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
import '../domain/ended_night.dart';
import '../domain/tracked_night_usecases.dart';
import 'check_in_cubit.dart';
import 'check_in_view.dart';
import 'night_figures.dart';
import 'sleep_cubit.dart';

/// Sleep mode, dark and nearly still: the clock and the dim night scene
/// over the pill that ends the night. Holding it sets the moon and raises
/// the sun; full, the dawn fills the screen and Morning check-in opens on
/// it while the night is analysed behind it.
class SleepPage extends StatelessWidget {
  const SleepPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => SleepCubit(sl(), sl(), sl())..start(),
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
                  : _night(context, c),
            ),
          ),
        ),
      ),
    );
  }

  Widget _night(BuildContext context, GnColors c) {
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
                  child: Text(
                    formatClock(context, _now),
                    textAlign: TextAlign.center,
                    style: GnType.score.copyWith(
                      fontSize: 72,
                      height: 1,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -1.4,
                      color: c.ink.withValues(alpha: .34),
                    ),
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
