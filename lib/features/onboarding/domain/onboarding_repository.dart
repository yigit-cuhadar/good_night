import 'package:forge_core/forge_core.dart';

import 'onboarding.dart';

/// Onboarding's progress and answers, kept on the device.
abstract interface class OnboardingRepository {
  /// What was kept, or a fresh [Onboarding] when nothing was.
  Future<Result<Onboarding>> get();

  /// Replaces what is kept.
  Future<Result<void>> save(Onboarding onboarding);

  /// What is kept now, then on every change; unreadable is a fresh one.
  Stream<Onboarding> watch();
}
