import 'package:forge_core/forge_core.dart';

import 'sky.dart';
import 'sun_repository.dart';

/// Finds the place for the sun and the moon as the app opens: the time
/// zone's estimate until feature 22 asks for location.
class LocateSky implements UseCase<Sky, NoParams> {
  const LocateSky(this._sun);
  final SunRepository _sun;

  @override
  Future<Result<Sky>> call([NoParams params = const NoParams()]) async =>
      (await _sun.timeZonePlace()).map((place) => Sky(place: place));
}
