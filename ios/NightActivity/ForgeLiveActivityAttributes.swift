import ActivityKit
import Foundation

/// forge_live_activity's attributes, declared exactly as the plugin does
/// (ActivityKit matches the two by name; the extension cannot link the
/// plugin). `json` is the content Dart shows: NightActivityContent.
struct ForgeLiveActivityAttributes: ActivityAttributes {
  struct ContentState: Codable, Hashable {
    var json: String
  }
}

extension ForgeLiveActivityAttributes.ContentState {
  /// The night to draw; one that cannot be read shows as an empty night.
  var night: NightActivityContent {
    NightActivityContent(json: json) ?? .empty
  }
}
