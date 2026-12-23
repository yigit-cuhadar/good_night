import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';

import '../../alarm/domain/alarm_settings.dart';
import '../../alarm/domain/alarm_settings_repository.dart';
import '../../capture/domain/night_capture_repository.dart';
import '../../health/domain/health_usecases.dart';
import '../../night/domain/sleep_targets.dart';
import '../../night/domain/sleep_targets_repository.dart';
import '../../profile/domain/profile.dart';
import '../../profile/domain/profile_repository.dart';
import '../../reminder/domain/reminder_repositories.dart';
import '../../reminder/domain/reminder_settings.dart';
import '../../sun/domain/sky.dart';
import '../../sun/domain/sun_repository.dart';
import 'onboarding.dart';
import 'onboarding_events.dart';
import 'onboarding_repository.dart';
import 'plan_lines.dart';
import 'sleep_plan.dart';

typedef OnboardingAt = ({OnboardingStep step, OnboardingAnswers answers});

class GetOnboarding implements UseCase<Onboarding, NoParams> {
  const GetOnboarding(this._repository);
  final OnboardingRepository _repository;

  @override
  Future<Result<Onboarding>> call([NoParams params = const NoParams()]) =>
      _repository.get();
}

class WatchOnboarding {
  const WatchOnboarding(this._repository);
  final OnboardingRepository _repository;

  Stream<Onboarding> call() => _repository.watch();
}

/// Keeps the step reached and the answers so far, to resume there, over a
/// row that cannot be read too. Past the steps the stage and the consent
/// owed stay as kept; in them an owed consent is another user's, dropped.
class SaveOnboardingStep implements UseCase<void, OnboardingAt> {
  const SaveOnboardingStep(this._repository);
  final OnboardingRepository _repository;

  @override
  Future<Result<void>> call(OnboardingAt params) async {
    Onboarding at(OnboardingProgress kept) => Onboarding(
      progress: OnboardingProgress(
        step: params.step,
        stage: kept.stage,
        consentOwedBy: kept.stage == OnboardingStage.steps
            ? null
            : kept.consentOwedBy,
      ),
      answers: params.answers,
    );
    final kept = await _repository.update((kept) => at(kept.progress));
    return kept.isOk ? kept : _repository.save(at(const OnboardingProgress()));
  }
}

/// Keeps where the flow stands: an account that owes the consent, or the
/// end of the flow past the steps. The answers stay as kept, as a backup
/// run may be restoring the account's ([RestoreOnboardingAnswers]).
class KeepOnboarding implements UseCase<void, OnboardingProgress> {
  const KeepOnboarding(this._repository);
  final OnboardingRepository _repository;

  @override
  Future<Result<void>> call(OnboardingProgress params) => _repository.update(
    (kept) => Onboarding(progress: params, answers: kept.answers),
  );
}

/// Ends the steps after sign-in: the paywall comes next, also after a
/// relaunch. The answers stay as kept, as in [KeepOnboarding]; the given
/// ones are kept only over a row that cannot be read.
class ReachOnboardingPaywall implements UseCase<void, OnboardingAt> {
  const ReachOnboardingPaywall(this._repository);
  final OnboardingRepository _repository;

  @override
  Future<Result<void>> call(OnboardingAt params) async {
    final progress = OnboardingProgress(
      step: params.step,
      stage: OnboardingStage.paywall,
    );
    final kept = await _repository.update(
      (kept) => Onboarding(progress: progress, answers: kept.answers),
    );
    if (kept.isOk) return kept;
    return _repository.save(
      Onboarding(progress: progress, answers: params.answers),
    );
  }
}

/// Keeps that the trial step before the paywall was passed, so a relaunch
/// opens the paywall itself; the rest stays as kept.
class MarkTrialStepSeen implements UseCase<void, NoParams> {
  const MarkTrialStepSeen(this._repository);
  final OnboardingRepository _repository;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _repository.update(
        (kept) => Onboarding(
          progress: OnboardingProgress(
            step: kept.progress.step,
            stage: kept.progress.stage,
            consentOwedBy: kept.progress.consentOwedBy,
            trialStepSeen: true,
          ),
          answers: kept.answers,
        ),
      );
}

/// Marks onboarding done once the paywall is passed, keeping its step and
/// answers, and logs `onboarding_complete` when it was not done before.
class CompleteOnboarding implements UseCase<void, NoParams> {
  const CompleteOnboarding(this._repository, this._events);
  final OnboardingRepository _repository;
  final OnboardingEvents _events;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    var wasDone = false;
    final saved = await _repository.update((kept) {
      wasDone = kept.progress.stage == OnboardingStage.done;
      return Onboarding(
        progress: OnboardingProgress(
          step: kept.progress.step,
          stage: OnboardingStage.done,
        ),
        answers: kept.answers,
      );
    });
    if (saved is Ok && !wasDone) {
      await _events.onboardingComplete();
    }
    return saved;
  }
}

/// Takes the answers of the account's profile, from another install,
/// keeping the progress.
class RestoreOnboardingAnswers implements UseCase<void, Profile> {
  const RestoreOnboardingAnswers(this._repository);
  final OnboardingRepository _repository;

  @override
  Future<Result<void>> call(Profile params) => _repository.update(
    (kept) => Onboarding(
      progress: kept.progress,
      answers: kept.answers.restoring(params),
    ),
  );
}

