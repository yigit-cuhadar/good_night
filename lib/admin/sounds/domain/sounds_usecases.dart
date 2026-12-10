import 'package:forge_core/forge_core.dart';

import 'sounds_overview.dart';
import 'sounds_repository.dart';

class LoadSoundsOverview implements UseCase<SoundsOverview, NoParams> {
  const LoadSoundsOverview(this._repository);
  final SoundsRepository _repository;

  @override
  Future<Result<SoundsOverview>> call(NoParams params) => _repository.load();
}

/// Takes every app back to Apple's built-in model, onto the template
/// version the page loaded.
class ResetSoundModel implements UseCase<int, int> {
  const ResetSoundModel(this._repository);
  final SoundsRepository _repository;

  @override
  Future<Result<int>> call(int version) => _repository.resetModel(version);
}
