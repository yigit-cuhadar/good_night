import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/mascot/puff.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../haptics/domain/haptic_moments.dart';
import '../../../haptics/presentation/haptics.dart';
import '../../../music_bed/presentation/music_bed_cubit.dart';
import '../listening_step_cubit.dart';
import '../onboarding_cubit.dart';

/// Step 11, the listening demo (GoodNight Studio › Onboarding ·
/// Listening): the ring arrives with its line, the microphone's ask slides
/// up, then Puff listens to the room. The music bed above, if any, fades
/// out while the microphone is open.
class ListeningStep extends StatelessWidget {
  const ListeningStep({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) =>
        sl<ListeningStepCubit>(param1: context.read<MusicBedCubit?>())..load(),
    child: BlocConsumer<ListeningStepCubit, ListeningStepState>(
      listenWhen: (before, now) =>
          now.failure != null && before.failure != now.failure,
      listener: (context, _) => showGnSnackbar(
        context,
        'Could not listen to your room.',
        actionLabel: 'Try again',
        onAction: context.read<ListeningStepCubit>().allow,
        error: true,
      ),
      builder: (context, state) => switch (state.phase) {
        ListeningPhase.ask ||
        ListeningPhase.asking ||
        ListeningPhase.failed => _Ask(state: state),
        _ => _Listening(state: state),
      },
    ),
  );
}

/// The studio's timings of the ring's arrival, in seconds into the act.
abstract final class _Arrival {
  static const ring = (from: .96, to: 2.64);
  static const text = (from: 2.64, to: 3.6);
  static const panel = (from: 5.52, to: 6.72);

  static const length = Duration(milliseconds: 6720);

  static double at(double seconds) => seconds / 6.72;

  static Interval of(({double from, double to}) span) =>
      Interval(at(span.from), at(span.to), curve: Curves.easeInOut);
}

/// The story, then the microphone's ask.
class _Ask extends StatefulWidget {
  const _Ask({required this.state});

  final ListeningStepState state;

  @override
  State<_Ask> createState() => _AskState();
}

class _AskState extends State<_Ask> with SingleTickerProviderStateMixin {
  late final _arrival = AnimationController(
    vsync: this,
    duration: _Arrival.length,
  );
  late final _ring = _arrival.drive(
    CurveTween(curve: _Arrival.of(_Arrival.ring)),
  );
  late final _text = _arrival.drive(
    CurveTween(curve: _Arrival.of(_Arrival.text)),
  );
  late final _panel = _arrival.drive(
    CurveTween(curve: _Arrival.of(_Arrival.panel)),
  );
  var _panelFelt = false;

  @override
  void initState() {
    super.initState();
    _arrival
      ..addListener(_feelPanel)
      ..forward();
  }

  /// H8 B: a light tap as the ask starts sliding up.
  void _feelPanel() {
    if (_panelFelt || _arrival.value <= _Arrival.at(_Arrival.panel.from)) {
      return;
    }
    _panelFelt = true;
    unawaited(HapticsScope.of(context).play(const AskSlidesUp()));
  }

