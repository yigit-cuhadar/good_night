import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_firebase/forge_firebase.dart';

import '../../soundscape/data/mix_json.dart';
import '../domain/backup_repositories.dart';

/// Each named mix at `users/{uid}/mixes/{id}`: `name`, `theme`, `layers`
/// and `createdAt` (a timestamp), so `firestore.rules` can check them; its
/// value is the device's JSON ([MixJson.named]). Only their owner may read,
/// write or delete them.
class FirestoreCloudMixRepository implements CloudMixRepository {
  const FirestoreCloudMixRepository(this._firestore);

  final FirebaseFirestore _firestore;

  /// A document that is not a mix has no value.
  FirestoreCollection<({String id, String? value})> _mixes(String uid) =>
      FirestoreCollection(
        firestore: _firestore,
        path: 'users/$uid/mixes',
        fromMap: (id, data) => (id: id, value: _value(id, data)),
        toMap: (mix) {
          final named = MixJson.namedOf(mix.id, mix.value!);
          return {
            'createdAt': Timestamp.fromDate(named.createdAt),
            'layers': MixJson.layers(named.mix),
            'name': named.name,
            'theme': named.mix.theme,
          };
        },
      );

  static String? _value(String id, Map<String, dynamic> data) {
    try {
      final createdAt = (data['createdAt'] as Timestamp).toDate().toUtc();
      return MixJson.named(
        MixJson.namedOf(
          id,
          jsonEncode({
            'createdAt': createdAt.toIso8601String(),
            'layers': data['layers'],
            'name': data['name'],
            'theme': data['theme'],
          }),
        ),
      );
    } catch (error) {
      Log.e('backup', 'mix $id not read', error);
      return null;
    }
  }

  /// A document that is not a mix is unreadable.
  @override
  Future<Result<MixValues>> fetch(String uid) => guard(() async {
    final mixes = await _mixes(uid).list();
    return (
      values: {for (final mix in mixes) mix.id: ?mix.value},
      unreadable: {
        for (final mix in mixes)
          if (mix.value == null) mix.id,
      },
    );
  }, mapper: mapFirebaseError);

  @override
  Future<Result<void>> put(String uid, String id, String value) => guard(
    () => _mixes(uid).set(id, (id: id, value: value)),
    mapper: mapFirebaseError,
  );

  @override
  Future<Result<void>> delete(String uid, String id) =>
      guard(() => _mixes(uid).delete(id), mapper: mapFirebaseError);
}
