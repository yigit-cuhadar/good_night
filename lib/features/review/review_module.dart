import 'dart:async';

import 'package:forge_core/forge_core.dart';
import 'package:forge_review/forge_review.dart';
import 'package:get_it/get_it.dart';

import 'domain/review_usecases.dart';

/// Registers forge_review's prompt with the owner's [rules] and the night
/// report's moment, over the night store (`NightModule`) and the
/// [Telemetry] `bootstrap` registers.
class AppReviewModule implements FeatureModule {
  const AppReviewModule();

  /// First at a moment once 3 tracked nights were kept or the app was
  /// opened on 3 days; later only at a night that is the best of the last
  /// 30, 30 days or more after the last ask; never twice in one version.
  static const rules = ReviewRules(
    firstAfterEvents: 3,
    firstAfterDays: 3,
    cooldown: Duration(days: 30),
  );

  /// The prompt was shown.
  static void shown() => unawaited(sl<Telemetry>().logEvent('review_prompt'));

  @override
  void register(GetIt sl) {
    const ReviewModule(rules: rules).register(sl);
    sl.registerFactory(() => GetNightReviewMoment(sl()));
  }
}
