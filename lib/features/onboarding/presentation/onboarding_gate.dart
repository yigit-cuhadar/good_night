import 'dart:async';

import 'package:flutter/foundation.dart';

import '../domain/onboarding_usecases.dart';

/// Whether onboarding is done, for the router; null until read.
class OnboardingGate extends ValueNotifier<bool?> {
  OnboardingGate(WatchOnboarding watch) : super(null) {
    _subscription = watch().listen((o) => value = o.progress.done);
  }

  late final StreamSubscription<void> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
