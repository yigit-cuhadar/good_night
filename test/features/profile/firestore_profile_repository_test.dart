import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/profile/data/firestore_profile_repository.dart';
import 'package:good_night/features/profile/domain/profile.dart';

const _profile = Profile(
  sleepGoalMinutes: 480,
  bedMinute: 23 * 60,
  wakeMinute: 7 * 60,
  reasons: {SleepReason.fallingAsleep, SleepReason.snoring},
  factors: {SleepFactor.stress, SleepFactor.partner},
  wearable: true,
  sex: Sex.female,
  birthYear: 1990,
);

void main() {
  late FakeFirebaseFirestore firestore;
  late FirestoreProfileRepository repository;

  DocumentReference<Map<String, dynamic>> user() =>
      firestore.collection('users').doc('u1');

  setUp(() async {
    firestore = FakeFirebaseFirestore();
    repository = FirestoreProfileRepository(firestore);
    await user().set({
      'settings': {'analyticsConsent': true},
    });
  });

  test('the health consent is stamped with the server time and keeps '
      'settings', () async {
    final result = await repository.recordHealthConsent('u1', 1);

    expect(result.isOk, isTrue);
    final data = (await user().get()).data()!;
    expect(data['settings'], {'analyticsConsent': true});
    expect(data['healthConsent']['version'], 1);
    expect(data['healthConsent']['at'], isA<Timestamp>());
  });

  // fake_cloud_firestore merges a map an update writes; Firestore replaces
  // it, so an earlier profile's sex or birth year is not checked here.
  test('the profile is written beside settings, unsaid fields left '
      'out', () async {
    const unsaid = Profile(
      sleepGoalMinutes: 450,
      bedMinute: 0,
      wakeMinute: 450,
      reasons: {},
      factors: {},
      wearable: false,
    );
    final result = await repository.saveProfile('u1', unsaid);

    expect(result.isOk, isTrue);
    expect((await user().get()).data(), {
      'settings': {'analyticsConsent': true},
      'profile': {
        'sleepGoalMinutes': 450,
        'bedMinute': 0,
        'wakeMinute': 450,
        'reasons': <String>[],
        'factors': <String>[],
        'wearable': false,
      },
    });
  });

  test('every field as the rules name it', () {
    expect(FirestoreProfileRepository.toMap(_profile), {
      'sleepGoalMinutes': 480,
      'bedMinute': 1380,
      'wakeMinute': 420,
      'reasons': ['fallingAsleep', 'snoring'],
      'factors': ['stress', 'partner'],
      'wearable': true,
      'sex': 'female',
      'birthYear': 1990,
    });
    final rules = File('firestore.rules').readAsStringSync();
    // The quoted names of the list literal after [opening] in isProfile.
    Set<String> listed(String opening) {
      final list = RegExp('${RegExp.escape(opening)}\\[([^\\]]*)\\]')
          .firstMatch(rules);
      expect(list, isNotNull, reason: opening);
      return {
        for (final name in RegExp("'(\\w+)'").allMatches(list!.group(1)!))
          name.group(1)!,
      };
    }

    expect(listed('profile.reasons.hasOnly('), {
      for (final reason in SleepReason.values) reason.name,
    });
    expect(listed('profile.factors.hasOnly('), {
      for (final factor in SleepFactor.values) factor.name,
    });
    expect(listed('profile.sex in '), {for (final sex in Sex.values) sex.name});
    expect(
      listed('profile.keys().hasOnly('),
      FirestoreProfileRepository.toMap(_profile).keys.toSet(),
    );
  });

  test('without the user document a write fails', () async {
    final result = await repository.saveProfile('u2', _profile);

    expect(result.failureOrNull, isA<Failure>());
  });

  test('fetch reads the consent and the profile back; no document has '
      'neither', () async {
    expect((await repository.fetch('u1')).valueOrNull, (
      consented: false,
      profile: null,
    ));
    await repository.recordHealthConsent('u1', 1);
    await repository.saveProfile('u1', _profile);
    expect((await repository.fetch('u1')).valueOrNull, (
      consented: true,
      profile: _profile,
    ));
    expect((await repository.fetch('nobody')).valueOrNull, (
      consented: false,
      profile: null,
    ));
  });
}
