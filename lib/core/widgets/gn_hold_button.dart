import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';

/// The Hold form of the button, which ends the night in Sleep mode: a dim
/// pill on the sleep ground. Holding runs [progress] forward and fills the
/// pill with soft amber from the left, reading "Keep holding…"; letting go
/// early runs it back. Full, it reads "Good morning" and calls
/// [onComplete]. A tap alone does nothing. [progress] belongs to the
/// caller, who may drive more from it (the scene) and sets its duration.
/// [bright] lifts the pill at rest for the ringing alarm's dawn.
class GnHoldButton extends StatefulWidget {
  const GnHoldButton({
    super.key,
    required this.progress,
    required this.onComplete,
    this.label,
    this.bright = false,
  });

  /// About two seconds long.
  final AnimationController progress;
  final VoidCallback onComplete;

  /// Hold to end night by default.
  final String? label;
  final bool bright;

  @override
  State<GnHoldButton> createState() => _GnHoldButtonState();
}

class _GnHoldButtonState extends State<GnHoldButton> {
  @override
  void initState() {
    super.initState();
    widget.progress.addStatusListener(_onStatus);
  }

  @override
  void didUpdateWidget(GnHoldButton old) {
    super.didUpdateWidget(old);
    if (old.progress == widget.progress) return;
    old.progress.removeStatusListener(_onStatus);
    widget.progress.addStatusListener(_onStatus);
  }

  @override
  void dispose() {
    widget.progress.removeStatusListener(_onStatus);
    super.dispose();
  }

  void _onStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) widget.onComplete();
  }

  void _press() {
    if (!widget.progress.isCompleted) widget.progress.forward();
  }

  void _release() {
    if (!widget.progress.isCompleted) widget.progress.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final l10n = context.l10n;
    final restLabel = widget.label ?? l10n.coreHoldLabel;
    return Semantics(
      button: true,
      label: restLabel,
      hint: l10n.coreHoldHint,
      onLongPress: () => widget.progress.value = 1,
      excludeSemantics: true,
      child: Listener(
        onPointerDown: (_) => _press(),
        onPointerUp: (_) => _release(),
        onPointerCancel: (_) => _release(),
        child: AnimatedBuilder(
          animation: widget.progress,
          builder: (context, _) {
            final value = widget.progress.value;
            final held = value > 0;
            final fill = c.accent.withValues(alpha: .45);
            final rest = widget.bright ? _lit : _dim;
            final label = widget.progress.isCompleted
                ? l10n.coreHoldDone
                : held
                ? l10n.coreHoldKeep
                : restLabel;
            return Container(
              height: 54,
              width: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: held
                      ? c.accent
                      : c.inkMuted.withValues(alpha: widget.bright ? .35 : .18),
                ),
                gradient: LinearGradient(
                  colors: [fill, fill, rest, rest],
                  stops: [0, value, value, 1],
                ),
              ),
              // A label longer than the pill is scaled down to stay
              // clear of its ends.
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  style: GnType.button.copyWith(
                    color: held || widget.bright
                        ? c.ink
                        : c.inkMuted.withValues(alpha: .55),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  static const _dim = Color(0x0AFFFFFF);
  static const _lit = Color(0x0FFFFFFF);
}
