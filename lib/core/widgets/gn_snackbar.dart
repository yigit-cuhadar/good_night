import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_bottom_controls.dart';
import 'gn_tappable.dart';

/// What a snackbar tells: something done, something to know, something
/// that failed, or something removed, which an Undo may bring back.
enum GnSnackbarKind { success, info, error, removal }

/// The card a snackbar shows (`design/decisions.md` › Snackbar): its kind's
/// icon, the message and one optional action, on its own line when the two
/// do not fit. With an action, a ring round the icon shows the share of its
/// time [remaining]. [showGnSnackbar] raises it.
class GnSnackbar extends StatelessWidget {
  const GnSnackbar({
    super.key,
    required this.message,
    required this.kind,
    this.actionLabel,
    this.onAction,
    this.remaining = kAlwaysCompleteAnimation,
  }) : assert(
         (actionLabel == null) == (onAction == null),
         'An action needs both a label and a callback.',
       );

  final String message;
  final GnSnackbarKind kind;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Animation<double> remaining;

  static const _icon = 36.0;
  static const _gap = 12.0;
  static const _actionPadding = 16.0;

  /// The least room the message keeps beside the action.
  static const _messageWidth = 150.0;

  static final _messageStyle = GnType.body.copyWith(
    height: 20 / 15,
    fontWeight: FontWeight.w700,
  );
  static final _actionStyle = _messageStyle.copyWith(
    fontWeight: FontWeight.w800,
  );

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final row = Row(
      spacing: _gap,
      children: [
        _KindIcon(kind: kind, remaining: onAction == null ? null : remaining),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Text(message, style: _messageStyle.copyWith(color: c.ink)),
          ),
        ),
      ],
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [c.surfaceSunken, c.surface],
        ),
        borderRadius: BorderRadius.circular(GnRadius.lg),
        border: Border.all(color: c.lineStrong.withValues(alpha: .6)),
        boxShadow: [
          BoxShadow(
            color: c.scrim,
            offset: const Offset(0, 12),
            blurRadius: 32,
          ),
        ],
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 60),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: switch (actionLabel) {
            null => row,
            final label => LayoutBuilder(
              builder: (context, constraints) {
                final action = _action(c, label);
                return constraints.maxWidth >= _widthBeside(context, label)
                    ? Row(
                        spacing: _gap,
                        children: [
                          Expanded(child: row),
                          action,
                        ],
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          row,
                          Align(
                            alignment: AlignmentDirectional.centerEnd,
                            child: action,
                          ),
                        ],
                      );
              },
            ),
          },
        ),
      ),
    );
  }

  /// The width the message and the action need to share a line.
  double _widthBeside(BuildContext context, String label) {
    final scaler = MediaQuery.textScalerOf(context);
    final painter = TextPainter(
      text: TextSpan(
        text: label,
        style: DefaultTextStyle.of(context).style.merge(_actionStyle),
      ),
      textDirection: Directionality.of(context),
      textScaler: scaler,
      locale: Localizations.maybeLocaleOf(context),
    )..layout();
    final action = painter.width + 2 * _actionPadding;
    painter.dispose();
    return _icon + _gap + scaler.scale(_messageWidth) + _gap + action;
  }

  Widget _action(GnColors c, String label) => GnTappable(
    onTap: onAction,
    // The 36 high pill in its 44 high target.
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: DecoratedBox(
        decoration: ShapeDecoration(
          color: c.accentSoft,
          shape: StadiumBorder(
            side: BorderSide(color: c.accent.withValues(alpha: .3)),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: _actionPadding,
            vertical: 8,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: _actionStyle.copyWith(color: c.onAccentSoft),
          ),
        ),
      ),
    ),
  );
}

/// The kind's icon in its tinted circle, the time [remaining] round it.
class _KindIcon extends StatelessWidget {
  const _KindIcon({required this.kind, required this.remaining});

  final GnSnackbarKind kind;
  final Animation<double>? remaining;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final (icon, color, fill) = switch (kind) {
      GnSnackbarKind.success => (
        GnIcons.check,
        c.accent,
        c.accent.withValues(alpha: .2),
      ),
      GnSnackbarKind.info => (
        GnIcons.notice,
        c.inkMuted,
        c.stageLight.withValues(alpha: .24),
      ),
      GnSnackbarKind.error => (
        GnIcons.alert,
        c.danger,
        c.danger.withValues(alpha: .24),
      ),
      GnSnackbarKind.removal => (
        GnIcons.trash,
        c.inkMuted,
        c.stageLight.withValues(alpha: .24),
      ),
    };
    final circle = DecoratedBox(
      decoration: BoxDecoration(color: fill, shape: BoxShape.circle),
      child: SizedBox.square(
        dimension: GnSnackbar._icon,
        child: Center(child: GnIcon(icon, size: 20, color: color)),
      ),
    );
    return switch (remaining) {
      null => circle,
      final remaining => RepaintBoundary(
        child: CustomPaint(
          foregroundPainter: SnackbarRingPainter(
            remaining: remaining,
            color: c.accent,
            track: c.ink.withValues(alpha: .12),
          ),
          child: circle,
        ),
      ),
    };
  }
}

