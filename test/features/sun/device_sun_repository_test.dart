import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_sun/forge_sun.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/sun/data/device_sun_repository.dart';
import 'package:mocktail/mocktail.dart';

import 'sun_fakes.dart';

class _MockLocator extends Mock implements Locator {}

void main() {
  late AppDatabase db;
  late _MockLocator locator;
  late DeviceSunRepository repository;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    locator = _MockLocator();
    repository = DeviceSunRepository(locator, db);
  });

  tearDown(() => db.close());

  test('keeps one place on the device, the last', () async {
    expect((await repository.kept()).valueOrNull, isNull);
    await repository.keep(lisbon);
    const fix = Place(
      latitude: 59.9,
      longitude: 10.75,
      source: PlaceSource.location,
    );
    await repository.keep(fix);
    expect((await repository.kept()).valueOrNull, fix);
  });

  test('forgets the place kept', () async {
    await repository.keep(lisbon);
    await repository.keep(null);
    expect((await repository.kept()).valueOrNull, isNull);
  });

  group('a refused request', () {
    void locatorSays(LocationAccess access) =>
        when(() => locator.access()).thenAnswer((_) async => access);

    setUp(() {
      when(() => locator.request())
          .thenAnswer((_) async => LocationAccess.refused);
      locatorSays(LocationAccess.askable);
    });

    test('makes an askable check refused (Android refused for good)', () async {
      expect((await repository.access()).valueOrNull, LocationAccess.askable);
      expect((await repository.request()).valueOrNull, LocationAccess.refused);
      expect((await repository.access()).valueOrNull, LocationAccess.refused);
    });

    test('is forgotten once location is allowed', () async {
      await repository.request();
      locatorSays(LocationAccess.allowed);
      expect((await repository.access()).valueOrNull, LocationAccess.allowed);
      locatorSays(LocationAccess.askable);
      expect((await repository.access()).valueOrNull, LocationAccess.askable);
    });

    test('a request still prompting is not noted', () async {
      when(() => locator.request())
          .thenAnswer((_) async => LocationAccess.askable);
      await repository.request();
      expect((await repository.access()).valueOrNull, LocationAccess.askable);
    });

    test('is forgotten once a request may prompt again (Ask Next Time, '
        'Ask every time)', () async {
      await repository.request();
      when(() => locator.request())
          .thenAnswer((_) async => LocationAccess.askable);
      await repository.request();
      expect((await repository.access()).valueOrNull, LocationAccess.askable);
    });

    test('an unreadable note is none: the check stands', () async {
      await repository.request();
      await db.customStatement('DROP TABLE settings');
      expect((await repository.access()).valueOrNull, LocationAccess.askable);
    });

    test('not noted, the answer stands', () async {
      await db.customStatement('DROP TABLE settings');
      expect((await repository.keep(lisbon)).isOk, isFalse);
      expect((await repository.request()).valueOrNull, LocationAccess.refused);
    });
  });

  test('a fix that does not come is a failure', () async {
    when(() => locator.approximateFix()).thenThrow(Exception('timeout'));
    expect((await repository.fix()).isOk, isFalse);
  });

  test('settings that do not open are a failure', () async {
    when(() => locator.openAppSettings()).thenAnswer((_) async => false);
    when(() => locator.openLocationSettings()).thenAnswer((_) async => true);
    expect((await repository.openAppSettings()).isOk, isFalse);
    expect((await repository.openLocationSettings()).isOk, isTrue);
  });
}
