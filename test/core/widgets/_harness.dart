import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_haptics/forge_haptics.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/features/haptics/presentation/haptics.dart';
import 'package:material_ui/material_ui.dart';

/// A card's inner width on a 402-point phone: less the page's gutters
/// and the card's padding.
const gnCardWidth = 402.0 - 2 * GnSpace.gutter - 2 * 16;

/// Nunito's four weights, so that text is measured as the app draws it;
/// letters Nunito lacks (`spec/languages.md`) stay the test font's boxes.
Future<void> loadNunito(WidgetTester tester) => tester.runAsync(() {
  final loader = FontLoader('Nunito');
  for (final weight in ['Regular', 'SemiBold', 'Bold', 'ExtraBold']) {
    loader.addFont(rootBundle.load('assets/fonts/Nunito-$weight.ttf'));
  }
  return loader.load();
});

/// [child] under the Night Garden theme and the app's strings (in
/// [locale]'s language, English by default), 24-hour clock unless [use24h] is
/// false, its haptics played on [haptics] (a new fake by default).
Widget gnHarness(
  Widget child, {
  bool use24h = true,
  double width = 358,
  FakeHapticPlayer? haptics,
  Locale? locale,
}) => HapticsScope(
  haptics: Haptics(haptics ?? FakeHapticPlayer()),
  child: MaterialApp(
    theme: gnTheme(),
    locale: locale,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      ...GlobalMaterialLocalizations.delegates,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    builder: (context, app) => MediaQuery(
      data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: use24h),
      child: app!,
    ),
    home: Scaffold(
      body: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(width: width, child: child),
      ),
    ),
  ),
);
