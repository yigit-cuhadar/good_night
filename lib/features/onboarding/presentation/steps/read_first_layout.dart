import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/gn_tappable.dart';
import '../../../../core/widgets/widgets.dart';

/// A step whose [ask] comes only once the end of its text has been on
/// screen (CP1 A). When the text fits, the ask slides up as soon as the
/// story is [told] and pushes the text up with it, so that its end stays in
/// sight. When it does not, a round arrow stands in the ask's place until a
/// tap on it or a scroll brings the end.
///
/// An ask taller than half the screen (the largest text sizes) is not
/// pinned: it stands after the text, which then has the whole page, and
/// [content] is told so to give its text more room.
class ReadFirstLayout extends StatefulWidget {
  const ReadFirstLayout({
    super.key,
    required this.told,
    required this.content,
    required this.ask,
    required this.onAsk,
  });

  final bool told;
  final List<Widget> Function(BuildContext context, {required bool large})
  content;
  final List<Widget> ask;

  /// The ask starts to slide up over the page.
  final VoidCallback onAsk;

  @override
  State<ReadFirstLayout> createState() => _ReadFirstLayoutState();
}

class _ReadFirstLayoutState extends State<ReadFirstLayout> {
  final _scroll = ScrollController();

  /// Keeps the panel's slide as it changes place.
  final _panel = GlobalKey();
  var _read = false;
  var _leading = false;
  double _askHeight = 0;

  bool get _large => _askHeight > MediaQuery.sizeOf(context).height / 2;

  @override
  void didUpdateWidget(ReadFirstLayout old) {
    super.didUpdateWidget(old);
    if (widget.told && !old.told) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _look());
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// Asks once the text's end is on screen. Not while the arrow leads
  /// there: its scroll aims at where the end was before the ask took room.
  void _look() {
    if (!mounted || !widget.told || _read || _leading || _large) return;
    // One pixel for rounding: a screen reader brings the last line just to
    // the edge.
    if (_scroll.position.extentAfter > GnSpace.md + 1) return;
    setState(() => _read = true);
    widget.onAsk();
  }

  Future<void> _lead() async {
    if (_read || _leading) return;
    _leading = true;
    await _scroll.animateTo(
      _scroll.position.maxScrollExtent,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
    _leading = false;
    _look();
  }

  @override
  Widget build(BuildContext context) {
    final large = _large;
    final panel = AskPanel(
      key: _panel,
      shown: large ? widget.told : _read,
      onHeight: (height) => setState(() => _askHeight = height),
      children: widget.ask,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Stack(
            fit: StackFit.expand,
            children: [
              NotificationListener<Notification>(
                onNotification: (notification) {
                  if (notification is ScrollUpdateNotification ||
                      notification is ScrollMetricsNotification) {
                    _look();
                  }
                  return false;
                },
                // Not a SingleChildScrollView: it does not lay out again when
                // the physics move the page, so its extent goes stale.
                child: CustomScrollView(
                  controller: _scroll,
                  physics: const _KeepsEnd(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: GnSpace.gutter,
                              vertical: GnSpace.md,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: widget.content(context, large: large),
                            ),
                          ),
                          if (large) panel,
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
                child: AnimatedSwitcher(
                  duration: GnMotion.quick,
                  child: widget.told && !_read && !large
                      ? _MoreBelow(onTap: _lead)
                      : const SizedBox.shrink(),
                ),
              ),
            ],
          ),
        ),
        if (!large) panel,
      ],
    );
  }
}

/// Holds the text's bottom edge where it is when the page gets shorter, so
/// the rising ask pushes the text up instead of covering its end.
class _KeepsEnd extends ScrollPhysics {
  const _KeepsEnd({super.parent});

  @override
  _KeepsEnd applyTo(ScrollPhysics? ancestor) =>
      _KeepsEnd(parent: buildParent(ancestor));

  @override
  double adjustPositionForNewDimensions({
    required ScrollMetrics oldPosition,
    required ScrollMetrics newPosition,
    required bool isScrolling,
    required double velocity,
  }) {
    if (newPosition.viewportDimension >= oldPosition.viewportDimension) {
      return super.adjustPositionForNewDimensions(
        oldPosition: oldPosition,
        newPosition: newPosition,
        isScrolling: isScrolling,
        velocity: velocity,
      );
    }
    return newPosition.pixels +
        newPosition.maxScrollExtent -
        oldPosition.maxScrollExtent;
  }
}

/// The text fading out at the page's bottom under a round arrow that leads
/// to the rest.
class _MoreBelow extends StatelessWidget {
  const _MoreBelow({required this.onTap});

  final VoidCallback onTap;

  static const _size = 52.0;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final bottom = MediaQuery.paddingOf(context).bottom + 12;
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [gn.groundDeep.withValues(alpha: 0), gn.groundDeep],
                stops: const [0, .5],
              ),
            ),
            // The arrow stands on plain ground; the text fades above it.
            child: SizedBox(
              height: 2 * (bottom + _size),
              width: double.infinity,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(bottom: bottom),
          child: GnTappable(
            onTap: onTap,
            semanticLabel: context.l10n.onboardingConsentReadOn,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: gn.surface,
                border: Border.all(color: gn.lineStrong),
                shape: BoxShape.circle,
              ),
              child: SizedBox.square(
                dimension: _size,
                child: Center(
                  child: GnIcon(GnIcons.down, size: 24, color: gn.ink),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
