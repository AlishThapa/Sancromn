package com.example.sancromn_task

import android.content.Context
import android.os.Handler
import android.os.Looper
import android.view.Surface
import androidx.media3.common.MediaItem
import androidx.media3.common.MimeTypes
import androidx.media3.common.Player
import androidx.media3.datasource.DefaultDataSource
import androidx.media3.datasource.DefaultHttpDataSource
import androidx.media3.exoplayer.DefaultRenderersFactory
import androidx.media3.exoplayer.ExoPlayer
import androidx.media3.exoplayer.source.DefaultMediaSourceFactory
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.EventChannel
import io.flutter.view.TextureRegistry
import kotlin.math.max

class CustomVideoPlayer(
    context: Context,
    private val textureEntry: TextureRegistry.SurfaceTextureEntry,
    private val messenger: BinaryMessenger
) {
    private var exoPlayer: ExoPlayer? = null
    private var surface: Surface? = null
    private var eventSink: EventChannel.EventSink? = null
    private val handler = Handler(Looper.getMainLooper())
    
    private val telemetryRunnable = object : Runnable {
        override fun run() {
            sendTelemetry()
            handler.postDelayed(this, 500)
        }
    }

    val textureId: Long
        get() = textureEntry.id()

    init {
        val httpDataSourceFactory = DefaultHttpDataSource.Factory()
            .setUserAgent("Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/116.0.0.0 Mobile Safari/537.36")
            .setAllowCrossProtocolRedirects(true)
        
        val dataSourceFactory = DefaultDataSource.Factory(context, httpDataSourceFactory)
        val mediaSourceFactory = DefaultMediaSourceFactory(context)
            .setDataSourceFactory(dataSourceFactory)

        val renderersFactory = DefaultRenderersFactory(context)
            .setExtensionRendererMode(DefaultRenderersFactory.EXTENSION_RENDERER_MODE_OFF)
            .setEnableDecoderFallback(true)

        exoPlayer = ExoPlayer.Builder(context, renderersFactory)
            .setMediaSourceFactory(mediaSourceFactory)
            .build()
        
        val surfaceTexture = textureEntry.surfaceTexture()
        // Initialize with a standard 16:9 buffer to avoid initial distortion
        surfaceTexture.setDefaultBufferSize(1280, 720)
        surface = Surface(surfaceTexture)
        exoPlayer?.setVideoSurface(surface)
        
        exoPlayer?.addListener(object : Player.Listener {
            override fun onVideoSizeChanged(videoSize: androidx.media3.common.VideoSize) {
                if (videoSize.width > 0 && videoSize.height > 0) {
                    android.util.Log.d("CustomVideoPlayer", "Video size changed: ${videoSize.width}x${videoSize.height}")
                    textureEntry.surfaceTexture()
                        .setDefaultBufferSize(videoSize.width, videoSize.height)
                }
            }
        })
        setupTelemetry()
    }

    private fun setupTelemetry() {
        val eventChannel = EventChannel(messenger, "custom_video_player/telemetry/$textureId")
        eventChannel.setStreamHandler(object : EventChannel.StreamHandler {
            override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                eventSink = events
                handler.post(telemetryRunnable)
            }

            override fun onCancel(arguments: Any?) {
                eventSink = null
                handler.removeCallbacks(telemetryRunnable)
            }
        })
    }

    private fun sendTelemetry() {
        val player = exoPlayer ?: return
        val telemetry = mutableMapOf<String, Any>()
        
        telemetry["liveEdgeOffsetMs"] = 0L
        telemetry["currentBufferSize"] = max(0L, player.bufferedPosition - player.currentPosition)
        
        val format = player.videoFormat
        telemetry["playingBitrate"] = format?.bitrate ?: 0
        
        val counters = player.videoDecoderCounters
        telemetry["cumulativeDroppedFrames"] = counters?.droppedBufferCount ?: 0
        
        telemetry["positionMs"] = player.currentPosition
        val d = player.duration
        telemetry["durationMs"] = if (d > 0) d else 0L
        
        telemetry["width"] = format?.width ?: 0
        telemetry["height"] = format?.height ?: 0
        
        eventSink?.success(telemetry)
    }

    fun setSource(url: String) {
        val mediaItem = MediaItem.Builder()
            .setUri(url)
            .setMimeType(if (url.contains("m3u8")) androidx.media3.common.MimeTypes.APPLICATION_M3U8 else null)
            .build()
        val player: Player = exoPlayer ?: return
        player.setMediaItem(mediaItem)
        player.prepare()
        player.playWhenReady = true
    }

    fun play() {
        exoPlayer?.playWhenReady = true
    }

    fun pause() {
        exoPlayer?.playWhenReady = false
    }

    fun seek(positionMs: Long) {
        exoPlayer?.seekTo(positionMs)
    }

    fun setResolution(width: Int, height: Int) {
        val player = exoPlayer ?: return
        if ((width == 0) || (height == 0)) {
            player.trackSelectionParameters = player.trackSelectionParameters
                .buildUpon()
                .setMaxVideoSize(Int.MAX_VALUE, Int.MAX_VALUE)
                .setMaxVideoBitrate(Int.MAX_VALUE)
                .build()
        } else {
            val maxBitrate = when (height) {
                360 -> 600000
                480 -> 1200000
                720 -> 2500000
                1080 -> 5000000
                else -> Int.MAX_VALUE
            }
            player.trackSelectionParameters = player.trackSelectionParameters
                .buildUpon()
                .setMaxVideoSize(width, height)
                .setMaxVideoBitrate(maxBitrate)
                .build()
        }
        // ❌ REMOVE THIS — it re-fetches the manifest unnecessarily:
        // player.seekTo(player.currentPosition)
    }
//    fun setResolution(width: Int, height: Int) {
//        val player = exoPlayer ?: return
//        if ((width == 0) || (height == 0)) {
//            // Auto - remove constraints
//            player.trackSelectionParameters = player.trackSelectionParameters
//                .buildUpon()
//                .setMaxVideoSize(Int.MAX_VALUE, Int.MAX_VALUE)
//                .setMaxVideoBitrate(Int.MAX_VALUE)
//                .build()
//        } else {
//            val maxBitrate = when (height) {
//                360 -> 600000
//                480 -> 1200000
//                720 -> 2500000
//                1080 -> 5000000
//                else -> Int.MAX_VALUE
//            }
//
//            player.trackSelectionParameters = player.trackSelectionParameters
//                .buildUpon()
//                .setMaxVideoSize(width, height)
//                .setMaxVideoBitrate(maxBitrate)
//                .build()
//        }
//
//        // BUFFER FLUSH: Force immediate switch by seeking to current time
//        player.seekTo(player.currentPosition)
//    }

    fun dispose() {
        handler.removeCallbacks(telemetryRunnable)
        exoPlayer?.release()
        exoPlayer = null
        surface?.release()
        surface = null
        textureEntry.release()
    }
}
