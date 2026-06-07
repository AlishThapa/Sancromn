import Flutter
import UIKit
import AVFoundation
import CoreVideo

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var players: [Int64: CustomVideoPlayer] = [:]
  private var methodChannel: FlutterMethodChannel?
  private var integrityChannel: FlutterMethodChannel?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    print("🚀 Initializing Implicit Engine Bridge...")

    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "NativeVideoBridge") {
        setupMethodChannel(messenger: registrar.messenger(), registry: registrar.textures())
        setupIntegrityChannel(messenger: registrar.messenger())
        print("✅ Native Bridges registered successfully")
    }
  }

  private func setupIntegrityChannel(messenger: FlutterBinaryMessenger) {
    integrityChannel = FlutterMethodChannel(name: "com.example.sancromn_task/integrity", binaryMessenger: messenger)
    integrityChannel?.setMethodCallHandler({ (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
      if (call.method == "checkPlatformIntegrity") {
        #if targetEnvironment(simulator)
          // For Task 4, emulators should be flagged as compromised.
          // Returning true indicates a security violation.
          print("🚨 Running on Simulator: Flagging as compromised environment.")
          result(true)
        #else
          let isJailbroken = self.isJailbroken()
          result(isJailbroken)
        #endif
      } else if (call.method == "getAttestationToken") {
        result("ios_mock_attestation_token_for_nonce")
      } else {
        result(FlutterMethodNotImplemented)
      }
    })
  }

  private func isJailbroken() -> Bool {
    #if targetEnvironment(simulator)
      return false
    #else
      let fileManager = FileManager.default
      if fileManager.fileExists(atPath: "/Applications/Cydia.app") ||
         fileManager.fileExists(atPath: "/Library/MobileSubstrate/MobileSubstrate.dylib") ||
         fileManager.fileExists(atPath: "/bin/bash") ||
         fileManager.fileExists(atPath: "/usr/sbin/sshd") ||
         fileManager.fileExists(atPath: "/etc/apt") ||
         fileManager.fileExists(atPath: "/private/var/lib/apt/") {
          return true
      }
      return false
    #endif
  }

  private func setupMethodChannel(messenger: FlutterBinaryMessenger, registry: FlutterTextureRegistry) {
    methodChannel = FlutterMethodChannel(name: "custom_video_player/methods",
                                         binaryMessenger: messenger)

    methodChannel?.setMethodCallHandler({
      [weak self] (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
      guard let self = self else { return }

      switch call.method {
      case "createTexture":
        let player = CustomVideoPlayer(registry: registry, messenger: messenger)
        let textureId = player.getTextureId()
        self.players[textureId] = player
        result(textureId)

      case "setSource":
        guard let args = call.arguments as? [String: Any],
              let textureIdNum = args["textureId"] as? NSNumber,
              let urlString = args["url"] as? String,
              let url = URL(string: urlString) else {
          result(FlutterError(code: "INVALID_ARGS", message: "Invalid arguments", details: nil))
          return
        }
        let textureId = textureIdNum.int64Value
        self.players[textureId]?.setSource(url: url)
        result(nil)

      case "play":
        guard let args = call.arguments as? [String: Any],
              let textureIdNum = args["textureId"] as? NSNumber else {
          result(FlutterError(code: "INVALID_ARGS", message: "Invalid arguments", details: nil))
          return
        }
        self.players[textureIdNum.int64Value]?.play()
        result(nil)

      case "pause":
        guard let args = call.arguments as? [String: Any],
              let textureIdNum = args["textureId"] as? NSNumber else {
          result(FlutterError(code: "INVALID_ARGS", message: "Invalid arguments", details: nil))
          return
        }
        self.players[textureIdNum.int64Value]?.pause()
        result(nil)

      case "seek":
        guard let args = call.arguments as? [String: Any],
              let textureIdNum = args["textureId"] as? NSNumber,
              let positionMs = args["positionMs"] as? NSNumber else {
          result(FlutterError(code: "INVALID_ARGS", message: "Invalid arguments", details: nil))
          return
        }
        self.players[textureIdNum.int64Value]?.seek(to: positionMs.doubleValue / 1000.0)
        result(nil)

      case "setResolution":
        guard let args = call.arguments as? [String: Any],
              let textureIdNum = args["textureId"] as? NSNumber,
              let width = args["width"] as? Int,
              let height = args["height"] as? Int else {
          result(FlutterError(code: "INVALID_ARGS", message: "Invalid arguments", details: nil))
          return
        }
        self.players[textureIdNum.int64Value]?.setResolution(width: width, height: height)
        result(nil)

      case "dispose":
        guard let args = call.arguments as? [String: Any],
              let textureIdNum = args["textureId"] as? NSNumber else {
          result(FlutterError(code: "INVALID_ARGS", message: "Invalid arguments", details: nil))
          return
        }
        let textureId = textureIdNum.int64Value
        self.players[textureId]?.dispose()
        self.players.removeValue(forKey: textureId)
        result(nil)

      default:
        result(FlutterMethodNotImplemented)
      }
    })
  }
}

class CustomVideoPlayer: NSObject, FlutterTexture, FlutterStreamHandler {
    private var player: AVPlayer?
    private var videoOutput: AVPlayerItemVideoOutput?
    private let registry: FlutterTextureRegistry
    private var textureId: Int64 = -1
    private var displayLink: CADisplayLink?
    private var lastTelemetryTime: CFAbsoluteTime = 0
    private var eventSink: FlutterEventSink?

    init(registry: FlutterTextureRegistry, messenger: FlutterBinaryMessenger) {
        self.registry = registry
        super.init()
        self.textureId = registry.register(self)
        setupTelemetry(messenger: messenger)
    }

    private func setupTelemetry(messenger: FlutterBinaryMessenger) {
        let eventChannel = FlutterEventChannel(name: "custom_video_player/telemetry/\(textureId)", binaryMessenger: messenger)
        eventChannel.setStreamHandler(self)
    }

    func setSource(url: URL) {
        let asset = AVAsset(url: url)
        let playerItem = AVPlayerItem(asset: asset)

        let pixBuffAttributes: [String: Any] = [
            kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
            kCVPixelBufferIOSurfacePropertiesKey as String: [:]
        ]
        videoOutput = AVPlayerItemVideoOutput(pixelBufferAttributes: pixBuffAttributes)
        playerItem.add(videoOutput!)

        player = AVPlayer(playerItem: playerItem)
        player?.play()

        displayLink = CADisplayLink(target: self, selector: #selector(onDisplayLink))
        displayLink?.add(to: .main, forMode: .common)
    }

    @objc private func onDisplayLink() {
        registry.textureFrameAvailable(textureId)

        let now = CFAbsoluteTimeGetCurrent()
        if now - lastTelemetryTime > 0.5 {
            sendTelemetry()
            lastTelemetryTime = now
        }
    }

    func copyPixelBuffer() -> Unmanaged<CVPixelBuffer>? {
        guard let videoOutput = videoOutput else { return nil }
        let time = videoOutput.itemTime(forHostTime: CACurrentMediaTime())
        if videoOutput.hasNewPixelBuffer(forItemTime: time) {
            if let pixelBuffer = videoOutput.copyPixelBuffer(forItemTime: time, itemTimeForDisplay: nil) {
                return Unmanaged.passRetained(pixelBuffer)
            }
        }
        return nil
    }

    private func sendTelemetry() {
        guard let player = player, let item = player.currentItem, let eventSink = eventSink else { return }

        var telemetry: [String: Any] = [:]

        // liveEdgeOffsetMs
        if let liveOffset = item.seekableTimeRanges.last?.timeRangeValue.end {
            let offset = CMTimeGetSeconds(liveOffset) - CMTimeGetSeconds(player.currentTime())
            telemetry["liveEdgeOffsetMs"] = Int(max(0, offset * 1000))
        } else {
            telemetry["liveEdgeOffsetMs"] = 0
        }

        // currentBufferSize
        if let loadedRange = item.loadedTimeRanges.first?.timeRangeValue {
            let bufferedEnd = CMTimeGetSeconds(loadedRange.end)
            let current = CMTimeGetSeconds(player.currentTime())
            telemetry["currentBufferSize"] = Int(max(0, (bufferedEnd - current) * 1000))
        } else {
            telemetry["currentBufferSize"] = 0
        }

        // playingBitrate
        if let event = item.accessLog()?.events.last {
            telemetry["playingBitrate"] = Int(event.indicatedBitrate)
            telemetry["cumulativeDroppedFrames"] = event.numberOfDroppedVideoFrames
        } else {
            telemetry["playingBitrate"] = 0
            telemetry["cumulativeDroppedFrames"] = 0
        }

        // Add duration and current position for the play line
        telemetry["positionMs"] = Int(CMTimeGetSeconds(player.currentTime()) * 1000)

        // Actual resolution from hardware
        var size = item.presentationSize
        if size == .zero, let track = item.asset.tracks(withMediaType: .video).first {
            size = track.naturalSize
        }
        telemetry["width"] = Int(size.width)
        telemetry["height"] = Int(size.height)

        let duration = item.duration
        if duration.isNumeric && duration.value > 0 {
             telemetry["durationMs"] = Int(CMTimeGetSeconds(duration) * 1000)
        } else if let latestRange = item.seekableTimeRanges.last?.timeRangeValue {
             // For live streams, use the end of seekable range
             telemetry["durationMs"] = Int(CMTimeGetSeconds(latestRange.end) * 1000)
        } else {
             telemetry["durationMs"] = 0
        }

        eventSink(telemetry)
    }

    func getTextureId() -> Int64 {
        return textureId
    }

    func play() {
        player?.play()
    }

    func pause() {
        player?.pause()
    }

    func seek(to timeInSeconds: Double) {
        let cmTime = CMTime(seconds: timeInSeconds, preferredTimescale: 600)
        player?.seek(to: cmTime, toleranceBefore: .zero, toleranceAfter: .zero) { [weak self] _ in
            self?.player?.play() // Ensure it resumes after seeking
        }
    }

    func setResolution(width: Int, height: Int) {
        guard let player = player, let currentItem = player.currentItem else { return }

        // 1. Capture the exact current asset URL and playback position
        guard let asset = currentItem.asset as? AVURLAsset else { return }
        let currentUrl = asset.url
        let currentTime = player.currentTime()
        let isPlaying = player.rate > 0

        print("🔄 Forcing instant resolution change to \(width)x\(height)...")

        // 2. Clear old video output from the current item
        if let videoOutput = self.videoOutput {
            currentItem.remove(videoOutput)
        }

        // 3. Create a brand new player item to drop all cached buffers
        let newItem = AVPlayerItem(url: currentUrl)

        // 4. Reconfigure pixel buffer configurations for the Flutter Texture
        let pixBuffAttributes: [String: Any] = [
            kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
            kCVPixelBufferIOSurfacePropertiesKey as String: [:]
        ]
        let newVideoOutput = AVPlayerItemVideoOutput(pixelBufferAttributes: pixBuffAttributes)
        newItem.add(newVideoOutput)
        self.videoOutput = newVideoOutput

        // 5. Apply the resolution constraints to the NEW item before it loads
        if width == 0 || height == 0 {
            newItem.preferredMaximumResolution = .zero
            newItem.preferredPeakBitRate = 0
        } else {
            newItem.preferredMaximumResolution = CGSize(width: Double(width), height: Double(height))

            switch height {
                case 360: newItem.preferredPeakBitRate = 900000
                case 480: newItem.preferredPeakBitRate = 1500000
                case 720: newItem.preferredPeakBitRate = 4000000
                case 1080: newItem.preferredPeakBitRate = 8000000
                default: newItem.preferredPeakBitRate = 0
            }
        }

        // 6. Swap out the asset container inside AVPlayer
        player.replaceCurrentItem(with: newItem)

        // 7. Perform a precision seek to resume exactly where the user left off
        player.seek(to: currentTime, toleranceBefore: .zero, toleranceAfter: .zero) { [weak self] _ in
            if isPlaying {
                self?.player?.play()
            }
            print("✅ Instant resolution swap complete.")
        }
    }

    func dispose() {
        displayLink?.invalidate()
        player?.pause()
        player = nil
        videoOutput = nil
        if textureId != -1 {
            registry.unregisterTexture(textureId)
        }
    }

    func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
        self.eventSink = events
        return nil
    }

    func onCancel(withArguments arguments: Any?) -> FlutterError? {
        self.eventSink = nil
        return nil
    }
}
