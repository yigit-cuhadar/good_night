/// Why the paywall shows: as onboarding's last stage, or because the
/// subscription ended.
enum PaywallContext { onboarding, ended }

/// The paywall's analytics event, which the admin panel's Dashboard counts
/// (SPEC › Feature notes › Admin panel).
abstract interface class SubscriptionEvents {
  /// `paywall_view`, with its [context].
  Future<void> paywallView(PaywallContext context);
}
