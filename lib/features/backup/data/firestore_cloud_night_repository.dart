import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_firebase/forge_firebase.dart';

import '../../night/domain/night_repository.dart';
import '../domain/backup_repositories.dart';
import 'cloud_night_map.dart';
import 'list_documents.dart';

/// A document as read: no [day] when its id is none, no [entry] when it
/// cannot be read.
typedef _Read = ({DateTime? day, NightEntry? entry});

/// The nights at `users/{uid}/nights/{day}` ([CloudNightMap]); only their
/// owner may read or write them (`firestore.rules`).
class FirestoreCloudNightRepository implements CloudNightRepository {
  const FirestoreCloudNightRepository(this._firestore);

  final FirebaseFirestore _firestore;

  static String _path(String uid) => 'users/$uid/nights';

  FirestoreCollection<_Read> _nights(String uid) => FirestoreCollection(
    firestore: _firestore,
    path: _path(uid),
    fromMap: _fromMap,
    toMap: (night) => CloudNightMap.toMap(night.entry!),
  );

  static _Read _fromMap(String id, Map<String, dynamic> data) {
    final day = DateTime.tryParse('${id}T00:00:00Z');
    return (
      day: day,
      entry: day == null ? null : CloudNightMap.fromMap(day, data),
    );
  }

  @override
  Future<Result<CloudNights>> fetch(String uid, {required bool fromServer}) =>
      _read(
        () => listDocuments(
          _firestore,
          _path(uid),
          _fromMap,
          fromServer: fromServer,
        ),
      );

  @override
  Future<Result<CloudNights>> fetchDays(String uid, Set<DateTime> days) =>
      _read(() async {
        final nights = _firestore.collection(_path(uid));
        const server = GetOptions(source: Source.server);
        final docs = await Future.wait([
          for (final day in days) nights.doc(dayKey(day)).get(server),
        ]);
        return [
          for (final doc in docs)
            if (doc.data() case final data?) _fromMap(doc.id, data),
        ];
      });

  static Future<Result<CloudNights>> _read(
    Future<List<_Read>> Function() nights,
  ) => guard(() async {
    final read = await nights();
    return (
      nights: [for (final night in read) ?night.entry],
      unreadable: {
        for (final night in read)
          if (night.entry == null) ?night.day,
      },
    );
  }, mapper: mapFirebaseError);

  @override
  Future<Result<void>> put(String uid, NightEntry entry) => guard(
    () => _nights(uid).set(dayKey(entry.day), (day: entry.day, entry: entry)),
    mapper: mapFirebaseError,
  );

  static String dayKey(DateTime day) =>
      '${day.year.toString().padLeft(4, '0')}-'
      '${day.month.toString().padLeft(2, '0')}-'
      '${day.day.toString().padLeft(2, '0')}';
}
