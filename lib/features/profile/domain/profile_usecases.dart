import 'package:forge_core/forge_core.dart';

import 'profile.dart';
import 'profile_repository.dart';

/// The version of the health data consent's text; raise it when the text
/// changes, so who agreed to which is known.
const healthConsentVersion = 1;

typedef ProfileAnswer = ({String uid, Profile profile});

/// forge_account's `SaveAnalyticsConsent`, which `ConsentCubit` follows;
/// typed by its interface so the domain stays free of Flutter.
typedef SaveAnalyticsAnswer = UseCase<void, ({String uid, bool consent})>;

/// Onboarding's one "Agree and continue": the health data consent and
/// analytics, both required (SPEC, Decisions › Consent). Analytics is
/// saved through forge_account first, so `ConsentCubit` applies it and the
/// user's document exists for the health consent.
class RecordConsent implements UseCase<void, String> {
  const RecordConsent(this._repository, this._saveAnalyticsConsent);
  final ProfileRepository _repository;
  final SaveAnalyticsAnswer _saveAnalyticsConsent;

  @override
  Future<Result<void>> call(String uid) async {
    final analytics = await _saveAnalyticsConsent((uid: uid, consent: true));
    if (!analytics.isOk) return analytics;
    return _repository.recordHealthConsent(uid, healthConsentVersion);
  }
}

/// Needs the consent recorded first ([RecordConsent]).
class SaveProfile implements UseCase<void, ProfileAnswer> {
  const SaveProfile(this._repository);
  final ProfileRepository _repository;

  @override
  Future<Result<void>> call(ProfileAnswer params) =>
      _repository.saveProfile(params.uid, params.profile);
}

/// What the user's document holds of them.
class GetStoredProfile implements UseCase<StoredProfile, String> {
  const GetStoredProfile(this._repository);
  final ProfileRepository _repository;

  @override
  Future<Result<StoredProfile>> call(String uid) => _repository.fetch(uid);
}
