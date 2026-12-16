import 'dart:async';

import '../../analytics/domain/analytics.dart';

import 'package:forge_core/forge_core.dart';
import 'package:forge_sun/sun.dart';

import 'sky.dart';
import 'sun_repository.dart';

/// Finds the place for the sun and the moon, as the app opens or comes
/// back: a fix when location is allowed, else the place kept from the
/// last fix while location is still allowed, else the time zone's
/// estimate, also when the access cannot be read (the sky then has no
/// access). The place found is kept for [SunOfDay]; with none, the one
/// kept is forgotten, so nights are not given another place's sun.
class LocateSky implements UseCase<Sky, NoParams> {
  const LocateSky(this._sun);
  final SunRepository _sun;

  @override
  Future<Result<Sky>> call([NoParams params = const NoParams()]) async {
    final read = await _sun.access();
    if (read case Err(:final failure)) {
      Log.e('sun', 'Location access not read: ${failure.message}');
    }
    final access = read.valueOrNull;
    final allowed = access == LocationAccess.allowed;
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
    return Ok(Sky(place: place, access: access));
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
/// refused; the next ask still requests first, since the user may have
/// set it to ask again (iOS's Ask Next Time, Android's Ask every time),
/// and opens the settings only when the system still refuses.
class AllowLocation implements UseCase<void, PermissionWhere> {
  const AllowLocation(this._sun, this._analytics);
  final SunRepository _sun;
  final Analytics _analytics;

  /// The system's answer to its first ask is logged as asked [params].
  @override
  Future<Result<void>> call(PermissionWhere params) async {
    final access = await _sun.access();
    if (access case Err(:final failure)) return Err(failure);
    switch (access.valueOrNull!) {
      case LocationAccess.allowed:
        return const Ok(null);
      case LocationAccess.askable:
        final asked = await _sun.request();
        if (asked case Ok(:final value)) {
          unawaited(
            _analytics.permissionResult(
              PermissionKind.location,
              value == LocationAccess.allowed
                  ? PermissionResult.allowed
                  : PermissionResult.refused,
              params,
            ),
          );
        }
        return asked.map((_) {});
      case LocationAccess.refused:
        final asked = await _sun.request();
        if (asked case Err(:final failure)) return Err(failure);
        if (asked.valueOrNull != LocationAccess.refused) return const Ok(null);
        return _sun.openAppSettings();
      case LocationAccess.off:
        return _sun.openLocationSettings();
    }
  }
}

/// Whether the app may read the device's location, as [SunRepository.access]
/// says, without asking.
class GetLocationAccess implements UseCase<LocationAccess, NoParams> {
  const GetLocationAccess(this._sun);
  final SunRepository _sun;

  @override
  Future<Result<LocationAccess>> call([NoParams params = const NoParams()]) =>
      _sun.access();
}

/// The city the device's time zone is named after, which the estimate
/// without location comes from; null for a zone without one.
class TimeZoneCity implements UseCase<String?, NoParams> {
  const TimeZoneCity(this._sun);
  final SunRepository _sun;

  @override
  Future<Result<String?>> call([NoParams params = const NoParams()]) =>
      _sun.timeZoneCity();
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
