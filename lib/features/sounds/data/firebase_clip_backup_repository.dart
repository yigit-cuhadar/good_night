import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_firebase/forge_firebase.dart';

import '../../../core/storage/cancellable_write.dart';
import '../domain/sound_event.dart';
import '../domain/sound_repositories.dart';

/// Clip files in the cloud, at paths under the user's folder. Throws.
abstract interface class ClipFiles {
  Future<void> upload(String path, String file);

  /// Ends the upload under way, which throws.
  void cancelUpload();

  /// Deletes the file at [path]; one already gone is fine.
  Future<void> delete(String path);

  /// Writes the file at [path] to [file].
  Future<void> download(String path, String file);
}

/// [ClipFiles] in Cloud Storage; only their owner may read or write them
/// (`storage.rules`).
class StorageClipFiles implements ClipFiles {
  StorageClipFiles(this._storage);

  final FirebaseStorage _storage;
  final _upload = CancellableWrite();

  @override
  Future<void> upload(String path, String file) => _upload.run(
    _storage
        .ref(path)
        .putFile(File(file), SettableMetadata(contentType: 'audio/mp4')),
  );

  @override
  void cancelUpload() => _upload.cancel();

  @override
  Future<void> delete(String path) async {
    try {
      await _storage.ref(path).delete();
    } on FirebaseException catch (error) {
      if (error.code != 'object-not-found') rethrow;
    }
  }

  @override
  Future<void> download(String path, String file) async {
    await _storage.ref(path).writeToFile(File(file));
  }
}

/// The clip at `users/{uid}/clips/{day}/{id}` and its event at
/// `users/{uid}/nights/{day}/sounds/{id}`, which a deleted clip keeps as a
/// tombstone (`deleted`), as `firestore.rules` and `storage.rules` accept.
class FirebaseClipBackupRepository implements ClipBackupRepository {
  FirebaseClipBackupRepository(
    this._firestore,
    this._files, {
    required this._uid,
    required this._temporary,
  });

  final FirebaseFirestore _firestore;
  final ClipFiles _files;
  final String? Function() _uid;

  /// A folder for downloads on their way to the device's clips.
  final Future<String> Function() _temporary;

  /// Every write but a clip's upload, and a removal's read.
  final _write = CancellableWrite();

  @override
  String? get user => _uid();

  @override
  Future<Result<void>> upload(SoundEvent event, String file) => guard(() async {
    final uid = _signedIn();
    await _files.upload(clipPath(uid, event), file);
    await _write.run(_firestore.doc(eventPath(uid, event)).set(toMap(event)));
  }, mapper: mapFirebaseError);

  @override
  void cancel() {
    _files.cancelUpload();
    _write.cancel();
  }

  @override
  Future<Result<void>> remove(SoundEvent event) => guard(() async {
    final uid = _signedIn();
    final doc = _firestore.doc(eventPath(uid, event));
    DocumentSnapshot<Map<String, dynamic>>? held;
    await _write.run(doc.get().then((snapshot) => held = snapshot));
    // Another phone's night may have the day, and the id, by now.
    if (held?.data()?['at'] case final Timestamp at
        when at != Timestamp.fromDate(event.at)) {
      return;
    }
    await _write.run(_files.delete(clipPath(uid, event)));
    await _write.run(doc.set(toMap(event, deleted: true)));
  }, mapper: mapFirebaseError);

  @override
  Future<Result<List<RestoredClip>>> restore(DateTime day, {DateTime? from}) =>
      guard(() async {
        final uid = _signedIn();
        final key = _day(day);
        final sounds = await _firestore
            .collection('users/$uid/nights/$key/sounds')
            .where('deleted', isEqualTo: false)
            .get();
        final folder = await _temporary();
        final restored = <RestoredClip>[];
        for (final doc in sounds.docs) {
          final event = fromMap(day, doc.id, doc.data());
          if (event == null) continue;
          if (from != null && event.at.isBefore(from)) continue;
          final file = '$folder/restore-$key-${doc.id}.m4a';
          await _files.download(clipPath(uid, event), file);
          restored.add((event: event, file: file));
        }
        return restored;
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
        'model': ?event.model,
        'label': ?event.label?.name,
      };

  /// The event [toMap] wrote, without a clip yet; null when it cannot be
  /// read.
  static SoundEvent? fromMap(
    DateTime day,
    String id,
    Map<String, dynamic> data,
  ) {
    try {
      return SoundEvent(
        day: day,
        id: id,
        at: (data['at'] as Timestamp).toDate().toUtc(),
        length: Duration(
          milliseconds: ((data['seconds'] as num) * 1000).round(),
        ),
        kind: SoundKind.values.byName(data['kind'] as String),
        peak: (data['peak'] as num).toDouble(),
        model: data['model'] as String?,
        label: switch (data['label']) {
          final String label => SoundKind.values.byName(label),
          _ => null,
        },
      );
    } catch (error, stack) {
      Log.e('backup', 'unreadable sound $id', error, stack);
      return null;
    }
  }
}
