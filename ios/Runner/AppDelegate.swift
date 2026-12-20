import Flutter
import forge_live_activity
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Flutter forwards notification events to every plugin, and each acts
    // only on its own: forge_alarm's Snooze and Stop, the reminders and
    // announcements shown in front (flutter_local_notifications), and
    // pushed announcements (firebase_messaging). Neither plugin takes the
    // delegate itself: firebase_messaging keeps a FlutterAppDelegate,
    // which forwards to it.
    UNUserNotificationCenter.current().delegate = self
    // The night and the sounds on the lock screen (forge_live_activity),
    // set at launch: a button may launch the app in the background, where
    // Flutter does not start. A press shows its outcome at once where it
    // can; Dart applies it.
    ForgeLiveActivityPlugin.tapURLs = [NightActivityLink.url, SoundsActivityLink.url]
    ForgeLiveActivityPlugin.contentAfterPress = { id, action, json in
      switch id {
      case LiveActivityID.night:
        guard let action = NightAction(rawValue: action),
          let pressed = NightActivityContent(json: json)?.pressed(action)
        else { return nil }
        return (pressed.json, pressed.staleDate)
      case LiveActivityID.sounds:
        guard let action = SoundsAction(rawValue: action),
          let pressed = SoundsActivityContent(json: json)?.pressed(action)
        else { return nil }
        return (json: pressed.json, staleDate: nil)
      default:
        return nil
      }
    }
    NightActions.handler = { action in
      await ForgeLiveActivityPlugin.press(action.rawValue, activity: LiveActivityID.night)
    }
    SoundsActions.handler = { action in
      await ForgeLiveActivityPlugin.press(action.rawValue, activity: LiveActivityID.sounds)
    }
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
  }
}
