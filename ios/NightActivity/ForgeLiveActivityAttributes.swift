import ActivityKit
import Foundation

/// forge_live_activity's attributes, declared exactly as the plugin does
/// (ActivityKit matches the two by name; the extension cannot link the
/// plugin). `id` names the activity, one of [LiveActivityID]; `json` is
/// the content Dart shows for it. Compiled into both targets: the Runner
/// ends the sounds' activity at once on Stop (SoundsActivityIntents.swift).
struct ForgeLiveActivityAttributes: ActivityAttributes {
  struct ContentState: Codable, Hashable {
    var json: String
  }

  /// Nil in one started before ids, which is drawn as the night.
  var id: String?
}

/// The activities' ids, Dart's (`IosNightLockScreen.id`,
/// `IosSoundsLockScreen.id`).
enum LiveActivityID {
  static let night = "night"
  static let sounds = "sounds"
}

extension ForgeLiveActivityAttributes.ContentState {
  /// The night to draw; one that cannot be read shows as an empty night.
  var night: NightActivityContent {
    NightActivityContent(json: json) ?? .empty
  }

  /// The sounds to draw; ones that cannot be read show as nothing named.
  var sounds: SoundsActivityContent {
    SoundsActivityContent(json: json) ?? .empty
  }
}
