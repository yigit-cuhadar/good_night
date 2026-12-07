import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_firebase/forge_firebase.dart';

import '../domain/sound_event.dart';
import '../domain/sound_repositories.dart';

/// Clip files in the cloud, at paths under the user's folder. Throws.
abstract interface class ClipFiles {
  Future<void> upload(String path, String file);

  /// Deletes the file at [path]; one already gone is fine.
  Future<void> delete(String path);
}

/// [ClipFiles] in Cloud Storage; only their owner may read or write them
/// (`storage.rules`).
class StorageClipFiles implements ClipFiles {
  const StorageClipFiles(this._storage);

  final FirebaseStorage _storage;

  @override
  Future<void> upload(String path, String file) => _storage
      .ref(path)
      .putFile(File(file), SettableMetadata(contentType: 'audio/mp4'));

  @override
  Future<void> delete(String path) async {
    try {
      await _storage.ref(path).delete();
    } on FirebaseException catch (error) {
      if (error.code != 'object-not-found') rethrow;
    }
  }
}

/// The clip at `users/{uid}/clips/{day}/{id}` and its event at
/// `users/{uid}/nights/{day}/sounds/{id}`, which a deleted clip keeps as a
/// tombstone (`deleted`), as `firestore.rules` and `storage.rules` accept.
class FirebaseClipBackupRepository implements ClipBackupRepository {
  const FirebaseClipBackupRepository(
    this._firestore,
    this._files, {
    required this._uid,
  });

  /// `users/{uid}.backup` before the user has set it. Feature 16's switch
  /// sets it.
  static const backupByDefault = true;

  final FirebaseFirestore _firestore;
  final ClipFiles _files;
  final String? Function() _uid;

  @override
  bool get signedIn => _uid() != null;

  @override
  Future<Result<bool>> enabled() => guard(() async {
    final uid = _uid();
    if (uid == null) return false;
    final user = await _firestore.doc('users/$uid').get();
    return user.data()?['backup'] as bool? ?? backupByDefault;
  }, mapper: mapFirebaseError);

  @override
  Future<Result<void>> upload(SoundEvent event, String file) => guard(() async {
    final uid = _signedIn();
    await _files.upload(clipPath(uid, event), file);
    await _firestore.doc(eventPath(uid, event)).set(toMap(event));
  }, mapper: mapFirebaseError);

  @override
  Future<Result<void>> remove(SoundEvent event) => guard(() async {
    final uid = _signedIn();
    await _files.delete(clipPath(uid, event));
    await _firestore
        .doc(eventPath(uid, event))
        .set(toMap(event, deleted: true));
  }, mapper: mapFirebaseError);

  String _signedIn() =>
      _uid() ?? (throw const AuthFailure('Nobody is signed in'));

  static String _day(DateTime day) =>
      '${day.year.toString().padLeft(4, '0')}-'
      '${day.month.toString().padLeft(2, '0')}-'
      '${day.day.toString().padLeft(2, '0')}';

  static String clipPath(String uid, SoundEvent event) =>
      'users/$uid/clips/${_day(event.day)}/${event.id}';

  static String eventPath(String uid, SoundEvent event) =>
      'users/$uid/nights/${_day(event.day)}/sounds/${event.id}';

  /// The event as `firestore.rules` checks it.
  static Map<String, Object> toMap(SoundEvent event, {bool deleted = false}) =>
      {
        'at': Timestamp.fromDate(event.at),
        'kind': event.kind.name,
        'seconds': event.length.inMilliseconds / 1000,
        'peak': event.peak,
        'deleted': deleted,
      };
}
