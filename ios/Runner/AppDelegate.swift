import AppIntents
import Flutter
import UIKit
import forge_alarm

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
  }
}

/// The App Intents of the plugins: forge_alarm's Stop, which brings the app
/// to the front when the alarm is stopped on the lock screen.
struct RunnerIntents: AppIntentsPackage {
  static var includedPackages: [any AppIntentsPackage.Type] { [ForgeAlarmIntents.self] }
}
