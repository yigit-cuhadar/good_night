import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_tappable.dart';

/// A small muted text link with a full hit area, as under the paywall's
/// button (Restore, Terms, Privacy, Account).
class GnSmallLink extends StatelessWidget {
  const GnSmallLink({super.key, required this.label, required this.onTap});

  final String label;

  /// Disabled while null.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GnTappable(
    onTap: onTap,
    child: Container(
      height: GnHitArea.size,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      alignment: Alignment.center,
      child: Text(
        label,
        style: GnType.button.copyWith(fontSize: 13, color: context.gn.inkMuted),
      ),
    ),
  );
}
