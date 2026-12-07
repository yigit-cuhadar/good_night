import 'package:forge_core/forge_core.dart';
import 'package:forge_sun/sun.dart';

import 'sky.dart';
import 'sun_repository.dart';

/// Finds the place for the sun and the moon, as the app opens or comes back: a fix
/// when location is allowed, else the place kept from the last fix while
/// location is still allowed, else the time zone's estimate. The place
/// found is kept for [SunOfDay]; with none, the one kept is forgotten, so
/// nights are not given another place's sun.
class LocateSky implements UseCase<Sky, NoParams> {
  const LocateSky(this._sun);
  final SunRepository _sun;

  @override
  Future<Result<Sky>> call([NoParams params = const NoParams()]) async {
    final access = await _sun.access();
    if (access case Err(:final failure)) return Err(failure);
    final allowed = access.valueOrNull! == LocationAccess.allowed;
    Place? place;
    if (allowed) {
      place = (await _sun.fix()).valueOrNull;
      place ??= switch ((await _sun.kept()).valueOrNull) {
        final kept? when !kept.estimated => kept,
        _ => null,
      };
    }
    place ??= (await _sun.timeZonePlace()).valueOrNull;
    if ((await _sun.keep(place)).failureOrNull case final failure?) {
      Log.e('sun', 'Place not kept: ${failure.message}');
    }
    return Ok(Sky(place: place, access: access.valueOrNull!));
  }
}

/// The sun on a night's day ([Night.day], the local date of its wake) at
/// the place kept last; null before any place is known.
class SunOfDay implements UseCase<SunDay?, DateTime> {
  const SunOfDay(this._sun);
  final SunRepository _sun;

  @override
  Future<Result<SunDay?>> call(DateTime params) async => (await _sun.kept())
      .map((place) => place == null ? null : sunOfPlace(place, params));
}

/// The sun [sunOfDay] gives for a night's [day], to keep with the night;
/// null when it fails, so the night is still kept.
Future<SunDay?> sunOfNight(SunOfDay sunOfDay, DateTime day) async {
  final sun = await sunOfDay(day);
  if (sun case Err(:final failure)) {
    Log.e('sun', 'No sun kept with the night: ${failure.message}');
  }
  return sun.valueOrNull;
}

/// Asks for location again: the system's prompt while it still shows,
/// else the app's page in the system settings, or the location settings
/// when location services are off. A request answered refused (Android
/// refused for good, iOS restricted) makes [SunRepository.access] say
/// refused, so the next ask opens the settings.
class AllowLocation implements UseCase<void, NoParams> {
  const AllowLocation(this._sun);
  final SunRepository _sun;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    final access = await _sun.access();
    if (access case Err(:final failure)) return Err(failure);
    return switch (access.valueOrNull!) {
      LocationAccess.allowed => const Ok(null),
      LocationAccess.askable => (await _sun.request()).map((_) {}),
      LocationAccess.refused => await _sun.openAppSettings(),
      LocationAccess.off => await _sun.openLocationSettings(),
    };
  }
}

/// Opens the app's page in the system settings, where a permission the
/// system will not ask for again is allowed.
class OpenAppSettings implements UseCase<void, NoParams> {
  const OpenAppSettings(this._sun);
  final SunRepository _sun;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _sun.openAppSettings();
}
