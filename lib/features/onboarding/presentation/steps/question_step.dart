import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/widgets/widgets.dart';

/// A question of the dusk chapter as the studio lays it out: the
/// question, its line, the answers, then Continue at the bottom. Scrolls
/// when the screen is too short.
class QuestionStep extends StatelessWidget {
  const QuestionStep({
    super.key,
    required this.title,
    required this.subtitle,
    required this.children,
    required this.onContinue,
  });

  final String title;
  final String subtitle;
  final List<Widget> children;

  /// Null until the question is answered.
  final VoidCallback? onContinue;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            GnSpace.gutter,
            GnSpace.md,
            GnSpace.gutter,
            GnSpace.md,
          ),
          sliver: SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: GnSpace.xs),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 6,
                    children: [
                      Text(
                        title,
                        style: GnType.heading.copyWith(color: gn.ink),
                      ),
                      Text(
                        subtitle,
                        style: GnType.body.copyWith(color: gn.inkMuted),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                ...children,
                const Spacer(),
                const SizedBox(height: 12),
                GnButton(
                  label: 'Continue',
                  fullWidth: true,
                  onPressed: onContinue,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
