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

/// How long the sun is up on [sun]'s day: all of it in polar day, none in
/// polar night.
Duration dayLength(SunDay sun) => switch (sun.polar) {
  Polar.day => const Duration(days: 1),
  Polar.night => Duration.zero,
  null => sun.sunset!.difference(sun.sunrise!),
};

/// The day lengths at [place] through [year], [samples] days evenly spaced
/// from the 1st of January to the 31st of December.
List<Duration> dayLengthsOfYear(Place place, int year, {int samples = 49}) {
  final days = DateTime.utc(year + 1).difference(DateTime.utc(year)).inDays;
  return [
    for (var i = 0; i < samples; i++)
      dayLength(
        sunOfPlace(
          place,
          DateTime(year, 1, 1 + i * (days - 1) ~/ (samples - 1)),
        ),
      ),
  ];
}

/// The city the time zone database names the IANA zone [zone] after
/// ("America/New_York" is New York), whose coordinates [zonePlace] gives;
/// null for a zone it does not place (UTC).
String? zoneCity(String zone) => zonePlace(zone) == null
    ? null
    : zone.substring(zone.lastIndexOf('/') + 1).replaceAll('_', ' ');
