import 'package:forge_core/forge_core.dart';

import 'app_language.dart';
import 'language_settings_repository.dart';

class WatchLanguage {
  const WatchLanguage(this._settings);
  final LanguageSettingsRepository _settings;

  Stream<AppLanguage> call() => _settings.watch();
}

class SaveLanguage implements UseCase<void, AppLanguage> {
  const SaveLanguage(this._settings);
  final LanguageSettingsRepository _settings;

  @override
  Future<Result<void>> call(AppLanguage params) => _settings.save(params);
}
