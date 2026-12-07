import 'package:forge_sun/sun.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/widgets/widgets.dart';
import '../../tracked_night/presentation/night_figures.dart';

/// Tonight's morning light line under last night's card: when the sun
/// rises, or since when it is up, and ten minutes of daylight; "about"
/// when [estimated]. [sun] is today's, with a sunrise.
class MorningLightLine extends StatelessWidget {
  const MorningLightLine({
    super.key,
    required this.sun,
    required this.estimated,
    required this.now,
  });

  final SunDay sun;
  final bool estimated;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final sunrise = sun.sunrise!;
    final at =
        '${estimated ? 'about ' : ''}'
        '${formatClock(context, sunrise.toLocal())}';
    final up = !now.isBefore(sunrise);
    return GnBanner.info(
      icon: up ? GnIcons.sun : GnIcons.sunrise,
      iconColor: context.gn.accent,
      lead: up ? 'The sun has been up since $at.' : 'Sunrise at $at.',
      message: up
          ? 'Ten minutes of daylight now helps you sleep tonight.'
          : 'Ten minutes of daylight soon after helps you sleep tonight.',
    );
  }
}
