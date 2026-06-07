import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_diagnostics.freezed.dart';
part 'video_diagnostics.g.dart';

@freezed
abstract class VideoDiagnostics with _$VideoDiagnostics {
  const factory VideoDiagnostics({
    @Default(0) int liveEdgeOffsetMs,
    @Default(0) int currentBufferSize,
    @Default(0) int playingBitrate,
    @Default(0) int cumulativeDroppedFrames,
    @Default(0) int positionMs,
    @Default(0) int durationMs,
    @Default(0) int width,
    @Default(0) int height,
  }) = _VideoDiagnostics;

  factory VideoDiagnostics.fromJson(Map<String, dynamic> json) =>
      _$VideoDiagnosticsFromJson(json);
}
