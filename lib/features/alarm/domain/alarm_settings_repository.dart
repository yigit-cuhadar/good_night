import 'package:forge_core/forge_core.dart';

import 'alarm_settings.dart';

abstract interface class AlarmSettingsRepository {
  /// The saved settings, or the defaults when none were saved.
  Future<Result<AlarmSettings>> get();

  Future<Result<void>> save(AlarmSettings settings);
}
