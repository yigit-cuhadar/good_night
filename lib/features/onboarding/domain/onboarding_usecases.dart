import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';

import '../../alarm/domain/alarm_settings.dart';
import '../../alarm/domain/alarm_settings_repository.dart';
import '../../night/domain/sleep_targets.dart';
import '../../night/domain/sleep_targets_repository.dart';
import '../../reminder/domain/reminder_repositories.dart';
import '../../reminder/domain/reminder_settings.dart';
import 'onboarding.dart';
import 'onboarding_repository.dart';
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

/// Keeps the step reached and the answers so far, to resume there.
class SaveOnboardingStep implements UseCase<void, OnboardingAt> {
  const SaveOnboardingStep(this._repository);
  final OnboardingRepository _repository;

  @override
  Future<Result<void>> call(OnboardingAt params) => _repository.save(
    Onboarding(
      progress: OnboardingProgress(step: params.step),
      answers: params.answers,
    ),
  );
}

/// Ends the steps after sign-in: the paywall comes next, also after a
/// relaunch.
class ReachOnboardingPaywall implements UseCase<void, OnboardingAt> {
  const ReachOnboardingPaywall(this._repository);
  final OnboardingRepository _repository;

  @override
  Future<Result<void>> call(OnboardingAt params) => _repository.save(
    Onboarding(
      progress: OnboardingProgress(
        step: params.step,
        stage: OnboardingStage.paywall,
      ),
      answers: params.answers,
    ),
  );
}

/// Marks onboarding done once the paywall is passed, keeping its step and
/// answers.
class CompleteOnboarding implements UseCase<void, NoParams> {
  const CompleteOnboarding(this._repository);
  final OnboardingRepository _repository;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    final read = await _repository.get();
    if (read case Err(:final failure)) return Err(failure);
    final kept = read.valueOrNull!;
    return _repository.save(
      Onboarding(
        progress: OnboardingProgress(
          step: kept.progress.step,
          stage: OnboardingStage.done,
        ),
        answers: kept.answers,
      ),
    );
  }
}

/// The plan as saved by the steps before it (Your sleep so far, Health,
/// Smart wake), read and never written. Unreadable targets or settings
/// are the defaults, and notifications not known to be allowed leave the
/// reminder off, so a plan is always given.
class GetSleepPlan implements UseCase<SleepPlan, NoParams> {
  const GetSleepPlan(this._targets, this._alarm, this._reminder, this._access);

  final SleepTargetsRepository _targets;
  final AlarmSettingsRepository _alarm;
  final ReminderSettingsRepository _reminder;
  final NotificationAccessRepository _access;

  @override
  Future<Result<SleepPlan>> call([NoParams params = const NoParams()]) async {
    final targets = (await _targets.get()).valueOrNull ?? defaultTargets;
    final alarm = (await _alarm.get()).valueOrNull ?? const AlarmSettings();
    final reminder =
        (await _reminder.get()).valueOrNull ?? const ReminderSettings();
    final allowed = (await _access.allowed()).valueOrNull ?? false;
    return Ok(
      SleepPlan(
        targets: targets,
        window: alarm.window,
        lead: reminder.lead,
        reminderOn: allowed && reminder.onWhen(allowed: allowed),
      ),
    );
  }
}
