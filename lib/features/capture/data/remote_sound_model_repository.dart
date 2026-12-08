import 'package:forge_core/forge_core.dart';
import 'package:forge_remote_config/forge_remote_config.dart';
import 'package:forge_remote_model/forge_remote_model.dart';

import '../domain/capture_entities.dart';
import '../domain/sound_model_repository.dart';

/// The release is the Remote Config value [key] (`forge_remote_model`'s
/// JSON, empty for none); its file is kept by `forge_remote_model`.
class RemoteSoundModelRepository implements SoundModelRepository {
  const RemoteSoundModelRepository(this._config, this._models);

  static const key = 'sound_model';

  final RemoteConfigRepository _config;
  final RemoteModelRepository _models;

  @override
  Future<Result<SoundModel?>> kept() async =>
      (await _models.current()).map(_toModel);

  @override
  Future<Result<SoundModel?>> update() async {
    final ModelRelease? release;
    try {
      release = ModelRelease.parse(_config.getString(key));
    } on FormatException catch (error) {
      return Err(ValidationFailure('$key: ${error.message}'));
    }
    return (await _models.update(release)).map(_toModel);
  }

  static SoundModel? _toModel(RemoteModel? model) =>
      model == null ? null : SoundModel(id: model.id, path: model.path);
}
