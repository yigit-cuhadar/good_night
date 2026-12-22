import 'package:material_ui/material_ui.dart';

import 'gn_colors.dart';
import 'gn_tokens.dart';
import 'own_keyboard.dart';

/// The app's one theme: Night Garden, always dark (SPEC › Design). The
/// app's widgets read [GnColors] and [GnType]; the Material parts are set so
/// that anything Material draws (text selection, the keyboard) matches.
ThemeData gnTheme() {
  const c = GnColors.night;
  return ThemeData(
    brightness: Brightness.dark,
    fontFamily: GnType.family,
    scaffoldBackgroundColor: c.ground,
    canvasColor: c.ground,
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    colorScheme: ColorScheme.dark(
      primary: c.accent,
      onPrimary: c.onAccent,
      surface: c.ground,
      onSurface: c.ink,
      error: c.danger,
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: c.accent,
      selectionColor: c.accent.withValues(alpha: .35),
      selectionHandleColor: c.accent,
    ),
    textTheme: TextTheme(bodyMedium: GnType.body.copyWith(color: c.ink)),
    iconTheme: IconThemeData(color: c.ink, size: 22),
    pageTransitionsTheme: const GnPageTransitionsTheme(),
    // A sheet the app does not raise itself (the app gate's) draws only
    // its GnBottomSheet over the scrim.
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      modalBarrierColor: c.scrim,
    ),
    extensions: const [GnColors.night],
  );
}

extension GnThemeContext on BuildContext {
  /// The colour roles.
  GnColors get gn => Theme.of(this).extension<GnColors>()!;
}
