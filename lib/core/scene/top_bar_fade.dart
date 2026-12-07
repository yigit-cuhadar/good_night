import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../widgets/gn_tappable.dart';

/// The soft dark fade along a scene's top, behind its top bar, so the
/// round buttons read over the sun or moon (GoodNight Studio › SceneHeader,
/// TB C): the deep ground at 75% under the status bar, fading to nothing
/// [below] the bar. Sized from the safe area and the bar's buttons, so it
/// covers the bar on every device. Place it over the scene and under the
/// bar, at the scene's top.
class TopBarFade extends StatelessWidget {
  const TopBarFade({super.key});

  /// How far past the bar's buttons the fade runs.
  static const below = 28.0;

  /// The fade's height: the safe area, the bar's 6 px inset, its buttons
  /// and [below].
  static double heightOf(BuildContext context) =>
      MediaQuery.paddingOf(context).top + 6 + GnHitArea.size + below;

  @override
  Widget build(BuildContext context) {
    final deep = context.gn.groundDeep;
    return IgnorePointer(
      child: SizedBox(
        height: heightOf(context),
        width: double.infinity,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [deep.withValues(alpha: .75), deep.withValues(alpha: 0)],
            ),
          ),
        ),
      ),
    );
  }
}
