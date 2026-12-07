import 'package:flutter_test/flutter_test.dart';
import 'package:forge_account/forge_account.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/profile/domain/profile.dart';
import 'package:good_night/features/profile/domain/profile_repository.dart';
import 'package:good_night/features/profile/domain/profile_usecases.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements ProfileRepository {}

class _MockSaveAnalyticsConsent extends Mock implements SaveAnalyticsConsent {}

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

  setUp(() {
    repository = _MockRepository();
    saveAnalytics = _MockSaveAnalyticsConsent();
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

  test('SaveProfile saves the profile for the user', () async {
    when(() => repository.saveProfile('u1', _profile))
        .thenAnswer((_) async => const Ok(null));

    final result = await SaveProfile(repository)((
      uid: 'u1',
      profile: _profile,
    ));

    expect(result.isOk, isTrue);
    verify(() => repository.saveProfile('u1', _profile)).called(1);
  });
}
