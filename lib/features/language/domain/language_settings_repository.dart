import 'package:forge_core/forge_core.dart';

import 'app_language.dart';

/// Settings › Language: the language picked, on this device only.
abstract interface class LanguageSettingsRepository {
  /// The language picked now, then on every change; [AppLanguage.automatic]
  /// until one is picked, and when the setting cannot be read.
  Stream<AppLanguage> watch();

  Future<Result<void>> save(AppLanguage language);
}
