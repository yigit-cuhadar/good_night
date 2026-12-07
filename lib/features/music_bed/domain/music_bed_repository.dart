import 'package:forge_core/forge_core.dart';

/// Onboarding's music bed: one calm loop that fades in and out.
abstract interface class MusicBedRepository {
  /// Fades the bed in, taking the audio session so it sounds with the
  /// silent switch on; playing already, it plays on.
  Future<Result<void>> play();

  /// Fades the bed out and stops it, releasing the audio session; done once
  /// it is silent.
  Future<Result<void>> stop();
}
