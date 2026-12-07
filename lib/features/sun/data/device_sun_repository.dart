import 'dart:convert';

import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sun/forge_sun.dart';

import '../../../core/database/app_database.dart';
import '../domain/sky.dart';
import '../domain/sun_repository.dart';

/// forge_sun's [Locator], with the place kept in the `settings` table
/// under [key]. A request the system refused is noted under [refusedKey]
/// until a request or a check says otherwise: Android's checks never say
/// refused, only its requests do.
class DeviceSunRepository implements SunRepository {
  const DeviceSunRepository(this._locator, this._db);

  static const key = 'sun';
  static const refusedKey = 'location';

  final Locator _locator;
  final AppDatabase _db;

  @override
  Future<Result<LocationAccess>> access() => guard(() async {
    final access = await _locator.access();
    if (access == LocationAccess.allowed) {
      await _note(() => _delete(refusedKey));
    }
    if (access == LocationAccess.askable && await _refusedNoted()) {
      return LocationAccess.refused;
    }
    return access;
  });

  @override
  Future<Result<LocationAccess>> request() => guard(() async {
    final access = await _locator.request();
    // A request the system could still show (iOS's Ask Next Time,
    // Android's Ask every time) clears an earlier refusal.
    await _note(
      () => access == LocationAccess.refused
          ? _put(refusedKey, '{"refused":true}')
          : _delete(refusedKey),
    );
    return access;
  });

  /// Whether a refusal is noted; an unreadable note is none.
  Future<bool> _refusedNoted() async {
    try {
      return await _row(refusedKey) != null;
    } on Object catch (error) {
      Log.e('sun', 'Location refusal not read: $error');
      return false;
    }
  }

  /// The note is a help only: a failed write is logged, the answer kept.
  static Future<void> _note(Future<void> Function() write) async {
    try {
      await write();
    } on Object catch (error) {
      Log.e('sun', 'Location refusal not noted: $error');
    }
  }

  Future<SettingRow?> _row(String key) => (_db.select(
    _db.settings,
  )..where((s) => s.key.equals(key))).getSingleOrNull();

  Future<void> _put(String key, String value) => _db
      .into(_db.settings)
      .insertOnConflictUpdate(SettingsCompanion.insert(key: key, value: value));

  Future<void> _delete(String key) =>
      (_db.delete(_db.settings)..where((s) => s.key.equals(key))).go();

  @override
  Future<Result<Place>> fix() => guard(_locator.approximateFix);

  @override
  Future<Result<Place?>> timeZonePlace() => guard(_locator.timeZonePlace);

  @override
  Future<Result<String?>> timeZoneCity() => guard(
    () async => zoneCity((await FlutterTimezone.getLocalTimezone()).identifier),
  );

  @override
  Future<Result<Place?>> kept() => guard(() async {
    final row = await _row(key);
    if (row == null) return null;
    final json = jsonDecode(row.value) as Map<String, dynamic>;
    return Place(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      source: PlaceSource.values.byName(json['source'] as String),
    );
  });

  @override
  Future<Result<void>> keep(Place? place) => guard(
    () => place == null
        ? _delete(key)
        : _put(
            key,
            jsonEncode({
              'latitude': place.latitude,
              'longitude': place.longitude,
              'source': place.source.name,
            }),
          ),
  );

  @override
  Future<Result<void>> openAppSettings() =>
      guard(() => _opened(_locator.openAppSettings()));

  @override
  Future<Result<void>> openLocationSettings() =>
      guard(() => _opened(_locator.openLocationSettings()));

  static Future<void> _opened(Future<bool> open) async {
    if (!await open) throw const UnknownFailure('Settings did not open');
  }
}
