import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/design/design.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../sun/domain/sky.dart';
import '../../../sun/presentation/sun_cubit.dart';
import '../../../tracked_night/presentation/night_figures.dart';
import '../../domain/onboarding_moments.dart';
import '../location_step_cubit.dart';
import '../onboarding_cubit.dart';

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

  static const _rows = [
    StoryRow(
      icon: GnIcons.sun,
      title: 'The real sky',
      body:
          "Tonight's scene sets with your sunset and wakes with your sunrise.",
    ),
    StoryRow(
      icon: GnIcons.sunrise,
      title: 'Morning light',
      body:
          'Each morning says when the sun is up, so you can catch daylight '
          'early.',
    ),
    StoryRow(
      icon: GnIcons.insights,
      title: 'Your seasons',
      body: 'Insights sets the length of your days beside your sleep.',
    ),
  ];

  void _tell() {
    setState(() => _told = true);
    context.read<OnboardingMoments>().play(OnboardingMoment.askPanel);
  }

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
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
        return Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                GnSpace.gutter,
                GnSpace.md,
                GnSpace.gutter,
                GnSpace.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PermissionVignette(
                    PermissionPicture.sunTimes,
                    sky: _vignetteSky(context, state.sky, DateTime.now()),
                  ),
                  if (refused) ...[
                    const SizedBox(height: 6),
                    const Center(
                      child: VignetteChip(
                        'From your time zone',
                        icon: GnIcons.globe,
                      ),
                    ),
                    const SizedBox(height: 16),
                  ] else
                    const SizedBox(height: 18),
                  Text(
                    'Your own sky',
                    textAlign: TextAlign.center,
                    style: GnType.heading.copyWith(color: gn.ink),
                  ),
                  const SizedBox(height: 12),
                  StoryRows(rows: _rows, onTold: _tell),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: AskPanel(
                shown: _told,
                children: refused
                    ? [
                        GnBanner.info(
                          icon: GnIcons.globe,
                          message: refusedNote(state.city),
                        ),
                        GnButton(
                          label: 'Continue',
                          fullWidth: true,
                          onPressed: () =>
                              context.read<OnboardingCubit>().next(),
                        ),
                      ]
                    : [
                        GnButton(
                          label: 'Allow location',
                          fullWidth: true,
                          busy: state.asking,
                          onPressed: context.read<LocationStepCubit>().allow,
                        ),
                        Text(
                          'Only roughly where you are, and it stays on this '
                          'phone. ${_system()} asks next.',
                          textAlign: TextAlign.center,
                          style: GnType.bodySm.copyWith(color: gn.inkMuted),
                        ),
                      ],
              ),
            ),
          ],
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
String refusedNote(String? city) => city == null
    ? 'That works too. Settings › Sun times can use your location later.'
    : 'That works too. Sunrise and sunset will come from your time zone, '
          '$city. Settings › Sun times can use your location later.';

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
    label:
        '${gnFormatMonth(now.year, now.month).substring(0, 3)} · '
        '${gnFormatDuration(dayLength(today))}',
    sunset: clock(today.sunset),
    sunrise: clock(tomorrow.sunrise),
  );
}
