import 'package:drift/drift.dart';

/// The app's settings, one row per group, its value JSON: `alarm` holds
/// the alarm's ([AlarmSettings]), `sounds` Save clips ([SoundSettings]),
/// `reminder` the bedtime reminder's ([ReminderSettings]), `health` the
/// health import's ([HealthImportState]), `targets` the sleep goal and
/// wake time ([UserTargets]), `sun` the place the sun is taken from,
/// `location` a location request refused, `microphone` the microphone's
/// refusals since it was last granted, `onboarding` its progress and
/// answers ([Onboarding]), `haptics` the Haptics switch, `language` the
/// language picked, device only, `tonightTags` the
/// tags picked in Night setup ([TonightTags]), `soundscape` the saved mix
/// and sleep timer ([SavedSounds]), `nightSounds` when the sounds played
/// during the last night ([NightPlays]), device only, and `firstNight`
/// once `first_night` was logged. The user's choices among them follow
/// the account (`DriftSyncedSettingsRepository.groups`).
@DataClassName('SettingRow')
class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}
