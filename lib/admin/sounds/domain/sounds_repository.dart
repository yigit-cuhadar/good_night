import 'package:forge_core/forge_core.dart';

import 'sounds_overview.dart';

/// The sounds, the live model and the label answers, through the app's
/// admin-only callables. Every call fails with [PermissionFailure] without
/// the admin claim, [SoundsUnavailableFailure] when the functions cannot be
/// called and [NetworkFailure] offline.
abstract interface class SoundsRepository {
  Future<Result<SoundsOverview>> load();

  /// Empties `sound_model` everywhere, onto template [version]; the new
  /// version's number. Fails with [SoundModelStaleFailure] when the
  /// template changed since [version].
  Future<Result<int>> resetModel(int version);
}
