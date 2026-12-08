import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/profile/data/drift_pending_profile_repository.dart';

void main() {
  late AppDatabase db;
  late DriftPendingProfileRepository repository;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repository = DriftPendingProfileRepository(db);
  });

  tearDown(() => db.close());

  test('nothing due at first', () async {
    expect((await repository.get()).valueOrNull, isNull);
  });

  test('keeps the uid marked, the latest one, until cleared', () async {
    expect((await repository.mark('guest')).isOk, isTrue);
    await repository.mark('u1');
    expect((await repository.get()).valueOrNull, 'u1');

    expect((await repository.clear()).isOk, isTrue);
    expect((await repository.get()).valueOrNull, isNull);
    expect((await repository.clear()).isOk, isTrue);
  });
}
