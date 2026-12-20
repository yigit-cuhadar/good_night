import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'text_fit.dart';

/// The card a page puts its content in: the surface with a hairline and a
/// soft shadow. [glass] is the form over the scene only, where the scene
/// shows through a blur. [GnCard.loading] draws grey bars under a shimmer.
class GnCard extends StatelessWidget {
  const GnCard({
    super.key,
    required this.child,
    this.glass = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  });

  const GnCard.loading({super.key, this.glass = false})
    : child = const _CardSkeleton(),
      padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 14);

  final Widget child;
  final bool glass;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final radius = BorderRadius.circular(GnRadius.lg);
    final decoration = BoxDecoration(
      color: glass ? c.glass : c.surface,
      border: Border.all(color: c.line),
      borderRadius: radius,
    );
    final body = ClipRRect(
      borderRadius: radius,
      child: Padding(padding: padding, child: child),
    );
    if (glass) {
      return ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: DecoratedBox(decoration: decoration, child: body),
        ),
      );
    }
    return DecoratedBox(
      decoration: decoration.copyWith(
        boxShadow: const [
          BoxShadow(
            color: Color(0x59080418),
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: body,
    );
  }
}

/// A card's head: its [title] with a muted [note] at the end of its first
/// line. The note takes the room a one-line title leaves it; a longer one
/// wraps, and a title too long for the room beside the note wraps under
/// itself, the note staying on the first line with at most three fifths
/// of the width.
class GnCardHead extends StatelessWidget {
  const GnCardHead({super.key, required this.title, required this.note});

  final String title;
  final String note;

  static const _gap = 10.0;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final scaler = MediaQuery.textScalerOf(context);
    double line(TextStyle style) =>
        scaler.scale(style.fontSize!) * style.height!;
    final titleWidth = gnTextWidth(context, title, GnType.title).ceilToDouble();
    return LayoutBuilder(
      builder: (context, box) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: _gap,
        children: [
          Expanded(
            child: Text(title, style: GnType.title.copyWith(color: c.ink)),
          ),
          // Centred on the title's first line.
          Padding(
            padding: EdgeInsets.only(
              top: math.max(0, (line(GnType.title) - line(GnType.bodySm)) / 2),
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: math.max(
                  box.maxWidth * .6,
                  box.maxWidth - _gap - titleWidth,
                ),
              ),
              child: Text(
                note,
                textAlign: TextAlign.end,
                style: GnType.bodySm.copyWith(color: c.inkMuted),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A row of a [GnListCard] that may reach the card's edges: when
/// [fullWidth], the card leaves out its side padding and the row pads its
/// own content by [GnListCard.inset]. [GnSwipeAction] is one; a widget that
/// wraps one says so by implementing this too.
abstract interface class GnFullWidthRow {
  bool get fullWidth;
}

/// One [GnCard] of rows: [children] (usually [GnListRow]s) separated by
/// hairlines. A [GnFullWidthRow] row reaches the card's edges.
class GnListCard extends StatelessWidget {
  const GnListCard({super.key, required this.children});

  /// The rows' side padding.
  static const inset = 16.0;

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final line = context.gn.line;
    Widget padded(Widget child) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: inset),
      child: child,
    );
    return GnCard(
      padding: EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              padded(ColoredBox(color: line, child: const SizedBox(height: 1))),
            switch (children[i]) {
              final GnFullWidthRow row when row.fullWidth => children[i],
              final child => padded(child),
            },
          ],
        ],
      ),
    );
  }
}

/// A grey placeholder bar, [widthFactor] of the available width.
class GnSkeletonBar extends StatelessWidget {
  const GnSkeletonBar({
    super.key,
    this.widthFactor = 1,
    this.height = 12,
    this.radius = 6,
  });

  final double widthFactor;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) => FractionallySizedBox(
    widthFactor: widthFactor,
    alignment: AlignmentDirectional.centerStart,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: context.gn.surfaceSunken,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: SizedBox(height: height),
    ),
  );
}

class _CardSkeleton extends StatelessWidget {
  const _CardSkeleton();

  @override
  Widget build(BuildContext context) => const GnShimmer(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GnSkeletonBar(widthFactor: .4),
        SizedBox(height: 10),
        GnSkeletonBar(widthFactor: .9),
        SizedBox(height: 10),
        GnSkeletonBar(widthFactor: .7),
      ],
    ),
  );
}

/// A slow light sweep across [GnSkeletonBar]s; still under Reduce Motion.
class GnShimmer extends StatefulWidget {
  const GnShimmer({super.key, required this.child});

  final Widget child;

  @override
  State<GnShimmer> createState() => _GnShimmerState();
}

class _GnShimmerState extends State<GnShimmer>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final base = c.surfaceSunken;
    final light = Color.lerp(base, c.ink, .14)!;
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) => ShaderMask(
        blendMode: BlendMode.srcATop,
        shaderCallback: (rect) => LinearGradient(
          colors: [base, light, base],
          transform: _Sweep(_controller.value * 2 - 1),
        ).createShader(rect),
        child: child,
      ),
    );
  }
}

class _Sweep extends GradientTransform {
  const _Sweep(this.fraction);

  final double fraction;

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) =>
      Matrix4.translationValues(bounds.width * fraction, 0, 0);
}
