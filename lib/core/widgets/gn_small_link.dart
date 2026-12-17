import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_tappable.dart';

/// A small muted text link with a full hit area, as under the paywall's
/// button (Restore, Terms, Privacy, Account). As wide as its label.
class GnSmallLink extends StatelessWidget {
  const GnSmallLink({super.key, required this.label, required this.onTap});

  final String label;

  /// Disabled while null.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GnTappable(
    onTap: onTap,
    child: SizedBox(
      height: GnHitArea.size,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Align(
          widthFactor: 1,
          child: Text(
            label,
            style: GnType.button.copyWith(
              fontSize: 13,
              color: context.gn.inkMuted,
            ),
          ),
        ),
      ),
    ),
  );
}

/// [GnSmallLink]s side by side, centred, wrapping onto a second line only
/// when they do not fit.
class GnLinkRow extends StatelessWidget {
  const GnLinkRow({super.key, required this.links});

  final List<Widget> links;

  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.center,
    crossAxisAlignment: WrapCrossAlignment.center,
    spacing: 4,
    children: links,
  );
}
