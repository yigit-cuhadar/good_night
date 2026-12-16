import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../analytics/domain/analytics.dart';
import '../../../../core/design/design.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../sun/domain/sky.dart';
import '../../../sun/presentation/sun_cubit.dart';
import '../../../tracked_night/presentation/night_figures.dart';
import '../../domain/onboarding_moments.dart';
import '../location_step_cubit.dart';
import '../onboarding_cubit.dart';
import 'step_layout.dart';

/// Your own sky (Studio › Onboarding · Your own sky): the sky and the
/// year's day lengths of the time zone's estimate, its story, then the
/// ask. Allowed, the app's sky follows the fix and the flow moves on;
/// refused, the sky goes on from the time zone, named, and Continue moves
/// on (G3 B).
class LocationStep extends StatelessWidget {
  const LocationStep({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<LocationStepCubit>()..load(),
    child: const _LocationView(),
  );
}

class _LocationView extends StatefulWidget {
  const _LocationView();

  @override
  State<_LocationView> createState() => _LocationViewState();
}

class _LocationViewState extends State<_LocationView> {
  var _told = false;

  static List<StoryRow> _rows(AppLocalizations l10n) => [
    StoryRow(
      icon: GnIcons.sun,
      title: l10n.onboardingLocationRealTitle,
      body: l10n.onboardingLocationRealBody,
    ),
    StoryRow(
      icon: GnIcons.sunrise,
      title: l10n.onboardingLocationMorningTitle,
      body: l10n.onboardingLocationMorningBody,
    ),
    StoryRow(
      icon: GnIcons.insights,
      title: l10n.onboardingLocationSeasonsTitle,
      body: l10n.onboardingLocationSeasonsBody,
    ),
  ];

  void _tell() {
    setState(() => _told = true);
    context.read<OnboardingMoments>().play(OnboardingMoment.askPanel);
  }

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final l10n = context.l10n;
    return BlocConsumer<LocationStepCubit, LocationStepState>(
      listenWhen: (before, now) =>
          before.answer != now.answer && now.answer == LocationAnswer.allowed,
      listener: (context, _) {
        // The app's sky follows the fix at once, as from Settings.
        context.read<SunCubit>().refresh();
        context.read<OnboardingCubit>().next();
      },
      builder: (context, state) {
        final refused = state.answer == LocationAnswer.refused;
        return StepLayout(
          content: [
            PermissionVignette(
              PermissionPicture.sunTimes,
              sky: _vignetteSky(context, state.sky, DateTime.now()),
            ),
            if (refused) ...[
              const SizedBox(height: 6),
              Center(
                child: VignetteChip(
                  l10n.onboardingLocationFromZone,
                  icon: GnIcons.globe,
                ),
              ),
              const SizedBox(height: 16),
            ] else
              const SizedBox(height: 18),
            Text(
              l10n.onboardingLocationTitle,
              textAlign: TextAlign.center,
              style: GnType.heading.copyWith(color: gn.ink),
            ),
            const SizedBox(height: 12),
            StoryRows(rows: _rows(l10n), onTold: _tell),
          ],
          actions: AskPanel(
            shown: _told,
            children: refused
                ? [
                    GnBanner.info(
                      icon: GnIcons.globe,
                      message: refusedNote(l10n, state.city),
                    ),
                    GnButton(
                      label: l10n.onboardingContinue,
                      fullWidth: true,
                      onPressed: () => context.read<OnboardingCubit>().next(),
                    ),
                  ]
                : [
                    GnButton(
                      label: l10n.onboardingLocationAllow,
                      fullWidth: true,
                      busy: state.asking,
                      onPressed: context.read<LocationStepCubit>().allow,
                    ),
                    Text(
                      l10n.onboardingLocationPrivacy(_system()),
                      textAlign: TextAlign.center,
                      style: GnType.bodySm.copyWith(color: gn.inkMuted),
                    ),
                    Center(
                      child: GnButton(
                        label: l10n.onboardingNotNow,
                        kind: GnButtonKind.text,
                        onPressed: state.asking
                            ? null
                            : () => context.read<OnboardingCubit>().notNow(
                                PermissionKind.location,
                              ),
                      ),
                    ),
                  ],
          ),
        );
      },
    );
  }

  static String _system() => switch (defaultTargetPlatform) {
    TargetPlatform.iOS => 'iOS',
    TargetPlatform.macOS => 'macOS',
    _ => 'Android',
  };
}

/// The note once location is refused, naming the time zone's [city]; a
/// zone without one gives no times, so the note says only where location
/// can be allowed later.
@visibleForTesting
String refusedNote(AppLocalizations l10n, String? city) => city == null
    ? l10n.onboardingLocationRefused
    : l10n.onboardingLocationRefusedCity(city);

/// What the picture shows of [sky] on [now]'s day: the year's day lengths
/// and today's, and the clock times only once they are the place's own,
/// not the time zone's estimate (Studio › G1 A, L1 A).
VignetteSky? _vignetteSky(BuildContext context, Sky? sky, DateTime now) {
  final place = sky?.place;
  if (place == null) return null;
  final days = DateTime.utc(now.year + 1).difference(DateTime.utc(now.year));
  final dayOfYear = DateTime.utc(
    now.year,
    now.month,
    now.day,
  ).difference(DateTime.utc(now.year)).inDays;
  final today = sunOfPlace(place, now);
  final tomorrow = sunOfPlace(
    place,
    DateTime(now.year, now.month, now.day + 1),
  );
  String? clock(DateTime? at) =>
      place.estimated || at == null ? null : formatClock(context, at.toLocal());
  return VignetteSky(
    year: [
      for (final length in dayLengthsOfYear(place, now.year))
        length.inMinutes / 60,
    ],
    today: dayOfYear / (days.inDays - 1),
    label: context.l10n.onboardingLocationSkyLabel(
      gnFormatShortMonth(now.year, now.month),
      gnFormatDuration(dayLength(today)),
    ),
    sunset: clock(today.sunset),
    sunrise: clock(tomorrow.sunrise),
  );
}
