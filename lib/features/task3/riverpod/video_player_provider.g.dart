// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_player_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(VideoPlayerNotifier)
final videoPlayerProvider = VideoPlayerNotifierProvider._();

final class VideoPlayerNotifierProvider
    extends $AsyncNotifierProvider<VideoPlayerNotifier, VideoPlayerState> {
  VideoPlayerNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'videoPlayerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$videoPlayerNotifierHash();

  @$internal
  @override
  VideoPlayerNotifier create() => VideoPlayerNotifier();
}

String _$videoPlayerNotifierHash() =>
    r'c08d6fcc2d74455f75293e7ccfd2eaf2c21a554a';

abstract class _$VideoPlayerNotifier extends $AsyncNotifier<VideoPlayerState> {
  FutureOr<VideoPlayerState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<VideoPlayerState>, VideoPlayerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<VideoPlayerState>, VideoPlayerState>,
              AsyncValue<VideoPlayerState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
