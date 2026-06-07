import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'video_player_provider.dart';
import 'video_telemetry_provider.dart';

part 'video_fallback_engine_provider.g.dart';

@riverpod
void videoFallbackEngine(Ref ref, int textureId) {
  // Track dropped frames window in memory (local to this provider's lifecycle)
  final List<int> droppedFramesWindow = [];
  const int windowSize = 6; // 6 * 500ms = 3 seconds

  ref.listen(videoTelemetryProvider(textureId), (previous, next) {
    final diagnostics = next.value;
    if (diagnostics == null) return;

    // 1. Buffer Threshold Check (e.g., < 2000ms)
    // ONLY trigger if we actually have a bitrate (player is active)
    // to avoid switching during initial load/buffering.
    // Use a lower threshold for Android emulators (500ms instead of 2000ms)
    final int bufferThreshold = (defaultTargetPlatform == TargetPlatform.android) ? 500 : 2000;
    final bool isBufferLow = diagnostics.playingBitrate > 0 && 
                           diagnostics.currentBufferSize > 0 && 
                           diagnostics.currentBufferSize < bufferThreshold;
    
    // 2. Dropped Frames Check (> 10 frames in 3 seconds)
    droppedFramesWindow.add(diagnostics.cumulativeDroppedFrames);
    if (droppedFramesWindow.length > windowSize) {
      droppedFramesWindow.removeAt(0);
    }
    
    bool isDroppingFrames = false;
    if (droppedFramesWindow.length == windowSize) {
      final int diff = droppedFramesWindow.last - droppedFramesWindow.first;
      // Emulators and low-end devices can drop many frames.
      // 150 frames in 3 seconds is a safer threshold for "fatal" performance issues on Android.
      final int threshold = (defaultTargetPlatform == TargetPlatform.android) ? 150 : 20;
      if (diff > threshold) {
        isDroppingFrames = true;
      }
    }

    if (isBufferLow || isDroppingFrames) {
      final currentState = ref.read(videoPlayerProvider).value;
      if (currentState != null && !currentState.isStandardProfile && !currentState.isChangingResolution) {
        debugPrint('Fallback triggering! Buffer: ${diagnostics.currentBufferSize}ms, Dropping Frames: $isDroppingFrames');
        ref.read(videoPlayerProvider.notifier).switchToStandardProfile();
      }
    }
  });
}
