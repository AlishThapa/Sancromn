import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../riverpod/video_fallback_engine_provider.dart';
import '../riverpod/video_player_provider.dart';
import '../riverpod/video_telemetry_provider.dart';

class NativeVideoView extends ConsumerWidget {
  const NativeVideoView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playerState = ref.watch(videoPlayerProvider);

    return playerState.when(
      data: (videoState) {
        final textureId = videoState.textureId;
        if (textureId == null) {
          return Center(
            child: ElevatedButton(
              onPressed: () => ref.read(videoPlayerProvider.notifier).initialize(),
              child: const Text('Initialize Native Player'),
            ),
          );
        }

        // Activate the adaptive fallback engine
        ref.watch(videoFallbackEngineProvider(textureId));

        final telemetry = ref.watch(videoTelemetryProvider(textureId)).value;
        final double aspectRatio = (telemetry != null && telemetry.width > 0 && telemetry.height > 0)
            ? telemetry.width / telemetry.height
            : 16 / 9;

        return Column(
          children: [
            AspectRatio(
              aspectRatio: aspectRatio,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Container(
                    color: Colors.black,
                    child: Texture(textureId: textureId),
                  ),
                  _PlaybackFinishedOverlay(textureId: textureId),
                  _VideoControls(textureId: textureId),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _DiagnosticsPanel(textureId: textureId),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => Center(child: Text('Error: $e')),
    );
  }
}

class _VideoControls extends ConsumerWidget {
  final int textureId;
  const _VideoControls({required this.textureId});

  static const Map<String, List<int>> _resolutions = {
    'Auto': [0, 0],
    '1080p': [1920, 1080],
    '720p': [1280, 720],
    '480p': [854, 480],
    '360p': [640, 360],
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Granularly watch only the controls state to avoid full rebuilds
    final isPlaying = ref.watch(videoPlayerProvider.select((s) => s.value?.isPlaying ?? false));
    final currentRes = ref.watch(videoPlayerProvider.select((s) => s.value?.currentResolution ?? 'Auto'));
    final isStandard = ref.watch(videoPlayerProvider.select((s) => s.value?.isStandardProfile ?? false));
    final isChanging = ref.watch(videoPlayerProvider.select((s) => s.value?.isChangingResolution ?? false));

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.transparent, Colors.black.withValues(alpha: 0.8)],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                iconSize: 32,
                color: Colors.white,
                icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                onPressed: () {
                  ref.read(videoPlayerProvider.notifier).togglePlayPause(isPlaying);
                },
              ),
              if (!isStandard)
                PopupMenuButton<String>(
                  initialValue: currentRes,
                  onSelected: (String value) {
                    final res = _resolutions[value]!;
                    ref.read(videoPlayerProvider.notifier).setResolution(value, res[0], res[1]);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      currentRes,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                  itemBuilder: (BuildContext context) {
                    return _resolutions.keys.map((String choice) {
                      return PopupMenuItem<String>(value: choice, child: Text(choice));
                    }).toList();
                  },
                )
              else
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.redAccent.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'Fallback Active',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}

class _PlaybackFinishedOverlay extends ConsumerWidget {
  final int textureId;
  const _PlaybackFinishedOverlay({required this.textureId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final telemetry = ref.watch(videoTelemetryProvider(textureId));

    return telemetry.maybeWhen(
      data: (data) {
        // If duration is 0, we're likely still loading or it's a live stream
        if (data.durationMs > 0 && data.positionMs >= data.durationMs - 500) {
          return Center(
            child: ElevatedButton.icon(
              onPressed: () {
                ref.read(videoPlayerProvider.notifier).seek(0);
                ref.read(videoPlayerProvider.notifier).play();
              },
              icon: const Icon(Icons.replay),
              label: const Text('Play Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white24,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
          );
        }
        return const SizedBox.shrink();
      },
      orElse: () => const SizedBox.shrink(),
    );
  }
}

class _DiagnosticsPanel extends ConsumerWidget {
  final int textureId;
  const _DiagnosticsPanel({required this.textureId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final telemetry = ref.watch(videoTelemetryProvider(textureId));

    return telemetry.when(
      data: (data) => Card(
        margin: const EdgeInsets.all(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Native Diagnostics', style: TextStyle(fontWeight: FontWeight.bold)),
              const Divider(),
              Text('Live Offset: ${data.liveEdgeOffsetMs}ms'),
              Text('Buffer Size: ${data.currentBufferSize}ms'),
              Text('Bitrate: ${data.playingBitrate} bps'),Text('Actual Res: ${data.width}x${data.height}'),
              Text('Dropped Frames: ${data.cumulativeDroppedFrames}'),
              const SizedBox(height: 8),
              if (data.currentBufferSize < 2000)
                const Text('WARNING: LOW BUFFER', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
      loading: () => const Text('Waiting for telemetry...'),
      error: (e, st) => Text('Telemetry Error: $e'),
    );
  }
}
