import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/night/data/drift_sleep_targets_repository.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';

void main() {
  late AppDatabase db;
  late DriftSleepTargetsRepository repository;
  const early = UserTargets(goalMinutes: 10 * 60, wakeTime: 5 * 60);

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repository = DriftSleepTargetsRepository(db);
  });

  tearDown(() => db.close());

  Future<void> write(String key, String value) => db
      .into(db.settings)
      .insertOnConflictUpdate(SettingsCompanion.insert(key: key, value: value));

  Future<void> store(UserTargets targets) => write(
    DriftSleepTargetsRepository.key,
    jsonEncode({
      'goalMinutes': targets.goalMinutes,
      'wakeTime': targets.wakeTime,
    }),
  );

  test('the defaults before anything is stored', () async {
    expect((await repository.get()).valueOrNull, defaultTargets);
  });

  test('stored targets read back', () async {
    await store(early);
    expect((await repository.get()).valueOrNull, early);
  });

  test('unreadable targets are the defaults', () async {
    await write(DriftSleepTargetsRepository.key, 'not json');
    expect((await repository.get()).valueOrNull, defaultTargets);
    await write(DriftSleepTargetsRepository.key, '{"goalMinutes": "eight"}');
    expect((await repository.get()).valueOrNull, defaultTargets);
  });

  test('watch gives the targets and each change, unreadable as the '
      'defaults, and not other settings', () async {
    final seen = <UserTargets>[];
    final subscription = repository.watch().listen(seen.add);
    await pumpEventQueue();
    await store(early);
    await pumpEventQueue();
    await write('alarm', '{}');
    await pumpEventQueue();
    await write(DriftSleepTargetsRepository.key, 'not json');
    await pumpEventQueue();
    await subscription.cancel();
    expect(seen, [defaultTargets, early, defaultTargets]);
  });

  test('saved targets read back and replace the ones before', () async {
    expect((await repository.save(early)).isOk, isTrue);
    expect((await repository.get()).valueOrNull, early);
    await repository.save(defaultTargets);
    expect((await repository.get()).valueOrNull, defaultTargets);
  });
}