/// The ring round a snackbar's icon: [remaining] of it, from the top
/// clockwise, over its [track].
class SnackbarRingPainter extends CustomPainter {
  SnackbarRingPainter({
    required this.remaining,
    required this.color,
    required this.track,
  }) : super(repaint: remaining);

  final Animation<double> remaining;
  final Color color;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final ring = Rect.fromCircle(
      center: size.center(Offset.zero),
      radius: size.width / 2 + 1.5,
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    canvas.drawOval(ring, paint..color = track);
    if (remaining.value > 0) {
      canvas.drawArc(
        ring,
        -math.pi / 2,
        2 * math.pi * remaining.value,
        false,
        paint..color = color,
      );
    }
  }

  @override
  bool shouldRepaint(SnackbarRingPainter old) =>
      old.remaining != remaining || old.color != color || old.track != track;
}

/// Shows a [GnSnackbar] for four seconds at the page's bottom, above its
/// [GnBottomControls], the tab bar or the keyboard. The action dismisses it
/// and runs [onAction], once at most; it leaves with [context], whose page
/// the action needs, but for a removal's: that Undo has to work from the
/// next page too. While a screen reader is on, one with an action stays
/// until it is used, dismissed or, past its four seconds, followed by
/// another.
ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showGnSnackbar(
  BuildContext context,
  String message, {
  required GnSnackbarKind kind,
  String? actionLabel,
  VoidCallback? onAction,
}) {
  final messenger = ScaffoldMessenger.of(context);
  final queue = _Shown.queues[messenger] ??= [];
  final shown = _Shown(
    messenger,
    hasAction: onAction != null,
    raisedBy: onAction == null || kind == GnSnackbarKind.removal
        ? null
        : context,
  );
  queue.add(shown);
  if (queue.length > 1) queue.first.followed();
  final controller = messenger.showSnackBar(
    _FloatingSnackBar(
      shown: shown,
      card: (remaining) => GnSnackbar(
        message: message,
        kind: kind,
        actionLabel: actionLabel,
        onAction: onAction == null
            ? null
            : () {
                if (shown.hide()) onAction();
              },
        remaining: remaining,
      ),
    ),
    snackBarAnimationStyle: const AnimationStyle(
      duration: Duration(milliseconds: 250),
      reverseDuration: GnMotion.quick,
    ),
  );
  unawaited(controller.closed.whenComplete(() => queue.remove(shown)));
  return controller;
}

/// One snackbar from its call to its end, the same for each page showing it.
class _Shown extends ChangeNotifier {
  _Shown(this.messenger, {required this.hasAction, required this.raisedBy});

  /// Each messenger's, the one on screen first.
  static final queues = Expando<List<_Shown>>();

  final ScaffoldMessengerState messenger;
  final bool hasAction;

  /// It does not outlive this one's element.
  final BuildContext? raisedBy;

  Duration? _start;
  bool _hidden = false;

  /// Whether it stays past its time: a screen reader is on, and nothing
  /// waits behind it. Read without following the setting, as it is also
  /// asked for outside a build.
  bool get held =>
      hasAction &&
      !_hidden &&
      queues[messenger]!.length == 1 &&
      (messenger.context
              .getInheritedWidgetOfExactType<MediaQuery>()
              ?.data
              .accessibleNavigation ??
          false);

  /// Another waits behind it now, so it stays no longer than its time.
  void followed() => notifyListeners();

  static Duration get _now => SchedulerBinding.instance.currentFrameTimeStamp;

  void startTime() => _start ??= _now;

  /// The share of [length] gone, from 0 to 1.
  double gone(Duration length) => switch (_start) {
    null => 0,
    final start =>
      ((_now - start).inMicroseconds / length.inMicroseconds).clamp(0, 1),
  };

  /// Sends it away, the one on screen; false when that was done before.
  bool hide() {
    if (_hidden) return false;
    _hidden = true;
    messenger.hideCurrentSnackBar();
    return true;
  }
}

