import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/widgets/widgets.dart';

/// An onboarding step's page: [content] scrolls in a column between the
/// side margins, and [actions] stay pinned under it ([BottomActions]).
/// [actions] may instead be an [AskPanel], which rises from the bottom.
class StepLayout extends StatelessWidget {
  const StepLayout({super.key, required this.content, required this.actions});

  final List<Widget> content;
  final Widget actions;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Expanded(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            GnSpace.gutter,
            GnSpace.md,
            GnSpace.gutter,
            GnSpace.md,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: content,
          ),
        ),
      ),
      actions,
    ],
  );
}
