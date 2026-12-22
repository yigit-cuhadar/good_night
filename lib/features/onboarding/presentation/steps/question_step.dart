import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/widgets.dart';
import 'step_layout.dart';

/// A question of the dusk chapter as the studio lays it out: the
/// question, its line and the answers, which scroll when the screen is
/// too short, and the action pinned at the bottom.
class QuestionStep extends StatelessWidget {
  const QuestionStep({
    super.key,
    required this.title,
    required this.subtitle,
    required this.children,
    required this.onContinue,
    this.action,
    this.note,
  });

  final String title;
  final String subtitle;
  final List<Widget> children;

  /// Continue when null.
  final String? action;

  /// Above the action, so it shows wherever the answers are scrolled: why the
  /// action is off.
  final Widget? note;

  /// Null until the question is answered.
  final VoidCallback? onContinue;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return StepLayout(
      content: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: GnSpace.xs),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 6,
            children: [
              Text(title, style: GnType.heading.copyWith(color: gn.ink)),
              Text(subtitle, style: GnType.body.copyWith(color: gn.inkMuted)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ...children,
      ],
      actions: BottomActions(
        children: [
          ?note,
          GnButton(
            label: action ?? context.l10n.onboardingContinue,
            fullWidth: true,
            onPressed: onContinue,
          ),
        ],
      ),
    );
  }
}
