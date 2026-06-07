import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/video_player_state.dart';
import '../services/native_video_service.dart';
import 'video_telemetry_provider.dart';

part 'video_player_provider.g.dart';

enum StreamProfile {
  // lowLatency('https://demo.unified-streaming.com/k8s/features/stable/video/tears-of-steel/tears-of-steel.ism/manifest.m3u8'),
  // standard('https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4');
  lowLatency('https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8'),  // Mux public test HLS
  standard('https://storage.googleapis.com/wvmedia/clear/h264/tears/tears.mp4'); // More reliable stable source

  final String url;
  const StreamProfile(this.url);
}

@riverpod
class VideoPlayerNotifier extends _$VideoPlayerNotifier {
  late final NativeVideoService _videoService;

  @override
  FutureOr<VideoPlayerState> build() async {
    _videoService = NativeVideoService();
    
    ref.onDispose(() {
      _videoService.dispose();
    });

    return const VideoPlayerState();
  }

  Future<void> initialize() async {
    state = const AsyncValue.loading();
    try {
      final textureId = await _videoService.initialize();
      await _videoService.setSource(StreamProfile.lowLatency.url);
      state = AsyncValue.data(VideoPlayerState(
        textureId: textureId,
        isChangingResolution: true, // Prevent fallback during initial buffer
      ));

      // Allow 5 seconds for initial buffering before enabling adaptive engine
      await Future.delayed(const Duration(seconds: 5));
      if (state.value != null) {
        state = AsyncValue.data(state.value!.copyWith(isChangingResolution: false));
      }
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> switchToStandardProfile() async {
    final videoState = state.value;
    if (videoState == null || videoState.textureId == null || videoState.isStandardProfile) return;
    
    // Optimistically update state to prevent concurrent calls
    state = AsyncValue.data(videoState.copyWith(
      isStandardProfile: true,
      currentResolution: 'Standard (Fallback)',
    ));

    try {
      await _videoService.setSource(StreamProfile.standard.url);
    } catch (e) {
      // Revert state if failed
      state = AsyncValue.data(videoState);
    }
  }

  Future<void> play() async {
    await _videoService.play();
    state = AsyncValue.data(state.value!.copyWith(isPlaying: true));
  }

  Future<void> pause() async {
    await _videoService.pause();
    state = AsyncValue.data(state.value!.copyWith(isPlaying: false));
  }

  Future<void> togglePlayPause(bool currentlyPlaying) async {
    if (currentlyPlaying) {
      await pause();
    } else {
      await play();
    }
  }

  Future<void> seek(int positionMs) async {
    await _videoService.seek(positionMs);
  }

  Future<void> setResolution(String label, int width, int height) async {
    final videoState = state.value;
    if (videoState == null || videoState.textureId == null) return;

    // 1. Update state immediately with new label and block fallback
    state = AsyncValue.data(videoState.copyWith(
      isChangingResolution: true,
      currentResolution: label,
    ));

    try {
      // 2. Trigger resolution change on native side
      await _videoService.setResolution(width, height);
      
      // 3. Give some time for buffer to refill before enabling fallback again
      await Future.delayed(const Duration(seconds: 5));

      if (state.value != null) {
        state = AsyncValue.data(state.value!.copyWith(
          isChangingResolution: false,
        ));
      }
    } catch (e) {
      state = AsyncValue.data(state.value!.copyWith(isChangingResolution: false));
    }
  }
}
