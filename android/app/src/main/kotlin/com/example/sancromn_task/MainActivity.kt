package com.example.sancromn_task

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import android.os.Build
import java.io.File

class MainActivity : FlutterActivity() {
    private val VIDEO_CHANNEL = "custom_video_player/methods"
    private val INTEGRITY_CHANNEL = "com.example.sancromn_task/integrity"
    private val players = mutableMapOf<Long, CustomVideoPlayer>()

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Video Player Channel
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, VIDEO_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "createTexture" -> {
                    val entry = flutterEngine.renderer.createSurfaceTexture()
                    val player = CustomVideoPlayer(
                        applicationContext, 
                        entry, 
                        flutterEngine.dartExecutor.binaryMessenger
                    )
                    players[entry.id()] = player
                    result.success(entry.id())
                }
                "setSource" -> {
                    val textureId = (call.argument<Any>("textureId") as? Number)?.toLong()
                    val url = call.argument<String>("url")
                    val player = players[textureId]
                    if (player != null && url != null) {
                        player.setSource(url)
                        result.success(null)
                    } else {
                        result.error("PLAYER_NOT_FOUND", "Player with id $textureId not found", null)
                    }
                }
                "play" -> {
                    val textureId = (call.argument<Any>("textureId") as? Number)?.toLong()
                    players[textureId]?.play()
                    result.success(null)
                }
                "pause" -> {
                    val textureId = (call.argument<Any>("textureId") as? Number)?.toLong()
                    players[textureId]?.pause()
                    result.success(null)
                }
                "seek" -> {
                    val textureId = (call.argument<Any>("textureId") as? Number)?.toLong()
                    val positionMs = (call.argument<Any>("positionMs") as? Number)?.toLong()
                    if (positionMs != null) {
                        players[textureId]?.seek(positionMs)
                    }
                    result.success(null)
                }
                "setResolution" -> {
                    val textureId = (call.argument<Any>("textureId") as? Number)?.toLong()
                    val width = call.argument<Int>("width") ?: 0
                    val height = call.argument<Int>("height") ?: 0
                    players[textureId]?.setResolution(width, height)
                    result.success(null)
                }
                "dispose" -> {
                    val textureId = (call.argument<Any>("textureId") as? Number)?.toLong()
                    val player = players.remove(textureId)
                    player?.dispose()
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }

        // Integrity Channel
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, INTEGRITY_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "checkPlatformIntegrity" -> {
                    val isEmulator = isEmulator()
                    val isRooted = isRooted()
                    // If it's an emulator or rooted, we flag it as compromised for Task 4
                    result.success(isEmulator || isRooted)
                }
                "getAttestationToken" -> {
                    result.success("android_mock_attestation_token_for_nonce")
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun isEmulator(): Boolean {
        return (Build.BRAND.startsWith("generic") && Build.DEVICE.startsWith("generic"))
                || Build.FINGERPRINT.startsWith("generic")
                || Build.FINGERPRINT.startsWith("unknown")
                || Build.HARDWARE.contains("goldfish")
                || Build.HARDWARE.contains("ranchu")
                || Build.MODEL.contains("google_sdk")
                || Build.MODEL.contains("Emulator")
                || Build.MODEL.contains("Android SDK built for x86")
                || Build.MANUFACTURER.contains("Genymotion")
                || Build.PRODUCT.contains("sdk_google")
                || Build.PRODUCT.contains("google_sdk")
                || Build.PRODUCT.contains("sdk")
                || Build.PRODUCT.contains("sdk_x86")
                || Build.PRODUCT.contains("vbox86p")
                || Build.PRODUCT.contains("emulator")
                || Build.PRODUCT.contains("simulator")
                || (Build.BOARD.contains("goldfish") && Build.PRODUCT.contains("sdk"))
    }

    private fun isRooted(): Boolean {
        val paths = arrayOf(
            "/system/app/Superuser.apk",
            "/sbin/su",
            "/system/bin/su",
            "/system/xbin/su",
            "/data/local/xbin/su",
            "/data/local/bin/su",
            "/system/sd/xbin/su",
            "/system/bin/failsafe/su",
            "/data/local/su",
            "/su/bin/su"
        )
        for (path in paths) {
            if (File(path).exists()) return true
        }
        return false
    }
}
