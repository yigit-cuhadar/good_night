import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/onboarding.dart';
import '../domain/onboarding_usecases.dart';

/// Onboarding's stage, for the router; null until first read. A failed
/// read counts as its steps, so the flow shows rather than the splash
/// staying. [consentOnly] says whether an account owes the consent.
class OnboardingGate extends ValueNotifier<OnboardingStage?> {
  OnboardingGate(WatchOnboarding watch) : super(null) {
    _subscription = watch().listen(
      (o) {
        value = o.progress.stage;
        consentOnly.value = o.progress.consentOnly;
      },
      onError: (Object error, StackTrace stack) {
        Log.e('onboarding', 'stage not read', error, stack);
        value ??= OnboardingStage.steps;
      },
    );
  }

  late final StreamSubscription<void> _subscription;

  /// [OnboardingProgress.consentOnly]; false until read.
  final consentOnly = ValueNotifier(false);

  @override
  void dispose() {
    _subscription.cancel();
    consentOnly.dispose();
    super.dispose();
  }
}
