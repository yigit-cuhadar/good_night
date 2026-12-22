import 'dart:async';

import 'package:forge_core/forge_core.dart';

import 'profile.dart';
import 'profile_repository.dart';

/// The version of the health data consent's text; raise it when the text
/// changes, so who agreed to which is known.
const healthConsentVersion = 5;

typedef ProfileAnswer = ({String uid, Profile profile});

/// forge_account's `SaveAnalyticsConsent`, which `ConsentCubit` follows;
/// typed by its interface so the domain stays free of Flutter.
typedef SaveAnalyticsAnswer = UseCase<void, ({String uid, bool consent})>;

/// Onboarding's one "Agree and continue": a yes to analytics, on until
/// then by default, and the health data consent, which also lets analytics
/// carry the phone's night results (SPEC Decisions › Consent). Analytics
/// is saved through forge_account first, so `ConsentCubit` applies it and
/// the user's document exists for the health consent.
///
/// Both writes start at once, analytics first so that the document it
/// creates is there for the health consent, and the server is waited for
/// at most [serverWait]: offline, Firestore keeps them queued on the
/// device, across relaunches, and sends them once online, so they count
/// as recorded. A refusal within the wait (permission denied) is a
/// failure; one after it is only logged.
class RecordConsent implements UseCase<void, String> {
  const RecordConsent(
    this._repository,
    this._saveAnalyticsConsent, {
    this.serverWait = const Duration(seconds: 5),
  });
  final ProfileRepository _repository;
  final SaveAnalyticsAnswer _saveAnalyticsConsent;
  final Duration serverWait;

  @override
  Future<Result<void>> call(String uid) async {
    final writes = [
      _saveAnalyticsConsent((uid: uid, consent: true)),
      _repository.recordHealthConsent(uid, healthConsentVersion),
    ];
    final settled = await Future.wait([
      for (final write in writes)
        // Typed afresh: a future of Ok or Err alone is a Result's too.
        write
            .then<Result<void>?>((result) => result)
            .timeout(
              serverWait,
              onTimeout: () {
                unawaited(write.then(_logLate));
                return null;
              },
            ),
    ]);
    return settled.whereType<Err<void>>().firstOrNull ?? const Ok(null);
  }

  static void _logLate(Result<void> result) {
    if (result case Err(:final failure)) {
      Log.e('profile', 'consent refused after the wait: ${failure.message}');
    }
  }
}

/// Needs the consent recorded first ([RecordConsent]). The write is
/// marked due first and unmarked once done, so one that fails, or never
/// ends, is tried again (`RetryProfile`); marked again when it fails, as a
/// write that ended meanwhile unmarked it.
class SaveProfile implements UseCase<void, ProfileAnswer> {
  const SaveProfile(this._repository, this._pending);
  final ProfileRepository _repository;
  final PendingProfileRepository _pending;

  @override
  Future<Result<void>> call(ProfileAnswer params) async {
    _logMark(await _pending.mark(params.uid));
    final saved = await _repository.saveProfile(params.uid, params.profile);
    _logMark(
      saved.isOk ? await _pending.clear() : await _pending.mark(params.uid),
    );
    return saved;
  }
}

/// A mark not kept only loses the retry; the write goes on.
void _logMark(Result<void> marked) {
  if (marked case Err(:final failure)) {
    Log.e('profile', 'retry mark not kept: ${failure.message}');
  }
}

/// What the user's document holds of them.
class GetStoredProfile implements UseCase<StoredProfile, String> {
  const GetStoredProfile(this._repository);
  final ProfileRepository _repository;

  @override
  Future<Result<StoredProfile>> call(String uid) => _repository.fetch(uid);
}
