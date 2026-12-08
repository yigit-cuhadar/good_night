import '../../../core/scene/film.dart';
import '../domain/onboarding_moments.dart';

/// Plays a film's moments as onboarding's haptics (H2 A).
class FilmHaptics {
  FilmHaptics(this._moments);

  final OnboardingMoments _moments;

  void moment(FilmMoment moment) => _moments.play(switch (moment) {
    FilmMoment.phoneRing => OnboardingMoment.phoneRing,
    FilmMoment.soundLands => OnboardingMoment.soundLands,
  });
}
