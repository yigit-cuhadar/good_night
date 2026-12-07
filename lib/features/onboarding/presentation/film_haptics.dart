import '../../../core/scene/film.dart';
import '../domain/onboarding_moments.dart';

/// Plays a film's moments as onboarding's haptics (H2 A) until the film is
/// skipped: a skipped film stays silent, its later acts too.
class FilmHaptics {
  FilmHaptics(this._moments);

  final OnboardingMoments _moments;
  var _skipped = false;

  void moment(FilmMoment moment) {
    if (_skipped) return;
    _moments.play(switch (moment) {
      FilmMoment.phoneRing => OnboardingMoment.phoneRing,
      FilmMoment.soundLands => OnboardingMoment.soundLands,
    });
  }

  void skip() => _skipped = true;
}
