import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import '../mascot/puff.dart';
import '../scene/night_scene.dart';
import '../scene/top_bar_fade.dart';
import 'gn_icon_button.dart';
import 'gn_progress_bar.dart';
import 'gn_tappable.dart';

/// The top of the key screens: the living scene under the status bar, then
/// one of three forms (GoodNight Studio › SceneHeader). Text and buttons on
/// the scene are white.
class SceneHeader extends StatelessWidget {
  /// Tonight: the day as an eyebrow, a large greeting, the settings button
  /// (or Skip, on Morning check-in), Puff centred at the bottom; Morning
  /// check-in's Puff is [Puff.lively]. At night the scene shows [moon]
  /// [arc] of the way along its path.
  const SceneHeader.home({
    super.key,
    required this.phase,
    this.moon,
    this.arc = 0,
    required String this.eyebrow,
    required this.title,
    required this.puff,
    this.onSettings,
    this.onSkip,
    this.height = 392,
    this.puffSize = 150,
    this.livelyPuff = false,
  }) : assert((onSettings == null) != (onSkip == null), 'Settings or Skip.'),
       onBack = null,
       ring = null,
       progress = null;

  /// A report: back, a centred title, [ring] at the bottom left and Puff at
  /// the right.
  const SceneHeader.page({
    super.key,
    required this.phase,
    required this.title,
    required VoidCallback this.onBack,
    required Widget this.ring,
    required this.puff,
    this.height = 250,
    this.puffSize = 112,
  }) : eyebrow = null,
       onSettings = null,
       progress = null,
       onSkip = null,
       livelyPuff = false,
       moon = null,
       arc = 0;

  /// A step of a flow: back, the progress bar and Skip, Puff centred.
  const SceneHeader.step({
    super.key,
    required this.phase,
    required VoidCallback this.onBack,
    required double this.progress,
    required this.puff,
    this.onSkip,
    this.height = 250,
    this.puffSize = 132,
  }) : title = '',
       eyebrow = null,
       onSettings = null,
       ring = null,
       livelyPuff = false,
       moon = null,
       arc = 0;

  final ScenePhase phase;
  final SceneMoon? moon;
  final double arc;
  final PuffState puff;
  final double height;
  final double puffSize;
  final bool livelyPuff;
  final String title;
  final String? eyebrow;
  final VoidCallback? onSettings;
  final VoidCallback? onBack;
  final Widget? ring;
  final double? progress;
  final VoidCallback? onSkip;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    const white = Color(0xFFFFFFFF);
    final Widget bar;
    if (eyebrow != null) {
      bar = Padding(
        padding: const EdgeInsets.fromLTRB(22, 6, 18, 0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    eyebrow!.toUpperCase(),
                    style: GnType.label.copyWith(
                      color: white.withValues(alpha: .8),
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    title,
                    style: GnType.hero.copyWith(color: white),
                    semanticsLabel: title,
                  ),
                ],
              ),
            ),
            if (onSkip != null)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: _skip(context, white),
              )
            else
              GnIconButton(
                icon: GnIcons.settings,
                semanticLabel: context.l10n.coreSettings,
                onPressed: onSettings,
                onScene: true,
              ),
          ],
        ),
      );
    } else {
      final back = GnIconButton(
        icon: GnIcons.back,
        semanticLabel: context.l10n.coreBack,
        onPressed: onBack,
        onScene: true,
      );
      bar = Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          children: [
            back,
            const SizedBox(width: 12),
            Expanded(
              child: progress != null
                  ? GnProgressBar(value: progress!, onScene: true)
                  : Text(
                      title,
                      textAlign: TextAlign.center,
                      style: GnType.pageTitle.copyWith(color: white),
                    ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: GnHitArea.size,
              child: progress != null && onSkip != null
                  ? _skip(context, white)
                  : null,
            ),
          ],
        ),
      );
    }
    final mascot = Puff(state: puff, size: puffSize, lively: livelyPuff);
    return SizedBox(
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          NightScene(phase: phase, moon: moon, arc: arc),
          const Positioned(left: 0, right: 0, top: 0, child: TopBarFade()),
          Positioned(left: 0, right: 0, top: top + 6, child: bar),
          if (ring != null)
            PositionedDirectional(
              start: 24,
              end: 20,
              bottom: 16,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [ring!, mascot],
              ),
            )
          else
            Positioned(
              left: 0,
              right: 0,
              bottom: eyebrow != null ? 4 : 2,
              child: Center(child: mascot),
            ),
        ],
      ),
    );
  }

  Widget _skip(BuildContext context, Color white) => GnTappable(
    onTap: onSkip,
    child: GnHitArea(
      child: Text(
        context.l10n.coreSkip,
        textAlign: TextAlign.end,
        style: GnType.title.copyWith(
          fontSize: 15,
          color: white.withValues(alpha: .85),
        ),
      ),
    ),
  );
}
