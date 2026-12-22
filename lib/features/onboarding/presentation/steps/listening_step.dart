import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/mascot/puff.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../haptics/domain/haptic_moments.dart';
import '../../../haptics/presentation/haptics.dart';
import '../../../music_bed/presentation/music_bed_cubit.dart';
import '../../../sounds/domain/sound_event.dart';
import '../listening_step_cubit.dart';
import '../onboarding_cubit.dart';
import 'step_layout.dart';

/// Step 11, the listening demo (GoodNight Studio › Onboarding ·
/// Listening): the ring arrives with its line, the microphone's ask slides
/// up, then Puff listens to the room (L5 A). The music bed above, if any, fades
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
        context.l10n.onboardingListeningFailed,
        actionLabel: context.l10n.onboardingTryAgain,
        onAction: context.read<ListeningStepCubit>().allow,
        kind: GnSnackbarKind.error,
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
                  child: const _Fit(ListeningRing(pulsing: true)),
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
                      context.l10n.onboardingListeningTitle,
                      textAlign: TextAlign.center,
                      style: GnType.heading.copyWith(color: gn.ink),
                    ),
                    const SizedBox(height: 6),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        context.l10n.onboardingListeningTryIt,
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
            child: GnBottomControls(
              child: _AskPanel(
                busy: state.phase == ListeningPhase.asking,
                onAllow: cubit.allow,
                note: context.l10n.onboardingSystemAsksNext(
                  ios ? 'iOS' : 'Android',
                ),
                onContinue: state.phase == ListeningPhase.failed
                    ? context.read<OnboardingCubit>().next
                    : null,
              ),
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
              label: context.l10n.onboardingListeningAllow,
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
                label: context.l10n.onboardingContinue,
                kind: GnButtonKind.text,
                onPressed: onContinue,
              ),
          ],
        ),
      ),
    );
  }
}

/// Listening, done or refused (Studio › L5 A): the line, the ring with the
/// kinds of sound heard lit, the live level under it and the room's
/// resting level; Continue keeps the resting level for the plan.
class _Listening extends StatelessWidget {
  const _Listening({required this.state});

  final ListeningStepState state;

  static const _sounds = {
    SoundKind.snoring: GnSound.snoring,
    SoundKind.cough: GnSound.cough,
    SoundKind.speech: GnSound.talking,
    SoundKind.noise: GnSound.noise,
  };

  /// Ends the listening, then moves on with the resting level measured.
  static Future<void> _continue(BuildContext context) async {
    final listening = context.read<ListeningStepCubit>();
    final onboarding = context.read<OnboardingCubit>();
    await listening.done();
    final rest = listening.state.rest;
    await onboarding.next(
      answers: rest == null
          ? null
          : onboarding.state.answers.copyWith(roomRestDb: rest),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final cubit = context.read<ListeningStepCubit>();
    final l10n = context.l10n;
    final refused = state.phase == ListeningPhase.refused;
    final (title, line) = refused
        ? (
            l10n.onboardingListeningRefusedTitle,
            l10n.onboardingListeningRefusedBody,
          )
        : (l10n.onboardingListeningTitle, l10n.onboardingListeningPrompt);
    final level = state.level;
    final rest = state.rest;
    return StepLayout.fitted(
      content: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: GnType.heading.copyWith(color: gn.ink),
        ),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            line,
            textAlign: TextAlign.center,
            style: GnType.body.copyWith(color: gn.inkMuted),
          ),
        ),
        const SizedBox(height: 14),
        Flexible(
          child: _Fit(
            ListeningRing(
              kinds: {for (final kind in state.heard) _sounds[kind]!},
              resting: rest != null,
              pulsing: state.phase != ListeningPhase.done,
              puff:
                  state.phase == ListeningPhase.listening && state.heard.isEmpty
                  ? PuffState.idle
                  : PuffState.happy,
            ),
          ),
        ),
        const SizedBox(height: GnSpace.lg),
        Semantics(
          label: level == null
              ? l10n.onboardingRoomLevelUnknown
              : l10n.onboardingRoomLevel(level),
          excludeSemantics: true,
          child: Text(
            level == null
                ? l10n.onboardingLevelUnknown
                : l10n.onboardingLevel(level),
            textAlign: TextAlign.center,
            style: GnType.score.copyWith(
              fontSize: 46,
              height: 52 / 46,
              letterSpacing: -1,
              color: level == null ? gn.inkSubtle : gn.ink,
            ),
          ),
        ),
        if (!refused) ...[
          const SizedBox(height: GnSpace.md),
          Visibility.maintain(
            visible: rest != null,
            child: _RestCard(rest: rest ?? 0),
          ),
        ],
      ],
      actions: BottomActions(
        children: [
          GnButton(
            label: l10n.onboardingContinue,
            fullWidth: true,
            onPressed: () => _continue(context),
          ),
          if (refused)
            GnButton(
              label: l10n.onboardingOpenSettings,
              kind: GnButtonKind.text,
              onPressed: cubit.openSettings,
            ),
        ],
      ),
    );
  }
}

/// "Your room rests at 31 dB", beside the resting level's green dash.
class _RestCard extends StatelessWidget {
  const _RestCard({required this.rest});

  final int rest;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GnSpace.xs),
      child: GnCard(
        child: Row(
          children: [
            CustomPaint(
              size: const Size(26, 10),
              painter: _DashPainter(gn.success),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.onboardingRoomRests(rest),
                    style: GnType.title.copyWith(fontSize: 15, color: gn.ink),
                  ),
                  Text(
                    context.l10n.onboardingRoomRestsNote,
                    style: GnType.bodySm.copyWith(color: gn.inkMuted),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The resting level's mark: a short green dashed line.
class _DashPainter extends CustomPainter {
  const _DashPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2;
    final y = size.height / 2;
    for (var x = 0.0; x < size.width; x += 7) {
      canvas.drawLine(
        Offset(x, y),
        Offset(math.min(x + 3, size.width), y),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_DashPainter old) => old.color != color;
}

/// The ring at its size, smaller where the screen is short.
class _Fit extends StatelessWidget {
  const _Fit(this.ring);

  final Widget ring;

  @override
  Widget build(BuildContext context) =>
      FittedBox(fit: BoxFit.scaleDown, child: ring);
}
