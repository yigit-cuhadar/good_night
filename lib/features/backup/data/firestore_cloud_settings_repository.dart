import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_firebase/forge_firebase.dart';

import '../domain/backup_repositories.dart';

/// Each synced setting at `users/{uid}/settings/{group}`, its value the
/// device's JSON in `value`; only their owner may read or write them
/// (`firestore.rules`).
class FirestoreCloudSettingsRepository implements CloudSettingsRepository {
  const FirestoreCloudSettingsRepository(this._firestore);

  final FirebaseFirestore _firestore;

  /// A value that is not a string is none.
  FirestoreCollection<({String group, String? value})> _settings(String uid) =>
      FirestoreCollection(
        firestore: _firestore,
        path: 'users/$uid/settings',
        fromMap: (group, data) => (
          group: group,
          value: switch (data['value']) {
            final String value => value,
            _ => null,
          },
        ),
        toMap: (setting) => {'value': setting.value},
      );

  @override
  Future<Result<Map<String, String>>> fetch(String uid) => guard(
    () async => {
      for (final setting in await _settings(uid).list())
        setting.group: ?setting.value,
    },
    mapper: mapFirebaseError,
  );

  @override
  Future<Result<void>> put(String uid, String group, String value) => guard(
    () => _settings(uid).set(group, (group: group, value: value)),
    mapper: mapFirebaseError,
  );
}
