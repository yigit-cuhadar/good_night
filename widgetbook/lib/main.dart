import 'package:forge_haptics/forge_haptics.dart';
import 'package:material_ui/material_ui.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/features/haptics/presentation/haptics.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'all_forms.dart';
import 'grid_addon.dart';
import 'main.directories.g.dart';

void main() => runApp(const AppWidgetbook());

/// The app's own components in every form and state of their studio cards,
/// in the one Night Garden theme.
@widgetbook.App()
class AppWidgetbook extends StatelessWidget {
  const AppWidgetbook({super.key});

  /// The wheels' and the mood slider's ticks, felt on a device.
  static final _haptics = Haptics(KitHapticPlayer());

  @override
  Widget build(BuildContext context) => Widgetbook(
    directories: withAllForms(directories),
    // Widgetbook's material builder and theme addon still use the
    // deprecated package:flutter/material.dart types; these use material_ui.
    appBuilder: (context, child) => HapticsScope(
      haptics: _haptics,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        // The components' text is the app's own, in English here.
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Material(child: child),
      ),
    ),
    addons: [
      ThemeAddon<ThemeData>(
        themeBuilder: (context, theme, child) => Theme(
          data: theme,
          child: ColoredBox(
            color: theme.scaffoldBackgroundColor,
            child: DefaultTextStyle(
              style: theme.textTheme.bodyMedium!,
              child: child,
            ),
          ),
        ),
        themes: [WidgetbookTheme(name: 'Night Garden', data: gnTheme())],
      ),
      ViewportAddon([
        Viewports.none,
        IosViewports.iPhone13,
        IosViewports.iPhoneSE,
        AndroidViewports.samsungGalaxyS20,
      ]),
      TextScaleAddon(min: 1, max: 2, divisions: 4),
      SpacingGridAddon(),
    ],
  );
}
