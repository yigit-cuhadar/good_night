import 'package:forge_admin/forge_admin.dart';

/// The Remote Config keys the App settings page edits, in page order: the
/// app gate's (`AppGateModule.remoteConfigDefaults`, in the app's
/// `remoteConfigDefaults`) and `appSettingsConfig` in
/// `functions/src/config.ts`, kept in step by tests. `sound_model` is not
/// here: Sounds and model sets it.
const settingGroups = [
  SettingGroup('Update and maintenance', [
    SettingSpec(
      'maintenance',
      kind: SettingKind.toggle,
      appDefault: 'false',
      description: 'Shows the maintenance page on iOS and Android.',
    ),
    SettingSpec(
      'maintenance_message',
      kind: SettingKind.text,
      appDefault: '',
      description:
          'Text on the maintenance page. Empty uses the app’s own text.',
      // forge_functions' `app_settings` MAX_TEXT.
      maxLength: 300,
    ),
    SettingSpec(
      'min_version_ios',
      kind: SettingKind.version,
      appDefault: '',
      description: 'Below this version the iOS app must update.',
    ),
    SettingSpec(
      'min_version_android',
      kind: SettingKind.version,
      appDefault: '',
      description: 'Below this version the Android app must update.',
    ),
    SettingSpec(
      'recommended_version_ios',
      kind: SettingKind.version,
      appDefault: '',
      description: 'Below this version the iOS app offers an update once.',
    ),
    SettingSpec(
      'recommended_version_android',
      kind: SettingKind.version,
      appDefault: '',
      description: 'Below this version the Android app offers an update once.',
    ),
  ]),
];
