import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/widgets/widgets.dart';

/// An onboarding step's page: [content] scrolls in a column between the
/// side margins, and [actions] stay pinned under it ([BottomActions]).
/// [actions] may instead be an [AskPanel], which rises from the bottom.
class StepLayout extends StatelessWidget {
  const StepLayout({super.key, required this.content, required this.actions})
    : _scrolls = true;

  /// A page that does not scroll: a [Flexible] in [content], a picture
  /// fitted with [BoxFit.scaleDown], gives up height so the rest shows on
  /// a short screen.
  const StepLayout.fitted({
    super.key,
    required this.content,
    required this.actions,
  }) : _scrolls = false;

  final List<Widget> content;
  final Widget actions;
  final bool _scrolls;

  static const _padding = EdgeInsets.fromLTRB(
    GnSpace.gutter,
    GnSpace.md,
    GnSpace.gutter,
    GnSpace.md,
  );

  @override
  Widget build(BuildContext context) {
    final column = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: content,
    );
    return LayoutBuilder(
      builder: (context, box) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _scrolls
                ? SingleChildScrollView(padding: _padding, child: column)
                : Padding(padding: _padding, child: column),
          ),
          // Buttons taller than the page (the largest text sizes on a small
          // phone) scroll.
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: box.maxHeight),
            child: SingleChildScrollView(
              clipBehavior: Clip.none,
              child: actions,
            ),
          ),
        ],
      ),
    );
  }
}
