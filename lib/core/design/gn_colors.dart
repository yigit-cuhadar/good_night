import 'package:material_ui/material_ui.dart';

/// The colour roles of GoodNight Studio's Night Garden preset. Widgets name
/// roles, never colours; the scene and Puff draw with their own illustration
/// colours.
@immutable
class GnColors extends ThemeExtension<GnColors> {
  const GnColors({
    required this.ground,
    required this.groundDeep,
    required this.surface,
    required this.surfaceSunken,
    required this.glass,
    required this.scrim,
    required this.line,
    required this.lineStrong,
    required this.ink,
    required this.inkMuted,
    required this.inkSubtle,
    required this.accent,
    required this.onAccent,
    required this.accentSoft,
    required this.onAccentSoft,
    required this.success,
    required this.danger,
    required this.stageAwake,
    required this.stageLight,
    required this.stageDeep,
    required this.stageRem,
    required this.sleepGround,
  });

  /// Night Garden, the one appearance (SPEC › Design).
  static const night = GnColors(
    ground: Color(0xFF171235),
    groundDeep: Color(0xFF140F2E),
    surface: Color(0xFF272343),
    surfaceSunken: Color(0xFF352F55),
    glass: Color(0x8C171235),
    scrim: Color(0x9E080516),
    line: Color(0xFF3A3460),
    lineStrong: Color(0xFF6E6699),
    ink: Color(0xFFF5F1FF),
    inkMuted: Color(0xFFB7AEDA),
    inkSubtle: Color(0xFF9289BE),
    accent: Color(0xFFF4B56A),
    onAccent: Color(0xFF2A1A08),
    accentSoft: Color(0xFF3F2F3E),
    onAccentSoft: Color(0xFFF8D2A0),
    success: Color(0xFF7FCFA8),
    danger: Color(0xFFF28B82),
    stageAwake: Color(0xFFF4B56A),
    stageLight: Color(0xFF8E7CF0),
    stageDeep: Color(0xFF4B3BB0),
    // Drawn in the Insights canvas (I7, W3); not in the studio yet.
    stageRem: Color(0xFF7DB3F2),
    sleepGround: Color(0xFF05040C),
  );

  /// The page.
  final Color ground;

  /// The tab bar and sheets, a step below the ground.
  final Color groundDeep;

  /// Cards, rows and fields under the scene.
  final Color surface;

  /// Tracks, the wheel band, skeleton bars.
  final Color surfaceSunken;

  /// A card over the scene, which shows through.
  final Color glass;

  /// Behind sheets and dialogs.
  final Color scrim;
  final Color line;
  final Color lineStrong;
  final Color ink;
  final Color inkMuted;
  final Color inkSubtle;

  /// The one main action, the current tab, picked options, the score arc.
  final Color accent;
  final Color onAccent;
  final Color accentSoft;
  final Color onAccentSoft;

  /// A change for the better against the user's own average.
  final Color success;

  /// Errors, destructive actions, a change for the worse.
  final Color danger;
  final Color stageAwake;
  final Color stageLight;
  final Color stageDeep;

  /// A wearable's REM; the phone never measures it.
  final Color stageRem;

  /// Sleep mode's near-black page.
  final Color sleepGround;

  @override
  GnColors copyWith() => this;

  @override
  GnColors lerp(GnColors? other, double t) => t < .5 ? this : other ?? this;
}
