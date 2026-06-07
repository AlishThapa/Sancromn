// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_telemetry_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(videoTelemetry)
final videoTelemetryProvider = VideoTelemetryFamily._();

final class VideoTelemetryProvider
    extends
        $FunctionalProvider<
          AsyncValue<VideoDiagnostics>,
          VideoDiagnostics,
          Stream<VideoDiagnostics>
        >
    with $FutureModifier<VideoDiagnostics>, $StreamProvider<VideoDiagnostics> {
  VideoTelemetryProvider._({
    required VideoTelemetryFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'videoTelemetryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$videoTelemetryHash();

  @override
  String toString() {
    return r'videoTelemetryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<VideoDiagnostics> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<VideoDiagnostics> create(Ref ref) {
    final argument = this.argument as int;
    return videoTelemetry(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is VideoTelemetryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$videoTelemetryHash() => r'67863f08b3ea4afd2d60d9d0501e2a620cabf111';

final class VideoTelemetryFamily extends $Family
    with $FunctionalFamilyOverride<Stream<VideoDiagnostics>, int> {
  VideoTelemetryFamily._()
    : super(
        retry: null,
        name: r'videoTelemetryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  VideoTelemetryProvider call(int textureId) =>
      VideoTelemetryProvider._(argument: textureId, from: this);

  @override
  String toString() => r'videoTelemetryProvider';
}
