import 'package:forge_core/forge_core.dart';

/// Settings › Haptics: whether the app plays haptics at all.
abstract interface class HapticsSettingsRepository {
  /// Whether haptics are on now, then on every change; on until switched
  /// off, and when the setting cannot be read.
  Stream<bool> watch();

  Future<Result<void>> save(bool on);
}
