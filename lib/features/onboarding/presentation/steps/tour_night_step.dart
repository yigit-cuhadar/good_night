import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_sun/sun.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/scene/night_tour_film.dart';
import '../../../../core/scene/scene_moon.dart';
import '../../domain/onboarding_moments.dart';
import '../film_haptics.dart';
import '../onboarding_cubit.dart';

/// The tour's first beat, the night measured and heard (O14 A): the night
/// tour plays over the whole screen, its rings and landings felt (H2 A)
/// until a tap skips, and its end moves on to the listening demo.
class TourNightStep extends StatefulWidget {
  const TourNightStep({super.key});

  @override
  State<TourNightStep> createState() => _TourNightStepState();
}

class _TourNightStepState extends State<TourNightStep> {
  late final _haptics = FilmHaptics(context.read<OnboardingMoments>());

  /// Tonight's moon, as the panorama shows it before a place is known.
  final _moon = SceneMoon.of(MoonPhase.at(DateTime.now(), latitude: 0));

  @override
  Widget build(BuildContext context) => NightTourFilm(
    moon: _moon,
    onMoment: _haptics.moment,
    onSkip: _haptics.skip,
    onDone: () => context.read<OnboardingCubit>().next(),
  );
}
