import 'package:forge_core/forge_core.dart';

import 'haptics_settings_repository.dart';

class WatchHapticsOn {
  const WatchHapticsOn(this._settings);
  final HapticsSettingsRepository _settings;

  Stream<bool> call() => _settings.watch();
}

class SaveHapticsOn implements UseCase<void, bool> {
  const SaveHapticsOn(this._settings);
  final HapticsSettingsRepository _settings;

  @override
  Future<Result<void>> call(bool params) => _settings.save(params);
}
