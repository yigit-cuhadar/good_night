import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/account/data/drift_account_deleted_repository.dart';

void main() {
  test('the mark reads as written and goes on Start again', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final repository = DriftAccountDeletedRepository(db);
    final seen = <bool>[];
    final watching = repository.watch().listen(seen.add);
    addTearDown(watching.cancel);
    await pumpEventQueue();

    await db
        .into(db.settings)
        .insert(
          SettingsCompanion.insert(
            key: DriftAccountDeletedRepository.key,
            value: 'true',
          ),
        );
    await pumpEventQueue();
    expect((await repository.dismiss()).isOk, isTrue);
    await pumpEventQueue();

    expect(seen, [false, true, false]);
  });
}
