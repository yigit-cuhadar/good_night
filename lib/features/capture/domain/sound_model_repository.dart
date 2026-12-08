import 'package:forge_core/forge_core.dart';

import 'capture_entities.dart';

/// The sound classifier released without an app update, kept on the
/// device; without one the platform's built-in model classifies.
abstract interface class SoundModelRepository {
  /// The model kept on the device; null for the built-in one.
  Future<Result<SoundModel?>> kept();

  /// Brings the kept model in line with the current release, downloading
  /// it if new; null when there is none (back to the built-in one). On a
  /// failure the model kept before stays.
  Future<Result<SoundModel?>> update();
}
