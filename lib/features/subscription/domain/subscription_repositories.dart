import 'package:forge_core/forge_core.dart';

/// The trial reminder (P1 A): one local notification
/// two days before a free trial ends (`trialReminderLead`).
abstract interface class TrialReminderRepository {
  /// Sets the reminder for [at], replacing one already set.
  Future<Result<void>> schedule(DateTime at);

  /// Takes the reminder away, pending or shown.
  Future<Result<void>> cancel();
}

/// The store's subscription management.
abstract interface class SubscriptionManagementRepository {
  /// Opens the store setup's own management where there is one, else the
  /// platform's subscriptions page.
  Future<Result<void>> open();
}
