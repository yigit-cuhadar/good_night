import 'package:forge_core/forge_core.dart';
import 'package:forge_sun/sun.dart';

/// Where the device is, estimated from its time zone. Nothing leaves the
/// device.
abstract interface class SunRepository {
  /// The time zone's estimate; null for a zone without a place.
  Future<Result<Place?>> timeZonePlace();
}
