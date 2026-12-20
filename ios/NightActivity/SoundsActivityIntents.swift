import ActivityKit
import AppIntents
import Foundation

/// A button of the sounds' Live Activity; the names are Dart's
/// (SoundsActivityAction).
enum SoundsAction: String {
  case pause, play, stop
}

/// Where the buttons' intents go. Compiled into both targets: the
/// extension draws the buttons, and as Live Activity and audio playback
/// intents they run in the app's process, where the Runner sets [handler]
/// at launch to hand them to forge_live_activity (AppDelegate.swift); the
/// extension, which cannot link the plugin, never sets it.
enum SoundsActions {
  @MainActor static var handler: ((SoundsAction) async -> Void)?

  @MainActor static func perform(_ action: SoundsAction) async {
    await handler?(action)
  }
}

/// Pauses the sounds without opening the app; the activity stays and
/// offers Play.
struct PauseSoundsIntent: LiveActivityIntent, AudioPlaybackIntent {
  static let title: LocalizedStringResource = "Pause sounds"
  static let isDiscoverable = false

  func perform() async throws -> some IntentResult {
    await SoundsActions.perform(.pause)
    return .result()
  }
}

/// Plays the paused sounds again without opening the app: as an audio
/// playback intent, iOS lets the app start audio from the background.
struct PlaySoundsIntent: LiveActivityIntent, AudioPlaybackIntent {
  static let title: LocalizedStringResource = "Play sounds"
  static let isDiscoverable = false

  func perform() async throws -> some IntentResult {
    await SoundsActions.perform(.play)
    return .result()
  }
}

/// Stops the sounds without opening the app and ends their activity at
/// once, also when the app cannot apply the press now.
struct StopSoundsIntent: LiveActivityIntent, AudioPlaybackIntent {
  static let title: LocalizedStringResource = "Stop sounds"
  static let isDiscoverable = false

  func perform() async throws -> some IntentResult {
    await SoundsActions.end()
    await SoundsActions.perform(.stop)
    return .result()
  }
}

extension SoundsActions {
  /// Ends the sounds' activity, here in the app's process.
  @MainActor static func end() async {
    for activity in Activity<ForgeLiveActivityAttributes>.activities
    where activity.attributes.id == LiveActivityID.sounds {
      await activity.end(nil, dismissalPolicy: .immediate)
    }
  }
}
