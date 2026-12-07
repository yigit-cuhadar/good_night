import 'package:forge_core/forge_core.dart';
import 'package:forge_sun/sun.dart';

/// Where the app takes the sun and the moon from: the [place] (null when
/// neither a fix nor the time zone gives one) and whether location is
/// allowed ([access], null until the place is first looked for).
class Sky extends Equatable {
  const Sky({this.place, this.access});

  final Place? place;
  final LocationAccess? access;

  /// The sun on [date]'s local day here; null without a place.
  SunDay? on(DateTime date) => switch (place) {
    final place? => sunOfPlace(place, date),
    null => null,
  };

  /// The moon at [instant] as seen here; from the north without a place.
  MoonPhase moonAt(DateTime instant) =>
      MoonPhase.at(instant, latitude: place?.latitude ?? 0);

  @override
  List<Object?> get props => [place, access];
}

/// The sun at [place] on [date]'s day by the device's clock, whose zone
/// the place shares.
SunDay sunOfPlace(Place place, DateTime date) => SunDay.on(
  date,
  latitude: place.latitude,
  longitude: place.longitude,
  utcOffset: DateTime(date.year, date.month, date.day, 12).timeZoneOffset,
);
