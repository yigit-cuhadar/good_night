import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_sun/sun.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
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
    final l10n = context.l10n;
    final state = context.watch<SunCubit>().state;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GnSectionLabel(l10n.sunSection),
        const SizedBox(height: GnSpace.sm),
        if (state.asks) ...[
          GnBanner.settings(
            icon: GnIcons.location,
            lead: l10n.sunEstimated,
            message: l10n.sunAllowLocationMessage,
            actionLabel: l10n.sunAllowLocation,
            onAction: context.read<SunCubit>().allow,
          ),
          const SizedBox(height: GnSpace.sm),
        ],
        GnListCard(children: [_row(context, state)]),
      ],
    );
  }

  static GnListRow _row(BuildContext context, SunState state) {
    final l10n = context.l10n;
    final title = l10n.sunTimes;
    if (!state.located) {
      return GnListRow(icon: GnIcons.sun, title: title);
    }
    final sun = state.on(DateTime.now());
    if (sun == null) {
      return GnListRow(
        icon: GnIcons.sun,
        title: title,
        subtitle: l10n.sunNotKnownYet,
      );
    }
    final times = switch (sun.polar) {
      Polar.day => l10n.sunUpAllDay,
      Polar.night => l10n.sunDownAllDay,
      null => null,
    };
    String clock(DateTime at) => formatClock(context, at.toLocal());
    if (state.estimated) {
      return GnListRow(
        icon: GnIcons.sun,
        title: title,
        subtitle: times != null
            ? l10n.sunAllDayFromTimeZone(times)
            : l10n.sunTimesFromTimeZone(
                clock(sun.sunrise!),
                clock(sun.sunset!),
              ),
      );
    }
    return GnListRow(
      icon: GnIcons.sun,
      title: title,
      subtitle: l10n.sunFromLocation,
      value:
          times ?? l10n.sunTimesValue(clock(sun.sunrise!), clock(sun.sunset!)),
    );
  }
}
