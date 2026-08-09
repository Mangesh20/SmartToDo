import Flutter
import UIKit
import CoreML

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
    
    let aiChannel = FlutterMethodChannel(name: "com.smart_todo.ai", binaryMessenger: engineBridge.binaryMessenger)
    
    aiChannel.setMethodCallHandler({
      (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
      
      guard let args = call.arguments as? [String: String],
            let title = args["title"],
            let notes = args["notes"] else {
          result(FlutterError(code: "INVALID_ARGUMENTS", message: "Missing title or notes", details: nil))
          return
      }
      
      let textToAnalyze = title + " " + notes
      
      if call.method == "suggestCategory" {
          do {
              let model = try CategoryClassifier(configuration: MLModelConfiguration())
              let prediction = try model.prediction(text: textToAnalyze)
              result(prediction.label)
          } catch {
              result(FlutterError(code: "COREML_ERROR", message: "Failed to predict category", details: error.localizedDescription))
          }
      } else if call.method == "suggestPriority" {
          do {
              let model = try PriorityClassifier(configuration: MLModelConfiguration())
              let prediction = try model.prediction(text: textToAnalyze)
              result(prediction.label)
          } catch {
              result(FlutterError(code: "COREML_ERROR", message: "Failed to predict priority", details: error.localizedDescription))
          }
      } else {
          result(FlutterMethodNotImplemented)
      }
    })
  }
}
