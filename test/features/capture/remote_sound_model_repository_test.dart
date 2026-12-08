import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_remote_config/forge_remote_config.dart';
import 'package:forge_remote_model/forge_remote_model.dart';
import 'package:good_night/features/capture/data/remote_sound_model_repository.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:mocktail/mocktail.dart';

class _MockModels extends Mock implements RemoteModelRepository {}

const _hash =
    '0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef';
const _release = ModelRelease(
  id: 'gn-2',
  path: 'models/gn-2.mlmodel',
  sha256: _hash,
);
const _kept = RemoteModel(id: 'gn-2', path: '/c/sound_model/gn-2.mlmodel');
const _model = SoundModel(id: 'gn-2', path: '/c/sound_model/gn-2.mlmodel');

void main() {
  late FakeRemoteConfigRepository config;
  late _MockModels models;
  late RemoteSoundModelRepository repository;

  setUpAll(() => registerFallbackValue(_release));

  setUp(() {
    config = FakeRemoteConfigRepository({RemoteSoundModelRepository.key: ''});
    models = _MockModels();
    repository = RemoteSoundModelRepository(config, models);
  });

  test('kept is the downloaded model, if any', () async {
    when(() => models.current()).thenAnswer((_) async => const Ok(_kept));
    expect((await repository.kept()).valueOrNull, _model);
    when(() => models.current()).thenAnswer((_) async => const Ok(null));
    expect((await repository.kept()).valueOrNull, isNull);
  });

  test('update downloads the released model', () async {
    config.values[RemoteSoundModelRepository.key] =
        '{"id":"gn-2","path":"models/gn-2.mlmodel","sha256":"$_hash"}';
    when(() => models.update(any())).thenAnswer((_) async => const Ok(_kept));
    expect((await repository.update()).valueOrNull, _model);
    verify(() => models.update(_release)).called(1);
  });

  test('no release goes back to the built-in model', () async {
    when(() => models.update(null)).thenAnswer((_) async => const Ok(null));
    expect((await repository.update()).valueOrNull, isNull);
    verify(() => models.update(null)).called(1);
  });

  test('a release that cannot be read changes nothing', () async {
    config.values[RemoteSoundModelRepository.key] = '{"id":"gn-2"}';
    expect((await repository.update()).failureOrNull, isA<ValidationFailure>());
    verifyNever(() => models.update(any()));
  });

  test('a failed download is the failure', () async {
    config.values[RemoteSoundModelRepository.key] =
        '{"id":"gn-2","path":"models/gn-2.mlmodel","sha256":"$_hash"}';
    when(() => models.update(any()))
        .thenAnswer((_) async => const Err(NetworkFailure()));
    expect((await repository.update()).failureOrNull, isA<NetworkFailure>());
  });
}
