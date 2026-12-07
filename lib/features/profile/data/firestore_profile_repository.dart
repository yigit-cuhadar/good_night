import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_firebase/forge_firebase.dart';

import '../domain/profile.dart';
import '../domain/profile_repository.dart';

/// `healthConsent` and `profile` of `users/{uid}`, as `firestore.rules`
/// checks them. Written with updates, so `settings` and the document's
/// other fields stay as they are.
class FirestoreProfileRepository implements ProfileRepository {
  FirestoreProfileRepository(FirebaseFirestore firestore)
    : _users = FirestoreCollection(
        firestore: firestore,
        path: 'users',
        fromMap: (_, data) => data,
        toMap: (data) => data,
      );

  final FirestoreCollection<Map<String, dynamic>> _users;

  @override
  Future<Result<void>> recordHealthConsent(String uid, int version) => guard(
    () => _users.update(uid, {
      'healthConsent': {'version': version, 'at': FieldValue.serverTimestamp()},
    }),
    mapper: mapFirebaseError,
  );

  @override
  Future<Result<void>> saveProfile(String uid, Profile profile) => guard(
    () => _users.update(uid, {'profile': toMap(profile)}),
    mapper: mapFirebaseError,
  );

  /// A field not said is left out.
  static Map<String, Object> toMap(Profile profile) => {
    'sleepGoalMinutes': profile.sleepGoalMinutes,
    'bedMinute': profile.bedMinute,
    'wakeMinute': profile.wakeMinute,
    'reasons': [for (final reason in profile.reasons) reason.name],
    'factors': [for (final factor in profile.factors) factor.name],
    'wearable': profile.wearable,
    'sex': ?profile.sex?.name,
    'birthYear': ?profile.birthYear,
  };
}
