import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_sun/sun.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/widgets/widgets.dart';
import '../../tracked_night/presentation/night_figures.dart';
import 'sun_cubit.dart';

/// Settings › Sun and sky: where today's sunrise and sunset come from and
/// the times, with no place name; the row opens nothing. Without location
/// a banner above the section asks for it again. Reads the app's
/// [SunCubit].
class SunSettingsSection extends StatelessWidget {
  const SunSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<SunCubit>().state;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const GnSectionLabel('Sun and sky'),
        const SizedBox(height: GnSpace.sm),
        if (state.asks) ...[
          GnBanner.settings(
            icon: GnIcons.location,
            lead: 'Sun times are estimated.',
            message: 'Allow location for your own sunrise and sunset.',
            actionLabel: 'Allow location',
            onAction: context.read<SunCubit>().allow,
          ),
          const SizedBox(height: GnSpace.sm),
        ],
        GnListCard(children: [_row(context, state)]),
      ],
    );
  }

  static GnListRow _row(BuildContext context, SunState state) {
    const title = 'Sun times';
    if (!state.located) {
      return const GnListRow(icon: GnIcons.sun, title: title);
    }
    final sun = state.on(DateTime.now());
    if (sun == null) {
      return const GnListRow(
        icon: GnIcons.sun,
        title: title,
        subtitle: 'Not known yet',
      );
    }
    final times = switch (sun.polar) {
      Polar.day => 'Sun up all day',
      Polar.night => 'Sun down all day',
      null => null,
    };
    String clock(DateTime at) => formatClock(context, at.toLocal());
    if (state.estimated) {
      return GnListRow(
        icon: GnIcons.sun,
        title: title,
        subtitle:
            '${times ?? 'About ${clock(sun.sunrise!)} and ${clock(sun.sunset!)}'}'
            ', from your time zone',
      );
    }
    return GnListRow(
      icon: GnIcons.sun,
      title: title,
      subtitle: 'From your location',
      value: times ?? '${clock(sun.sunrise!)} · ${clock(sun.sunset!)}',
    );
  }
}
