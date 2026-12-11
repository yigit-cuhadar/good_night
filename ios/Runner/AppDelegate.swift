import Flutter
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
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
  }
}
