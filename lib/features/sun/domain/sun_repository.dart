import 'package:forge_core/forge_core.dart';
import 'package:forge_sun/sun.dart';

/// The device's approximate location, its time zone's estimate and the
/// place kept on the device. Nothing leaves the device.
abstract interface class SunRepository {
  /// Refused too once a request was refused, while location stays off.
  Future<Result<LocationAccess>> access();

  /// Asks for location while in use; the access after it.
  Future<Result<LocationAccess>> request();

  /// One approximate fix.
  Future<Result<Place>> fix();

  /// The time zone's estimate; null for a zone without a place.
  Future<Result<Place?>> timeZonePlace();

  /// The city the device's time zone is named after ([zoneCity]); null
  /// for a zone without one.
  Future<Result<String?>> timeZoneCity();

  /// The place kept last; null before the first.
  Future<Result<Place?>> kept();

  /// Keeps [place] for [kept]; null forgets the one kept.
  Future<Result<void>> keep(Place? place);

  /// The app's page in the system settings.
  Future<Result<void>> openAppSettings();

  /// The system's location settings, where location services turn on.
  Future<Result<void>> openLocationSettings();
}