/// Writes the profile again when a write for the signed-in [uid] is due
/// (`SaveProfile` marks it), from the answers on the device, and unmarks
/// it once written; the write replaces the profile whole, so it may run
/// any number of times. A write due for another uid is dropped: a sign-in
/// to another account writes nothing to it, and the guest is gone; so is
/// one whose answers make no profile. Gives whether it wrote.
class RetryProfile implements UseCase<bool, String> {
  const RetryProfile(this._pending, this._onboarding, this._profiles);

  final PendingProfileRepository _pending;
  final OnboardingRepository _onboarding;
  final ProfileRepository _profiles;

  @override
  Future<Result<bool>> call(String uid) async {
    final due = await _pending.get();
    if (due case Err(:final failure)) return Err(failure);
    if (due.valueOrNull == null) return const Ok(false);
    Profile? profile;
    if (due.valueOrNull == uid) {
      final read = await _onboarding.get();
      if (read case Err(:final failure)) return Err(failure);
      profile = read.valueOrNull!.answers.profile;
      if (profile != null) {
        final saved = await _profiles.saveProfile(uid, profile);
        if (saved case Err(:final failure)) return Err(failure);
      }
    }
    final cleared = await _pending.clear();
    if (cleared case Err(:final failure)) return Err(failure);
    return Ok(profile != null);
  }
}

/// The plan as saved by the steps before it (Your sleep so far, Health,
/// Watch, the listening demo, Smart wake), read and never written.
/// Unreadable targets or settings are the defaults; notifications not
/// known to be allowed leave the reminder off; unreadable answers are no
/// watch, and a microphone not known to be refused counts as allowed. A
/// plan is always given.
class GetSleepPlan implements UseCase<SleepPlan, NoParams> {
  const GetSleepPlan(
    this._targets,
    this._alarm,
    this._reminder,
    this._access,
    this._onboarding,
    this._capture,
  );

  final SleepTargetsRepository _targets;
  final AlarmSettingsRepository _alarm;
  final ReminderSettingsRepository _reminder;
  final NotificationAccessRepository _access;
  final OnboardingRepository _onboarding;
  final NightCaptureRepository _capture;

  @override
  Future<Result<SleepPlan>> call([NoParams params = const NoParams()]) async {
    final targets = (await _targets.get()).valueOrNull ?? defaultTargets;
    final alarm = (await _alarm.get()).valueOrNull ?? const AlarmSettings();
    final reminder =
        (await _reminder.get()).valueOrNull ?? const ReminderSettings();
    final allowed = (await _access.allowed()).valueOrNull ?? false;
    final answers =
        (await _onboarding.get()).valueOrNull?.answers ??
        const OnboardingAnswers();
    return Ok(
      SleepPlan(
        targets: targets,
        window: alarm.window,
        lead: reminder.lead,
        reminderOn: allowed && reminder.onWhen(allowed: allowed),
        watch: planWatchOf(answers),
        microphoneRefused: await _microphoneRefused(_capture),
      ),
    );
  }
}

/// Building your plan's lines ([planLines]) from the plan as saved, the
/// answers, Health's averages and the sunrise of the next wake at the
/// place kept last when location found it. A part that cannot be read
/// leaves its line out.
class GetPlanLines implements UseCase<List<PlanLine>, NoParams> {
  const GetPlanLines(
    this._plan,
    this._onboarding,
    this._health,
    this._sun, {
    this._now = DateTime.now,
  });

  final GetSleepPlan _plan;
  final OnboardingRepository _onboarding;
  final GetHealthAverages _health;
  final SunRepository _sun;
  final DateTime Function() _now;

  @override
  Future<Result<List<PlanLine>>> call([
    NoParams params = const NoParams(),
  ]) async {
    final plan = await _plan();
    if (plan case Err(:final failure)) return Err(failure);
    final sleepPlan = plan.valueOrNull!;
    final answers =
        (await _onboarding.get()).valueOrNull?.answers ??
        const OnboardingAnswers();
    final place = switch ((await _sun.kept()).valueOrNull) {
      final place? when !place.estimated => place,
      _ => null,
    };
    final sunrise = place == null
        ? null
        : sunOfPlace(
            place,
            nextWakeDay(_now(), sleepPlan.targets.wakeTime),
          ).sunrise?.toLocal();
    return Ok(
      planLines(
        plan: sleepPlan,
        answers: answers,
        health: (await _health()).valueOrNull,
        sunriseMinute: sunrise == null
            ? null
            : sunrise.hour * 60 + sunrise.minute,
      ),
    );
  }
}

/// Asked for and not granted, as `MicrophoneRefused` reads it; unknown is
/// not refused.
Future<bool> _microphoneRefused(NightCaptureRepository capture) async {
  if ((await capture.microphoneAsked()).valueOrNull != true) return false;
  return (await capture.microphoneGranted()).valueOrNull == false;
}

/// What measures tonight, derived each time and never stored (D9 A): the
/// watch from onboarding's answers, the phone unless the microphone was
/// refused. Unreadable answers are no watch and an unknown microphone is
/// not refused, so the phone measures; one is always given.
class GetMeasurement implements UseCase<Measurement, NoParams> {
  const GetMeasurement(this._onboarding, this._capture);

  final OnboardingRepository _onboarding;
  final NightCaptureRepository _capture;

  @override
  Future<Result<Measurement>> call([NoParams params = const NoParams()]) async {
    final answers =
        (await _onboarding.get()).valueOrNull?.answers ??
        const OnboardingAnswers();
    final watch = planWatchOf(answers);
    return Ok((
      watch: watch,
      measured: measuredBy(
        watch,
        microphoneRefused: await _microphoneRefused(_capture),
      ),
    ));
  }
}
