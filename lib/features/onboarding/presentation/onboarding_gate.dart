import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/onboarding.dart';
import '../domain/onboarding_usecases.dart';

/// Onboarding's stage, for the router; null until first read. A failed
/// read counts as its steps, so the flow shows rather than the splash
/// staying. [consentOwedBy] names the account that owes the consent, and
/// [consentUnread] holds one whose consent the flow has not read yet.
class OnboardingGate extends ValueNotifier<OnboardingStage?> {
  OnboardingGate(WatchOnboarding watch) : super(null) {
    _subscription = watch().listen(
      (o) {
        value = o.progress.stage;
        consentOwedBy.value = o.progress.consentOwedBy;
      },
      onError: (Object error, StackTrace stack) {
        Log.e('onboarding', 'stage not read', error, stack);
        value ??= OnboardingStage.steps;
      },
    );
  }

  late final StreamSubscription<void> _subscription;

  /// [OnboardingProgress.consentOwedBy]; null until read.
  final consentOwedBy = ValueNotifier<String?>(null);

  /// Whether the flow waits at sign-in, past the steps, for an account and
  /// then for its consent (`OnboardingCubit`): set before the sign-in, as
  /// nothing kept after it could reach the router in time.
  final consentUnread = ValueNotifier(false);

  @override
  void dispose() {
    _subscription.cancel();
    consentOwedBy.dispose();
    consentUnread.dispose();
    super.dispose();
  }
}
