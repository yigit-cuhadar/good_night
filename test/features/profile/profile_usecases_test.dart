import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_account/forge_account.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/profile/domain/profile.dart';
import 'package:good_night/features/profile/domain/profile_repository.dart';
import 'package:good_night/features/profile/domain/profile_usecases.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements ProfileRepository {}

class _MockSaveAnalyticsConsent extends Mock implements SaveAnalyticsConsent {}

class _MockPending extends Mock implements PendingProfileRepository {}

const _profile = Profile(
  sleepGoalMinutes: 480,
  bedMinute: 23 * 60,
  wakeMinute: 7 * 60,
  reasons: {SleepReason.wakingRested},
  factors: {SleepFactor.noise},
  wearable: false,
);

void main() {
  late _MockRepository repository;
  late _MockSaveAnalyticsConsent saveAnalytics;
  late _MockPending pending;

  setUp(() {
    repository = _MockRepository();
    saveAnalytics = _MockSaveAnalyticsConsent();
    pending = _MockPending();
    when(() => pending.mark(any())).thenAnswer((_) async => const Ok(null));
    when(() => pending.clear()).thenAnswer((_) async => const Ok(null));
  });

  group('RecordConsent', () {
    test('saves analytics consent, then the health consent', () async {
      when(() => saveAnalytics((uid: 'u1', consent: true)))
          .thenAnswer((_) async => const Ok(null));
      when(() => repository.recordHealthConsent('u1', healthConsentVersion))
          .thenAnswer((_) async => const Ok(null));

      final result = await RecordConsent(repository, saveAnalytics)('u1');

      expect(result.isOk, isTrue);
      verifyInOrder([
        () => saveAnalytics((uid: 'u1', consent: true)),
        () => repository.recordHealthConsent('u1', healthConsentVersion),
      ]);
    });

    test('stops when analytics consent fails', () async {
      const failure = NetworkFailure('offline');
      when(() => saveAnalytics((uid: 'u1', consent: true)))
          .thenAnswer((_) async => const Err(failure));

      final result = await RecordConsent(repository, saveAnalytics)('u1');

      expect(result.failureOrNull, failure);
      verifyNever(() => repository.recordHealthConsent(any(), any()));
    });

    test('writes the server never answers (offline, queued) count as '
        'recorded after the wait, both within it', () async {
      final never = Completer<Result<void>>().future;
      when(() => saveAnalytics((uid: 'u1', consent: true)))
          .thenAnswer((_) => never);
      when(() => repository.recordHealthConsent('u1', healthConsentVersion))
          .thenAnswer((_) => never);

      final waited = Stopwatch()..start();
      final result = await RecordConsent(
        repository,
        saveAnalytics,
        serverWait: const Duration(milliseconds: 100),
      )('u1');

      expect(result.isOk, isTrue);
      expect(waited.elapsed, lessThan(const Duration(seconds: 1)));
      verify(() => repository.recordHealthConsent('u1', healthConsentVersion))
          .called(1);
    });

    test('returns the health consent failure', () async {
      const failure = PermissionFailure('denied');
      when(() => saveAnalytics((uid: 'u1', consent: true)))
          .thenAnswer((_) async => const Ok(null));
      when(() => repository.recordHealthConsent('u1', healthConsentVersion))
          .thenAnswer((_) async => const Err(failure));

      final result = await RecordConsent(repository, saveAnalytics)('u1');

      expect(result.failureOrNull, failure);
    });
  });

  group('SaveProfile', () {
    test('marks the write due, saves the profile, then unmarks it', () async {
      when(() => repository.saveProfile('u1', _profile))
          .thenAnswer((_) async => const Ok(null));

      final result = await SaveProfile(repository, pending)((
        uid: 'u1',
        profile: _profile,
      ));

      expect(result.isOk, isTrue);
      verifyInOrder([
        () => pending.mark('u1'),
        () => repository.saveProfile('u1', _profile),
        () => pending.clear(),
      ]);
    });

    test('a failed write stays due, marked again, and returns the '
        'failure', () async {
      const failure = NetworkFailure('offline');
      when(() => repository.saveProfile('u1', _profile))
          .thenAnswer((_) async => const Err(failure));

      final result = await SaveProfile(repository, pending)((
        uid: 'u1',
        profile: _profile,
      ));

      expect(result.failureOrNull, failure);
      verify(() => pending.mark('u1')).called(2);
      verifyNever(() => pending.clear());
    });

    test('a mark not kept still writes the profile', () async {
      when(() => pending.mark('u1'))
          .thenAnswer((_) async => const Err(UnknownFailure('disk')));
      when(() => repository.saveProfile('u1', _profile))
          .thenAnswer((_) async => const Ok(null));

      final result = await SaveProfile(repository, pending)((
        uid: 'u1',
        profile: _profile,
      ));

      expect(result.isOk, isTrue);
      verify(() => repository.saveProfile('u1', _profile)).called(1);
    });
  });
}