  @override
  void dispose() {
    _arrival.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final state = widget.state;
    final cubit = context.read<ListeningStepCubit>();
    final ios = Theme.of(context).platform == TargetPlatform.iOS;
    return Stack(
      fit: StackFit.expand,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: GnSpace.gutter),
          child: Column(
            children: [
              const SizedBox(height: 18),
              Flexible(
                child: AnimatedBuilder(
                  animation: _ring,
                  builder: (context, child) => Opacity(
                    opacity: _ring.value,
                    child: Transform.scale(
                      scale: 1.7 - .7 * _ring.value,
                      child: child,
                    ),
                  ),
                  child: const _Fit(
                    ListeningRing(pulsing: true, readout: false),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              AnimatedBuilder(
                animation: _text,
                builder: (context, child) => Opacity(
                  opacity: _text.value,
                  child: Transform.translate(
                    offset: Offset(0, 12 * (1 - _text.value)),
                    child: child,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      "Let's listen to your room",
                      textAlign: TextAlign.center,
                      style: GnType.heading.copyWith(color: gn.ink),
                    ),
                    const SizedBox(height: 6),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        'Try it now: say something, or clap. Watch the '
                        'level rise.',
                        textAlign: TextAlign.center,
                        style: GnType.body.copyWith(color: gn.inkMuted),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: AnimatedBuilder(
            animation: _panel,
            builder: (context, child) => Transform.translate(
              offset: Offset(0, 300 * (1 - _panel.value)),
              child: child,
            ),
            child: _AskPanel(
              busy: state.phase == ListeningPhase.asking,
              onAllow: cubit.allow,
              note: ios ? 'iOS asks next.' : 'Android asks next.',
              onContinue: state.phase == ListeningPhase.failed
                  ? context.read<OnboardingCubit>().next
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}

/// The microphone's ask over the bottom of the screen. [onContinue] moves
/// on without listening, once listening has failed.
class _AskPanel extends StatelessWidget {
  const _AskPanel({
    required this.busy,
    required this.onAllow,
    required this.note,
    required this.onContinue,
  });

  final bool busy;
  final VoidCallback onAllow;
  final String note;
  final VoidCallback? onContinue;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: gn.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x59080418),
            blurRadius: 30,
            offset: Offset(0, -10),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          GnSpace.gutter,
          GnSpace.gutter,
          GnSpace.gutter,
          BottomActions.bottom(context),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GnButton(
              label: 'Allow microphone',
              icon: GnIcons.mic,
              fullWidth: true,
              busy: busy,
              onPressed: onAllow,
            ),
            const SizedBox(height: GnSpace.sm),
            Text(
              note,
              textAlign: TextAlign.center,
              style: GnType.bodySm.copyWith(color: gn.inkMuted),
            ),
            if (onContinue case final onContinue?)
              GnButton(
                label: 'Continue',
                kind: GnButtonKind.text,
                onPressed: onContinue,
              ),
          ],
        ),
      ),
    );
  }
}

/// Listening, done or refused: the ring with its readout, its lines and
/// the step's button.
class _Listening extends StatelessWidget {
  const _Listening({required this.state});

  final ListeningStepState state;

  static String _clock(Duration elapsed) =>
      '${elapsed.inMinutes}:'
      '${(elapsed.inSeconds % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final cubit = context.read<ListeningStepCubit>();
    final next = context.read<OnboardingCubit>().next;
    final (title, line) = switch (state.phase) {
      ListeningPhase.done => (
        'Puff heard your room',
        'Your room rests at about ${state.level} dB. At night Puff notes '
            'what rises above it.',
      ),
      ListeningPhase.refused => (
        "Puff can't hear your room",
        "Without the microphone the phone can't hear your nights. You can "
            'allow it later in Settings.',
      ),
      _ when state.loud => (
        'That was loud!',
        'At night, sounds like this land on your report.',
      ),
      _ => ('Listening…', 'Quiet so far. Try a cough, or say hello.'),
    };
    final listening = state.phase == ListeningPhase.listening;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: GnSpace.gutter),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 18),
                Flexible(
                  child: _Fit(
                    ListeningRing(
                      level: state.level,
                      pulsing: state.phase != ListeningPhase.done,
                      puff: listening && !state.loud
                          ? PuffState.idle
                          : PuffState.happy,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: GnType.heading.copyWith(color: gn.ink),
                ),
                if (listening) ...[
                  const SizedBox(height: 12),
                  Text(
                    _clock(state.elapsed),
                    textAlign: TextAlign.center,
                    style: GnType.bodySm.copyWith(
                      color: gn.inkMuted,
                      fontWeight: FontWeight.w800,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    line,
                    textAlign: TextAlign.center,
                    style: GnType.body.copyWith(color: gn.inkMuted),
                  ),
                ),
              ],
            ),
          ),
        ),
        BottomActions(
          children: [
            if (listening)
              GnButton(
                label: 'Done listening',
                kind: GnButtonKind.secondary,
                fullWidth: true,
                onPressed: state.level == null ? null : cubit.done,
              )
            else
              GnButton(label: 'Continue', fullWidth: true, onPressed: next),
            if (state.phase == ListeningPhase.refused)
              GnButton(
                label: 'Open Settings',
                kind: GnButtonKind.text,
                onPressed: cubit.openSettings,
              ),
          ],
        ),
      ],
    );
  }
}

/// The ring at its size, smaller where the screen is short.
class _Fit extends StatelessWidget {
  const _Fit(this.ring);

  final Widget ring;

  @override
  Widget build(BuildContext context) =>
      FittedBox(fit: BoxFit.scaleDown, child: ring);
}
