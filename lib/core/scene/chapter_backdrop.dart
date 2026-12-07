import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../mascot/puff.dart';
import 'panorama.dart';
import 'scene_moon.dart';
import 'star_field.dart';

/// Onboarding's world behind every step, in its chapters (GoodNight Studio
/// › Panorama and StarField): at dusk and dawn the [Panorama] at
/// [position] fills a [header] of that height over the page's ground; in
/// the [night] chapter it sinks away and the starry sky fills the page,
/// and at dawn it rises again as the stars go out. Fills its box.
class ChapterBackdrop extends StatelessWidget {
  const ChapterBackdrop({
    super.key,
    required this.night,
    required this.position,
    required this.header,
    this.moon,
    this.puff,
    this.puffSize = 72,
  });

  final bool night;
  final double position;
  final double header;
  final SceneMoon? moon;
  final PuffState? puff;
  final double puffSize;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return Stack(
      fit: StackFit.expand,
      children: [
        // Still under the ground, so it costs nothing there.
        TickerMode(enabled: night, child: const StarField()),
        IgnorePointer(
          child: AnimatedOpacity(
            opacity: night ? 0 : 1,
            duration: night ? Panorama.sink : Panorama.rise,
            curve: Curves.easeInOut,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [gn.ground, gn.groundDeep],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          top: 0,
          height: header,
          child: Panorama(
            position: position,
            shown: !night,
            moon: moon,
            puff: puff,
            puffSize: puffSize,
          ),
        ),
      ],
    );
  }
}
