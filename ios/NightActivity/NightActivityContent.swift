import Foundation

/// The running night as the Live Activity shows it: the content of
/// forge_live_activity's activity, as JSON from
/// lib/features/night_activity/data/ios_night_lock_screen.dart (dates in
/// milliseconds since the epoch; a key renamed there is renamed here).
/// Compiled into both the Runner, which shows a press at once
/// (AppDelegate.swift), and the NightActivity extension, which draws it.
/// Every text comes from the app, in its language; times are written there.
struct NightActivityContent: Codable, Hashable {
  /// `morning` is never sent: the Runner shows it after Stop, and the
  /// extension draws it from the stale date on.
  enum Phase: String, Codable {
    case night, snoozed, ringing, morning
  }

  struct Morning: Codable, Hashable {
    /// "Good morning".
    var title: String
    /// "Tap to end your night".
    var line: String
  }

  var phase: Phase
  /// "Wake up by 07:00", "Snoozed", "Good morning".
  var title: String
  /// "Smart from 06:30", "Rings again at 06:48", "Wake up by 07:00 · rang
  /// at 06:38"; nil for none.
  var line: String?
  /// The alarm's set time, "07:00", beside the camera.
  var time: String
  /// Snoozed: the system counts down to it.
  var ringsAgainAt: Date?
  /// Ringing: Snooze's label, nil at the snooze limit.
  var snooze: String?
  /// Ringing: Stop's label.
  var stop: String?
  var morning: Morning
  /// The title shown at once after Snooze.
  var snoozed: String
  /// Ringing: the snooze Snooze gives.
  var snoozeSeconds: Int?
  /// The texts' language is written right to left.
  var rtl: Bool

  static let empty = NightActivityContent(
    phase: .night, title: "", line: nil, time: "", ringsAgainAt: nil, snooze: nil, stop: nil,
    morning: Morning(title: "", line: ""), snoozed: "", snoozeSeconds: nil, rtl: false)
}

extension NightActivityContent {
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

  /// What to draw: past its stale date (the alarm time, a snooze's end) a
  /// night or a snooze reads Good morning, as the app could not update it.
  func shown(isStale: Bool) -> Phase {
    isStale && phase != .ringing ? .morning : phase
  }

  /// The ringing alarm after [action], as the app will show it, so the
  /// activity shows the press before the app has handled it: snoozed and
  /// counting down from [now], or, after Stop, Good morning without
  /// buttons until the app ends the night. Nil when nothing rings (or
  /// Snooze is not offered).
  func pressed(_ action: NightAction, now: Date = Date()) -> Self? {
    guard phase == .ringing else { return nil }
    var content = self
    switch action {
    case .snooze:
      guard snooze != nil, let seconds = snoozeSeconds else { return nil }
      content.phase = .snoozed
      content.title = snoozed
      content.line = nil
      content.ringsAgainAt = now.addingTimeInterval(TimeInterval(seconds))
    case .stop:
      content.phase = .morning
    }
    content.snooze = nil
    content.stop = nil
    return content
  }

  /// A snooze's end, from which it reads Good morning unless the app,
  /// ringing again, updates it.
  var staleDate: Date? {
    phase == .snoozed ? ringsAgainAt : nil
  }
}

/// Opens the app, on Sleep mode during a night: the activity's widgetURL,
/// taken by forge_live_activity (ForgeLiveActivityPlugin.tapURLs, set in
/// AppDelegate.swift); its scheme is in the Runner's CFBundleURLTypes.
enum NightActivityLink {
  static let url = URL(string: "goodnight://night")!
}
