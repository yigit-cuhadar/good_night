import Foundation

/// The sounds playing as their Live Activity shows them: the content of
/// forge_live_activity's `sounds` activity, as JSON from
/// lib/features/sounds_activity/data/ios_sounds_lock_screen.dart (dates in
/// milliseconds since the epoch; a key renamed there is renamed here).
/// Compiled into both the Runner, which shows Pause at once
/// (AppDelegate.swift), and the NightActivity extension, which draws it.
/// Every text comes from the app, in its language.
struct SoundsActivityContent: Codable, Hashable {
  enum Phase: String, Codable {
    case playing, paused
  }

  var phase: Phase
  /// The mix's name, as the Sounds page titles it.
  var title: String
  /// Playing with a timer: the system counts down to it.
  var endsAt: Date?
  /// Paused with a timer: the time it had left, shown still.
  var leftSeconds: Int?
  /// The buttons' labels.
  var pause: String
  var play: String
  var stop: String
  /// The texts' language is written right to left.
  var rtl: Bool

  static let empty = SoundsActivityContent(
    phase: .paused, title: "", endsAt: nil, leftSeconds: nil, pause: "", play: "", stop: "", rtl: false)
}

extension SoundsActivityContent {
  init?(json: String) {
    let decoder = JSONDecoder()
    decoder.dateDecodingStrategy = .millisecondsSince1970
    guard let content = try? decoder.decode(Self.self, from: Data(json.utf8)) else { return nil }
    self = content
  }

  var json: String {
    let encoder = JSONEncoder()
    encoder.dateEncodingStrategy = .millisecondsSince1970
    return (try? encoder.encode(self)).flatMap { String(data: $0, encoding: .utf8) } ?? "{}"
  }

  /// The sounds after Pause, as the app will show them, so the activity
  /// shows the press before the app has handled it: paused, with the time
  /// left at [now] held. Nil for the other buttons: Play waits for the
  /// sounds to start, and Stop ends the activity.
  func pressed(_ action: SoundsAction, now: Date = Date()) -> Self? {
    guard action == .pause, phase == .playing else { return nil }
    var content = self
    content.phase = .paused
    content.leftSeconds = endsAt.map { max(0, Int($0.timeIntervalSince(now).rounded())) }
    content.endsAt = nil
    return content
  }
}

/// Opens the app on the Sounds tab (on Sleep mode during a night): the
/// sounds' widgetURL, taken by forge_live_activity
/// (ForgeLiveActivityPlugin.tapURLs, set in AppDelegate.swift).
enum SoundsActivityLink {
  static let url = URL(string: "goodnight://sounds")!
}
