import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/alarm/data/drift_alarm_settings_repository.dart';
import 'package:good_night/features/alarm/domain/alarm_settings.dart';

void main() {
  late AppDatabase db;
  late DriftAlarmSettingsRepository repository;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repository = DriftAlarmSettingsRepository(db);
  });

  tearDown(() => db.close());

  test('the defaults before anything is saved', () async {
    expect((await repository.get()).valueOrNull, const AlarmSettings());
    expect(const AlarmSettings().snooze, const Duration(minutes: 5));
    expect(const AlarmSettings().snoozeLimit, isNull);
    expect(const AlarmSettings().window, const Duration(minutes: 30));
  });

  test('saved settings read back, a limit and no limit', () async {
    const capped = AlarmSettings(
      snooze: Duration(minutes: 15),
      snoozeLimit: 2,
      window: Duration(minutes: 45),
    );
    expect((await repository.save(capped)).isOk, isTrue);
    expect((await repository.get()).valueOrNull, capped);
    final unlimited = capped.copyWith(snoozeLimit: () => null);
    await repository.save(unlimited);
    expect((await repository.get()).valueOrNull, unlimited);
  });
}
