// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_fallback_engine_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(videoFallbackEngine)
final videoFallbackEngineProvider = VideoFallbackEngineFamily._();

final class VideoFallbackEngineProvider
    extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
  VideoFallbackEngineProvider._({
    required VideoFallbackEngineFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'videoFallbackEngineProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$videoFallbackEngineHash();

  @override
  String toString() {
    return r'videoFallbackEngineProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<void> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void create(Ref ref) {
    final argument = this.argument as int;
    return videoFallbackEngine(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is VideoFallbackEngineProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$videoFallbackEngineHash() =>
    r'8de8433961a9dee549d6e4656f02987eaca2e9a0';

final class VideoFallbackEngineFamily extends $Family
    with $FunctionalFamilyOverride<void, int> {
  VideoFallbackEngineFamily._()
    : super(
        retry: null,
        name: r'videoFallbackEngineProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  VideoFallbackEngineProvider call(int textureId) =>
      VideoFallbackEngineProvider._(argument: textureId, from: this);

  @override
  String toString() => r'videoFallbackEngineProvider';
}
