import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_firebase/forge_firebase.dart';

import '../../soundscape/data/drift_saved_sounds_repository.dart';
import '../domain/backup_repositories.dart';
import 'list_documents.dart';

/// Each synced setting at `users/{uid}/settings/{group}`, its value the
/// device's JSON in `value`; the saved mix's JSON is the document itself,
/// so `firestore.rules` can check it. Only their owner may read or write
/// them.
class FirestoreCloudSettingsRepository implements CloudSettingsRepository {
  const FirestoreCloudSettingsRepository(this._firestore);

  final FirebaseFirestore _firestore;

  /// The groups whose JSON object is the document.
  static const _asFields = {DriftSavedSoundsRepository.key};

  static String _path(String uid) => 'users/$uid/settings';

  /// A value that is not a string, or a mix that is not one, is none.
  static ({String group, String? value}) _fromMap(
    String group,
    Map<String, dynamic> data,
  ) => (
    group: group,
    value: switch (data['value']) {
      final String value => value,
      _ when _asFields.contains(group) => jsonEncode(_sorted(data)),
      _ => null,
    },
  );

  FirestoreCollection<({String group, String? value})> _settings(String uid) =>
      FirestoreCollection(
        firestore: _firestore,
        path: _path(uid),
        fromMap: _fromMap,
        toMap: (setting) => _asFields.contains(setting.group)
            ? jsonDecode(setting.value!) as Map<String, dynamic>
            : {'value': setting.value},
      );

  /// [map] with its keys, and its maps' keys, in order: the device writes
  /// the mix that way, so an unchanged mix reads back as the same string.
  static Map<String, Object?> _sorted(Map<String, dynamic> map) => {
    for (final key in map.keys.toList()..sort())
      key: switch (map[key]) {
        final List<dynamic> list => [
          for (final item in list)
            item is Map<String, dynamic> ? _sorted(item) : item,
        ],
        final Map<String, dynamic> inner => _sorted(inner),
        final value => value,
      },
  };

  @override
  Future<Result<Map<String, String>>> fetch(
    String uid, {
    required bool fromServer,
  }) => guard(() async {
    final settings = await listDocuments(
      _firestore,
      _path(uid),
      _fromMap,
      fromServer: fromServer,
    );
    return {for (final setting in settings) setting.group: ?setting.value};
  }, mapper: mapFirebaseError);

  @override
  Future<Result<void>> put(String uid, String group, String value) => guard(
    () => _settings(uid).set(group, (group: group, value: value)),
    mapper: mapFirebaseError,
  );
}
