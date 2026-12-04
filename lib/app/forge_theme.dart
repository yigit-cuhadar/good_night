import 'package:forge_ui/forge_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../core/design/design.dart';

/// The pages and sheets forge packages ship (sign-in, the link sheet,
/// feedback, account deletion) are drawn in `forge_ui` and need its theme;
/// they show in Forge's dark theme until feature 16 rebuilds them in the
/// app's components. [GnColors] stays in, so app widgets under it still work.
class ForgeThemed extends StatelessWidget {
  const ForgeThemed({super.key, required this.child});

  final Widget child;

  static final _theme = () {
    final forge = ForgeTheme.dark();
    return forge.copyWith(
      extensions: [...forge.extensions.values, GnColors.night],
    );
  }();

  @override
  Widget build(BuildContext context) => Theme(data: _theme, child: child);
}