/// Material's snackbar as the messenger queues, times and announces it,
/// with a place, a look and a movement of its own: Material's clips the
/// card's shadow, takes the taps around it and stays where it came in.
class _FloatingSnackBar extends SnackBar {
  const _FloatingSnackBar({
    super.key,
    required this.shown,
    required this.card,
    super.animation,
  }) : super(
         content: const SizedBox.shrink(),
         behavior: SnackBarBehavior.floating,
         duration: const Duration(seconds: 4),
       );

  final _Shown shown;
  final Widget Function(Animation<double> remaining) card;

  /// Asked for when its time is up.
  @override
  bool get persist => shown.held;

  @override
  SnackBar withAnimation(Animation<double> newAnimation, {Key? fallbackKey}) =>
      _FloatingSnackBar(
        key: key ?? fallbackKey,
        shown: shown,
        card: card,
        animation: newAnimation,
      );

  @override
  State<SnackBar> createState() => _FloatingSnackBarState();
}

class _FloatingSnackBarState extends State<SnackBar>
    with SingleTickerProviderStateMixin {
  final _dismissible = UniqueKey();
  late final _bar = widget as _FloatingSnackBar;
  late final _shown = _bar.shown;
  late final _remaining = AnimationController(
    vsync: this,
    duration: _bar.duration,
    value: 1,
    // Reduce Motion shortens no snackbar's time.
    animationBehavior: AnimationBehavior.preserve,
  );
  late final _move = CurvedAnimation(
    parent: _bar.animation!,
    curve: const Cubic(.2, .8, .2, 1),
    reverseCurve: Curves.easeIn.flipped,
  );

  @override
  void initState() {
    super.initState();
    _bar.animation!.addStatusListener(_onMoved);
    _shown.addListener(_onFollowed);
    if (_shown.raisedBy != null) {
      WidgetsBinding.instance.addPostFrameCallback(_leaveWithPage);
    }
  }

  void _leaveWithPage(Duration _) {
    if (!mounted) return;
    if (_shown.raisedBy!.mounted) {
      WidgetsBinding.instance.addPostFrameCallback(_leaveWithPage);
    } else {
      _shown.hide();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    MediaQuery.accessibleNavigationOf(context);
    ModalRoute.isCurrentOf(context);
    _run();
  }

  @override
  void dispose() {
    _bar.animation!.removeStatusListener(_onMoved);
    _shown.removeListener(_onFollowed);
    _move.dispose();
    _remaining.dispose();
    super.dispose();
  }

  void _onMoved(AnimationStatus status) {
    if (status.isCompleted) _run();
  }

  void _onFollowed() => SchedulerBinding.instance.scheduleFrameCallback((_) {
    if (mounted) _run();
  });

  /// Runs the ring with the messenger's timer, which starts once the card
  /// has come in and no route lies over the messenger's own.
  void _run() {
    if (!_shown.hasAction || !_bar.animation!.isCompleted) return;
    final route = ModalRoute.of(_shown.messenger.context);
    if (route != null && !route.isCurrent) return;
    _shown.startTime();
    if (_shown.held) {
      _remaining.value = 1;
      return;
    }
    final gone = _shown.gone(_bar.duration);
    if (gone < 1) {
      _remaining.reverse(from: 1 - gone);
    } else {
      // Held past its time until now: the screen reader is off, or another
      // waits.
      _remaining.value = 0;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _shown.hide();
      });
    }
  }

  @override
  Widget build(BuildContext context) => AboveBottomControls(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(
        GnSpace.gutter,
        0,
        GnSpace.gutter,
        GnSpace.sm,
      ),
      child: Hero(
        tag: _shown,
        transitionOnUserGestures: true,
        child: Material(
          type: MaterialType.transparency,
          child: Semantics(
            container: true,
            liveRegion: true,
            onDismiss: () => _shown.messenger.removeCurrentSnackBar(
              reason: SnackBarClosedReason.dismiss,
            ),
            child: Dismissible(
              key: _dismissible,
              direction: DismissDirection.down,
              resizeDuration: null,
              onDismissed: (_) => _shown.messenger.removeCurrentSnackBar(
                reason: SnackBarClosedReason.swipe,
              ),
              child: FadeTransition(
                opacity: _move,
                child: AnimatedBuilder(
                  animation: _move,
                  builder: (context, child) => Transform.translate(
                    offset: Offset(0, 24 * (1 - _move.value)),
                    child: child,
                  ),
                  child: _bar.card(_remaining),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
