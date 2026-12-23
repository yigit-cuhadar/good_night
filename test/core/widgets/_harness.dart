import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_haptics/forge_haptics.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/core/widgets/gn_wheel.dart';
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

/// The smallest phone the app runs on, and its keyboard's height with the
/// suggestions.
const gnSmallPhone = Size(375, 667);
const gnKeyboard = 260.0;

/// The test on [gnSmallPhone], with a home indicator to lose under the
/// keyboard.
void useSmallPhone(WidgetTester tester) {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = gnSmallPhone
    ..viewPadding = const FakeViewPadding(top: 20, bottom: 34)
    ..padding = const FakeViewPadding(top: 20, bottom: 34);
  addTearDown(tester.view.reset);
}

/// Moves the keyboard to [height], as the engine tells it: over the home
/// indicator's padding.
Future<void> setKeyboard(WidgetTester tester, double height) async {
  tester.view
    ..viewInsets = FakeViewPadding(bottom: height)
    ..padding = FakeViewPadding(top: 20, bottom: math.max(0, 34 - height));
  await tester.pump();
  await tester.pump();
}

/// [child] under the Night Garden theme and the app's strings (in
/// [locale]'s language, English by default), 24-hour clock unless [use24h] is
/// false, its haptics played on [haptics] (a new fake by default).
Widget gnHarness(
  Widget child, {
  Key? key,
  bool use24h = true,
  double width = 358,
  FakeHapticPlayer? haptics,
  Locale? locale,
}) => HapticsScope(
  key: key,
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

/// Turns the page's [column]th wheel column by [rows], later ones up. The
/// sheet or page under it competes for the drag, whose slop is then lost to
/// the wheel.
Future<void> turnWheel(WidgetTester tester, int column, int rows) async {
  await tester.drag(
    find.byType(GnWheelColumn).at(column),
    Offset(0, -gnWheelRow * rows - kDragSlopDefault * rows.sign),
  );
  await tester.pumpAndSettle();
}
