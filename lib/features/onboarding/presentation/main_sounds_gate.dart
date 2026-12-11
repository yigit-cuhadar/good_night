import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/scene/film.dart';
import '../../../core/scene/opening_film.dart';
import '../../../core/scene/opening_wave.dart';
import '../../../core/widgets/widgets.dart';
import 'main_sounds_cubit.dart';

/// The onboarding behind its gate (Studio › OpeningWave, "Waiting for the
/// sounds", DL1 A, DL2 B): [child] once the main theme is on the device.
/// Until then the opening's first frame holds, its flat line filling with
/// the bytes landed; past 2 s a line says what it waits for, and a failure
/// dims the line and asks to try again. Nothing shows while it only
/// looks, so a launch with the sounds there goes straight on.
class MainSoundsGate extends StatelessWidget {
  const MainSoundsGate({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<MainSoundsCubit>()..start(),
    child: _Gate(child: child),
  );
}

class _Gate extends StatefulWidget {
  const _Gate({required this.child});

  final Widget child;

  @override
  State<_Gate> createState() => _GateState();
}

class _GateState extends State<_Gate> {
  /// The line has filled and its copy faded: the flow shows.
  var _open = false;

  /// The full line's last 300 ms, then the copy's 200 ms fade.
  static const _lineFull = Duration(milliseconds: 300);
  static const _copyOut = Duration(milliseconds: 200);

  var _leaving = false;

  Future<void> _leave(MainSoundsState state) async {
    if (state.status != MainSoundsStatus.ready || _leaving) return;
    _leaving = true;
    // Ready without waiting: nothing was shown.
    if (!_shown) return setState(() => _open = true);
    await Future<void>.delayed(_lineFull);
    if (!mounted) return;
    setState(() => _copyGone = true);
    await Future<void>.delayed(_copyOut);
    if (mounted) setState(() => _open = true);
  }

  /// The waiting frame was shown.
  var _shown = false;
  var _copyGone = false;

  @override
  Widget build(BuildContext context) {
    if (_open) return widget.child;
    return BlocConsumer<MainSoundsCubit, MainSoundsState>(
      listener: (context, state) => unawaited(_leave(state)),
      builder: (context, state) {
        _shown |=
            state.status == MainSoundsStatus.waiting ||
            state.status == MainSoundsStatus.failed;
        return Scaffold(
          backgroundColor: openingDark,
          body: state.status == MainSoundsStatus.checking
              ? const SizedBox.expand()
              : _Waiting(state: state, copyGone: _copyGone),
        );
      },
    );
  }
}

class _Waiting extends StatelessWidget {
  const _Waiting({required this.state, required this.copyGone});

  final MainSoundsState state;
  final bool copyGone;

  /// Where the line lies on [filmFrame], and the copy under it.
  static const _lineY = 470.0;
  static const _copyBelow = 24.0;

  @override
  Widget build(BuildContext context) {
    final failed = state.status == MainSoundsStatus.failed;
    final inset = MediaQuery.paddingOf(context).bottom;
    return LayoutBuilder(
      builder: (context, box) {
        final y = _lineY * box.maxHeight / filmFrame.height;
        return Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(
              child: TweenAnimationBuilder<double>(
                tween: Tween(end: state.landed),
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                builder: (context, landed, _) => CustomPaint(
                  painter: _Line(y: y, landed: landed, dimmed: failed),
                ),
              ),
            ),
            Positioned(
              left: 30,
              right: 30,
              top: y + _copyBelow,
              child: AnimatedOpacity(
                opacity: state.late && !failed && !copyGone ? 1 : 0,
                duration: copyGone
                    ? const Duration(milliseconds: 200)
                    : const Duration(milliseconds: 300),
                child: Text(
                  context.l10n.onboardingSoundsGathering,
                  textAlign: TextAlign.center,
                  style: GnType.body.copyWith(
                    fontSize: 15,
                    height: 21 / 15,
                    fontWeight: FontWeight.w700,
                    color: context.gn.inkMuted,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 18,
              right: 18,
              bottom: 26 + inset,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: animation.drive(
                      Tween(begin: const Offset(0, .15), end: Offset.zero),
                    ),
                    child: child,
                  ),
                ),
                child: failed
                    ? GnStatusView.noArt(
                        key: ValueKey(state.offline),
                        icon: state.offline ? GnIcons.offline : GnIcons.info,
                        title: state.offline
                            ? context.l10n.onboardingSoundsOfflineTitle
                            : context.l10n.onboardingSoundsFailedTitle,
                        message: state.offline
                            ? context.l10n.onboardingSoundsOfflineBody
                            : context.l10n.onboardingSoundsFailedBody,
                        actionLabel: context.l10n.onboardingTryAgain,
                        onAction: context.read<MainSoundsCubit>().retry,
                      )
                    : const SizedBox.shrink(),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// The flat line: all of it at 16 %, its [landed] share from the left lit
/// with the wave's glow, or at 45 % without it once [dimmed].
class _Line extends CustomPainter {
  const _Line({required this.y, required this.landed, required this.dimmed});

  final double y;
  final double landed;
  final bool dimmed;

  @override
  void paint(Canvas canvas, Size size) {
    Paint line(Color color, [double width = 2.2]) => Paint()
      ..color = color
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round;
    final from = Offset(0, y);
    canvas.drawLine(
      from,
      Offset(size.width, y),
      line(waveCool.withValues(alpha: .16)),
    );
    if (landed <= 0) return;
    final to = Offset(size.width * landed.clamp(0, 1), y);
    if (dimmed) {
      canvas.drawLine(from, to, line(waveCool.withValues(alpha: .45)));
      return;
    }
    canvas
      ..drawLine(
        from,
        to,
        line(waveCool.withValues(alpha: .7), 6)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
      )
      ..drawLine(from, to, line(waveCool));
  }

  @override
  bool shouldRepaint(_Line old) =>
      old.y != y || old.landed != landed || old.dimmed != dimmed;
}
