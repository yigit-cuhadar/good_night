import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_firebase/forge_firebase.dart';

import '../../night/domain/night_repository.dart';
import '../domain/backup_repositories.dart';
import 'cloud_night_map.dart';

/// The nights at `users/{uid}/nights/{day}` ([CloudNightMap]); only their
/// owner may read or write them (`firestore.rules`).
class FirestoreCloudNightRepository implements CloudNightRepository {
  const FirestoreCloudNightRepository(this._firestore);

  final FirebaseFirestore _firestore;

  /// A document that cannot be read holds no entry.
  FirestoreCollection<({NightEntry? entry})> _nights(String uid) =>
      FirestoreCollection(
        firestore: _firestore,
        path: 'users/$uid/nights',
        fromMap: (id, data) => (
          entry: switch (DateTime.tryParse('${id}T00:00:00Z')) {
            final day? => CloudNightMap.fromMap(day, data),
            null => null,
          },
        ),
        toMap: (night) => CloudNightMap.toMap(night.entry!),
      );

  @override
  Future<Result<List<NightEntry>>> fetch(String uid) => guard(
    () async => [for (final night in await _nights(uid).list()) ?night.entry],
    mapper: mapFirebaseError,
  );

  @override
  Future<Result<void>> put(String uid, NightEntry entry) => guard(
    () => _nights(uid).set(dayKey(entry.day), (entry: entry)),
    mapper: mapFirebaseError,
  );

  static String dayKey(DateTime day) =>
      '${day.year.toString().padLeft(4, '0')}-'
      '${day.month.toString().padLeft(2, '0')}-'
      '${day.day.toString().padLeft(2, '0')}';
}
