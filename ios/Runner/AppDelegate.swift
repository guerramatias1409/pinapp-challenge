import UIKit
import Flutter

@main
@objc class AppDelegate: FlutterAppDelegate {
  private let channelName = "comments_channel"

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
    let commentsChannel = FlutterMethodChannel(
      name: channelName,
      binaryMessenger: controller.binaryMessenger
    )

    commentsChannel.setMethodCallHandler { [weak self] (call: FlutterMethodCall, result: @escaping FlutterResult) in
      guard call.method == "getComments" else {
        result(FlutterMethodNotImplemented)
        return
      }

      guard let args = call.arguments as? [String: Any],
            let postId = args["postId"] as? Int else {
        result(FlutterError(code: "INVALID_ARGS", message: "postId is required", details: nil))
        return
      }

      self?.fetchComments(postId: postId, result: result)
    }

    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  private func fetchComments(postId: Int, result: @escaping FlutterResult) {
    guard let url = URL(string: "https://jsonplaceholder.typicode.com/comments?postId=\(postId)") else {
      result(FlutterError(code: "INVALID_URL", message: "Invalid URL", details: nil))
      return
    }

    let task = URLSession.shared.dataTask(with: url) { data, response, error in
      if let error = error {
        result(FlutterError(code: "NETWORK_ERROR", message: error.localizedDescription, details: nil))
        return
      }

      guard let data = data else {
        result(FlutterError(code: "NO_DATA", message: "No data received", details: nil))
        return
      }

      do {
        if let jsonArray = try JSONSerialization.jsonObject(with: data, options: []) as? [[String: Any]] {
          result(jsonArray)
        } else {
          result(FlutterError(code: "PARSE_ERROR", message: "Invalid JSON format", details: nil))
        }
      } catch {
        result(FlutterError(code: "PARSE_EXCEPTION", message: error.localizedDescription, details: nil))
      }
    }

    task.resume()
  }
}
