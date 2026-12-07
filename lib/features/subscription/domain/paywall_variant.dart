/// The two paywalls of the A/B test (SPEC › Feature notes › Paywall): each
/// RevenueCat Experiment variant is an Offering whose metadata names its
/// paywall under [paywallVariantKey].
enum PaywallVariant {
  /// A: the trial as a timeline, from today to the day it is charged.
  timeline,

  /// C: a shield over the payment card.
  shield,
}

/// The Offering metadata key naming its paywall: `timeline` or `shield`.
const paywallVariantKey = 'paywall';

/// The paywall [metadata] names; the timeline when it names none or one
/// this build does not know.
PaywallVariant paywallVariantOf(Map<String, Object?> metadata) =>
    PaywallVariant.values.asNameMap()[metadata[paywallVariantKey]] ??
    PaywallVariant.timeline;
