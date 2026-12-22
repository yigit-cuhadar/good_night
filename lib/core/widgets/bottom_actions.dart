import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_bottom_controls.dart';

/// A page's buttons pinned at its bottom, in the same place on every
/// onboarding step and the paywall: within the side margins and
/// [GnSpace.md] above the bottom inset, which its parent reaches.
class BottomActions extends StatelessWidget {
  const BottomActions({super.key, required this.children});

  final List<Widget> children;

  /// The room under the last button: the bottom inset and [GnSpace.md].
  static double bottom(BuildContext context) =>
      MediaQuery.paddingOf(context).bottom + GnSpace.md;

  @override
  Widget build(BuildContext context) => GnBottomControls(
    child: Padding(
      padding: EdgeInsets.fromLTRB(
        GnSpace.gutter,
        12,
        GnSpace.gutter,
        bottom(context),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: GnSpace.sm,
        children: children,
      ),
    ),
  );
}
