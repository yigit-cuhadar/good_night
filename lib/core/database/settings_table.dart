import 'package:drift/drift.dart';

/// The app's settings, one row per group, its value JSON: `alarm` holds
/// the alarm's ([AlarmSettings]), `sounds` Save clips ([SoundSettings]),
/// `reminder` the bedtime reminder's ([ReminderSettings]), `health` the
/// health import's ([HealthImportState]), `targets` the sleep goal and
/// wake time ([UserTargets]), `onboarding` its progress and answers
/// ([Onboarding]). Device only.
@DataClassName('SettingRow')
class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}
