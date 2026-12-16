import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/onboarding/presentation/onboarding_gate.dart';
import 'package:mocktail/mocktail.dart';

class _MockWatch extends Mock implements WatchOnboarding {}

void main() {
  late _MockWatch watch;
  late StreamController<Onboarding> kept;

  setUp(() {
    watch = _MockWatch();
    kept = StreamController<Onboarding>();
    when(() => watch()).thenAnswer((_) => kept.stream);
  });

  tearDown(() => kept.close());

  test('unknown until read, then follows the stage', () async {
    final gate = OnboardingGate(watch);
    expect(gate.value, isNull);
    kept.add(const Onboarding());
    await pumpEventQueue();
    expect(gate.value, OnboardingStage.steps);
    kept.add(
      const Onboarding(
        progress: OnboardingProgress(stage: OnboardingStage.done),
      ),
    );
    await pumpEventQueue();
    expect(gate.value, OnboardingStage.done);
    gate.dispose();
  });

  test('follows the consent owed', () async {
    final gate = OnboardingGate(watch);
    expect(gate.consentOnly.value, isFalse);
    kept.add(
      const Onboarding(
        progress: OnboardingProgress(
          stage: OnboardingStage.done,
          consentOnly: true,
        ),
      ),
    );
    await pumpEventQueue();
    expect(gate.consentOnly.value, isTrue);
    kept.add(
      const Onboarding(
        progress: OnboardingProgress(stage: OnboardingStage.done),
      ),
    );
    await pumpEventQueue();
    expect(gate.consentOnly.value, isFalse);
    gate.dispose();
  });

  test('an error before any value shows onboarding, not the splash', () async {
    final gate = OnboardingGate(watch);
    var notified = 0;
    gate.addListener(() => notified++);
    kept.addError(StateError('disk'));
    await pumpEventQueue();
    expect(gate.value, OnboardingStage.steps);
    expect(notified, 1);
    gate.dispose();
  });

  test('a later error keeps the stage known', () async {
    final gate = OnboardingGate(watch);
    kept.add(
      const Onboarding(
        progress: OnboardingProgress(stage: OnboardingStage.done),
      ),
    );
    await pumpEventQueue();
    kept.addError(StateError('disk'));
    await pumpEventQueue();
    expect(gate.value, OnboardingStage.done);
    gate.dispose();
  });
}
