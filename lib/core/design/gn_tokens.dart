import 'package:material_ui/material_ui.dart';

/// Spacing scale. Widgets use these instead of literal numbers.
abstract final class GnSpace {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;

  /// A page's side margin.
  static const double gutter = 18;
}

/// Corner radii.
abstract final class GnRadius {
  /// Small controls.
  static const double sm = 12;

  /// Rows, fields, tiles.
  static const double md = 16;

  /// Cards.
  static const double lg = 22;

  /// The top corners of a sheet, and a dialog.
  static const double sheet = 30;
}

/// The type scale of GoodNight Studio (Foundations › Yazı): Nunito, headings
/// and figures 800. Figures use tabular digits so times line up.
abstract final class GnType {
  static const family = 'Nunito';
  static const _tabular = [FontFeature.tabularFigures()];

  static const hero = TextStyle(
    fontFamily: family,
    fontSize: 30,
    height: 36 / 30,
    fontWeight: FontWeight.w800,
    letterSpacing: -.3,
  );
  static const pageTitle = TextStyle(
    fontFamily: family,
    fontSize: 17,
    height: 22 / 17,
    fontWeight: FontWeight.w800,
  );

  /// A score on its own.
  static const score = TextStyle(
    fontFamily: family,
    fontSize: 36,
    height: 38 / 36,
    fontWeight: FontWeight.w800,
    fontFeatures: _tabular,
  );
  static const heading = TextStyle(
    fontFamily: family,
    fontSize: 26,
    height: 32 / 26,
    fontWeight: FontWeight.w800,
  );
  static const title = TextStyle(
    fontFamily: family,
    fontSize: 16,
    height: 20 / 16,
    fontWeight: FontWeight.w800,
  );
  static const body = TextStyle(
    fontFamily: family,
    fontSize: 15,
    height: 21 / 15,
    fontWeight: FontWeight.w400,
  );
  static const bodySm = TextStyle(
    fontFamily: family,
    fontSize: 13,
    height: 18 / 13,
    fontWeight: FontWeight.w400,
  );
  static const label = TextStyle(
    fontFamily: family,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w700,
  );

  /// A large time or duration (NightTimes).
  static const time = TextStyle(
    fontFamily: family,
    fontSize: 30,
    height: 36 / 30,
    fontWeight: FontWeight.w800,
    fontFeatures: _tabular,
  );
  static const dataLg = TextStyle(
    fontFamily: family,
    fontSize: 22,
    height: 26 / 22,
    fontWeight: FontWeight.w800,
    fontFeatures: _tabular,
  );
  static const data = TextStyle(
    fontFamily: family,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w400,
    fontFeatures: _tabular,
  );
  static const button = TextStyle(
    fontFamily: family,
    fontSize: 17,
    height: 20 / 17,
    fontWeight: FontWeight.w800,
  );
}

/// Motion. Every animation checks [GnMotion.reduced] and stands still when
/// the system asks for less motion.
abstract final class GnMotion {
  /// Puff blending between states.
  static const blend = Duration(milliseconds: 400);

  /// The scene crossfading between dusk, night, dawn and day.
  static const phase = Duration(seconds: 2);

  /// Presses, toggles, a sheet rising.
  static const quick = Duration(milliseconds: 180);

  /// iOS's Reduce Motion sets `reduceMotion`; Android's animation scale
  /// and some platforms set `disableAnimations`.
  static bool reduced(BuildContext context) =>
      (MediaQuery.maybeReduceMotionOf(context) ?? false) ||
      (MediaQuery.maybeDisableAnimationsOf(context) ?? false);
}
