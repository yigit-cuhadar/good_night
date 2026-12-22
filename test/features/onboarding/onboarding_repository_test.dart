import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/onboarding/data/drift_onboarding_repository.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/profile/domain/profile.dart';

void main() {
  late AppDatabase db;
  late DriftOnboardingRepository repository;

  const answers = OnboardingAnswers(
    reasons: {SleepReason.fallingAsleep, SleepReason.snoring},
    factors: {SleepFactor.stress, SleepFactor.pet},
    sex: SexAnswer.notSaid,
    birthYear: 1990,
    bedMinute: 23 * 60,
    wakeMinute: 7 * 60,
    watch: WatchAnswer.other,
    watchFound: true,
    roomRestDb: 31,
  );

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repository = DriftOnboardingRepository(db);
  });

  tearDown(() => db.close());

  Future<void> write(String value) => db
      .into(db.settings)
      .insertOnConflictUpdate(
        SettingsCompanion.insert(
          key: DriftOnboardingRepository.key,
          value: value,
        ),
      );

  test('nothing kept, as on an install from before onboarding: Welcome, '
      'in its steps', () async {
    expect((await repository.get()).valueOrNull, const Onboarding());
  });

  test('keeps the step, the stage and every answer', () async {
    const at = Onboarding(
      progress: OnboardingProgress(step: OnboardingStep.tourNight),
      answers: answers,
    );
    expect((await repository.save(at)).isOk, isTrue);
    expect((await repository.get()).valueOrNull, at);

    const paywall = Onboarding(
      progress: OnboardingProgress(
        step: OnboardingStep.signIn,
        stage: OnboardingStage.paywall,
      ),
    );
    await repository.save(paywall);
    expect((await repository.get()).valueOrNull, paywall);

    const trialPassed = Onboarding(
      progress: OnboardingProgress(
        step: OnboardingStep.signIn,
        stage: OnboardingStage.paywall,
        trialStepSeen: true,
      ),
    );
    await repository.save(trialPassed);
    expect((await repository.get()).valueOrNull, trialPassed);
  });

  test('keeps the consent alone; a row from before it reads as the full '
      'steps', () async {
    const consentOnly = Onboarding(
      progress: OnboardingProgress(
        step: OnboardingStep.consent,
        consentOwedBy: 'account',
      ),
    );
    await repository.save(consentOnly);
    expect((await repository.get()).valueOrNull, consentOnly);

    await write(
      '{"step":"consent","stage":"steps","answers":{"reasons":[],'
      '"factors":[],"watchFound":false}}',
    );
    expect(
      (await repository.get()).valueOrNull,
      const Onboarding(
        progress: OnboardingProgress(step: OnboardingStep.consent),
      ),
    );
  });

  test('answers not given stay unanswered', () async {
    const at = Onboarding(
      progress: OnboardingProgress(step: OnboardingStep.sex),
      answers: OnboardingAnswers(reasons: {SleepReason.wakingRested}),
    );
    await repository.save(at);
    expect((await repository.get()).valueOrNull, at);
  });

  test('names no longer known read as not there', () async {
    await write(
      '{"step":"gone","stage":"gone","answers":{"reasons":["gone",'
      '"snoring"],"factors":[],"sex":"gone","birthYear":null,'
      '"bedMinute":null,"wakeMinute":null,"watch":"gone",'
      '"watchFound":false}}',
    );
    expect(
      (await repository.get()).valueOrNull,
      const Onboarding(
        answers: OnboardingAnswers(reasons: {SleepReason.snoring}),
      ),
    );
  });

  test('unreadable fails to read and to update', () async {
    await write('{');
    expect((await repository.get()).isOk, isFalse);
    expect((await repository.update((kept) => kept)).isOk, isFalse);
  });

  test("a backup restoring the account's answers as the flow ends undoes "
      'nothing of it, nor is undone', () async {
    const profile = Profile(
      sleepGoalMinutes: 480,
      bedMinute: 23 * 60,
      wakeMinute: 7 * 60,
      reasons: {SleepReason.snoring},
      factors: {},
      wearable: false,
    );
    for (final (stage, restoreFirst) in [
      for (final stage in [OnboardingStage.paywall, OnboardingStage.done])
        for (final restoreFirst in [true, false]) (stage, restoreFirst),
    ]) {
      await repository.save(
        Onboarding(
          progress: OnboardingProgress(
            step: OnboardingStep.signIn,
            // Ending the steps reaches the paywall; done stays done.
            stage: stage == OnboardingStage.done
                ? stage
                : OnboardingStage.steps,
            consentOwedBy: 'account',
          ),
        ),
      );
      final ended = OnboardingProgress(
        step: OnboardingStep.signIn,
        stage: stage,
      );
      Future<void> restore() => RestoreOnboardingAnswers(repository)(profile);
      Future<void> end() => stage == OnboardingStage.done
          ? KeepOnboarding(repository)(ended)
          : ReachOnboardingPaywall(repository)((
              step: OnboardingStep.signIn,
              answers: const OnboardingAnswers(),
            ));
      await Future.wait(restoreFirst ? [restore(), end()] : [end(), restore()]);
      final kept = (await repository.get()).valueOrNull!;
      expect(kept.progress, ended);
      expect(kept.answers.reasons, {SleepReason.snoring});
    }
  });

  test(
    'watch gives what is kept, each change, and unreadable as fresh',
    () async {
      const done = Onboarding(
        progress: OnboardingProgress(stage: OnboardingStage.done),
      );
      final seen = <Onboarding>[];
      final subscription = repository.watch().listen(seen.add);
      await pumpEventQueue();
      await repository.save(done);
      await pumpEventQueue();
      await write('{');
      await pumpEventQueue();
      await subscription.cancel();
      expect(seen, [const Onboarding(), done, const Onboarding()]);
    },
  );

  test('leaves the other settings alone', () async {
    await db
        .into(db.settings)
        .insert(SettingsCompanion.insert(key: 'reminder', value: '{}'));
    await repository.save(const Onboarding());
    final rows = await db.select(db.settings).get();
    expect(rows.map((r) => r.key), unorderedEquals(['reminder', 'onboarding']));
    expect(rows.firstWhere((r) => r.key == 'reminder').value, '{}');
  });
}
