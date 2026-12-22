import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_firebase/forge_firebase.dart';

import '../../../core/storage/cancellable_write.dart';
import '../domain/training_entities.dart';
import '../domain/training_repositories.dart';

/// [TrainingStoreRepository] in the project's training bucket
/// (`<project>-training`, [bucket]), as `storage.training.rules` accepts.
class FirebaseTrainingStoreRepository implements TrainingStoreRepository {
  FirebaseTrainingStoreRepository(this._storage, {required this._uid});

  final FirebaseStorage _storage;
  final String? Function() _uid;
  final _upload = CancellableWrite();

  /// The training bucket of the Firebase project [projectId].
  static String bucket(String projectId) => 'gs://$projectId-training';

  @override
  bool get signedIn => _uid() != null;

  @override
  Future<Result<void>> uploadSegments(DateTime day, String file) =>
      _put(day, segments, file, 'application/zip');

  @override
  Future<Result<void>> uploadManifest(DateTime day, String file) =>
      _put(day, manifest, file, 'application/gzip');

  @override
  void cancelUpload() => _upload.cancel();

  Future<Result<void>> _put(
    DateTime day,
    String name,
    String file,
    String type,
  ) => guard(
    () => _upload.run(
      _storage
          .ref(path(_signedIn(), day, name))
          .putFile(File(file), SettableMetadata(contentType: type)),
    ),
    mapper: _mapError,
  );

  String _signedIn() =>
      _uid() ?? (throw const AuthFailure('Nobody is signed in'));

  static const segments = 'segments.zip';
  static const manifest = 'night.json.gz';

  static String path(String uid, DateTime day, String name) =>
      'training/$uid/${trainingDay(day)}/$name';

  /// Storage's refusal (`unauthorized`) and its giving up on a bad
  /// connection, which forge_firebase does not map.
  static Failure? _mapError(Object error) => switch (error) {
    FirebaseException(code: 'unauthorized', :final message) =>
      PermissionFailure(message ?? 'Refused', error),
    FirebaseException(code: 'retry-limit-exceeded', :final message) =>
      NetworkFailure(message ?? 'Offline', error),
    _ => mapFirebaseError(error),
  };
}
