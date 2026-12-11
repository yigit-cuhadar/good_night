import AppIntents
import Foundation

/// A button of the ringing alarm on the Live Activity; the names are
/// Dart's (NightActivityAction).
enum NightAction: String {
  case snooze, stop
}

/// Where the buttons' intents go. Compiled into both targets: the
/// extension draws the buttons, and as Live Activity intents they run in
/// the app's process, where the Runner sets [handler] at launch to hand
/// them to forge_live_activity (AppDelegate.swift); the extension, which
/// cannot link the plugin, never sets it.
enum NightActions {
  @MainActor static var handler: ((NightAction) async -> Void)?

  @MainActor static func perform(_ action: NightAction) async {
    await handler?(action)
  }
}

/// Snoozes the ringing alarm without opening the app, as the alarm
/// notification's Snooze does.
struct SnoozeAlarmIntent: LiveActivityIntent {
  static let title: LocalizedStringResource = "Snooze alarm"
  static let isDiscoverable = false

  func perform() async throws -> some IntentResult {
    await NightActions.perform(.snooze)
    return .result()
  }
}

/// Stops the ringing alarm and opens the app, where the night ends on
/// Morning check-in, as the alarm notification's Stop does (it unlocks).
struct StopAlarmIntent: LiveActivityIntent {
  static let title: LocalizedStringResource = "Stop alarm"
  static let isDiscoverable = false
  static let openAppWhenRun = true

  func perform() async throws -> some IntentResult {
    await NightActions.perform(.stop)
    return .result()
  }
}
