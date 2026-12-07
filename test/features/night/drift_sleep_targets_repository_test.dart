import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/night/data/drift_sleep_targets_repository.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';

void main() {
  late AppDatabase db;
  late DriftSleepTargetsRepository repository;
  final early = sleepTargets(goalMinutes: 10 * 60, wakeTime: 5 * 60);

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repository = DriftSleepTargetsRepository(db);
  });

  tearDown(() => db.close());

  Future<void> writeRaw(String value) => db
      .into(db.settings)
      .insertOnConflictUpdate(
        SettingsCompanion.insert(
          key: DriftSleepTargetsRepository.key,
          value: value,
        ),
      );

  test('the defaults before anything is saved', () async {
    expect((await repository.get()).valueOrNull, defaultSleepTargets);
  });

  test('saved targets read back with the bed derived from them', () async {
    expect((await repository.save(early)).isOk, isTrue);
    expect(
      (await repository.get()).valueOrNull,
      const SleepTargets(goalMinutes: 600, bedTime: 19 * 60, wakeTime: 300),
    );
  });

  test('only the goal and the wake time are kept', () async {
    await repository.save(
      const SleepTargets(goalMinutes: 480, bedTime: 0, wakeTime: 420),
    );
    expect((await repository.get()).valueOrNull, defaultSleepTargets);
  });

  test('unreadable targets are the defaults', () async {
    await writeRaw('not json');
    expect((await repository.get()).valueOrNull, defaultSleepTargets);
    await writeRaw('{"goalMinutes": "eight"}');
    expect((await repository.get()).valueOrNull, defaultSleepTargets);
  });

  test('watch gives the targets, each change, and unreadable as the '
      'defaults', () async {
    final seen = <SleepTargets>[];
    final subscription = repository.watch().listen(seen.add);
    await pumpEventQueue();
    await repository.save(early);
    await pumpEventQueue();
    await writeRaw('not json');
    await pumpEventQueue();
    await subscription.cancel();
    expect(seen, [defaultSleepTargets, early, defaultSleepTargets]);
  });
}
