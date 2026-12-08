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
  Future<Result<StoredProfile>> fetch(String uid) => guard(() async {
    final Map<String, dynamic> data;
    try {
      data = await _users.get(uid);
    } on NotFoundFailure {
      return (consented: false, profile: null);
    }
    return (
      consented: data['healthConsent'] != null,
      profile: switch (data['profile']) {
        final Map<String, dynamic> profile => fromMap(profile),
        _ => null,
      },
    );
  }, mapper: mapFirebaseError);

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

  /// A name no longer known is left out.
  static Profile fromMap(Map<String, dynamic> map) {
    Set<T> named<T extends Enum>(List<T> values, String field) => {
      for (final name in map[field] as List<dynamic>) ?values.asNameMap()[name],
    };
    return Profile(
      sleepGoalMinutes: map['sleepGoalMinutes'] as int,
      bedMinute: map['bedMinute'] as int,
      wakeMinute: map['wakeMinute'] as int,
      reasons: named(SleepReason.values, 'reasons'),
      factors: named(SleepFactor.values, 'factors'),
      wearable: map['wearable'] as bool,
      sex: Sex.values.asNameMap()[map['sex']],
      birthYear: map['birthYear'] as int?,
    );
  }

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
