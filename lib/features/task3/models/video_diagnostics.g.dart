// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_diagnostics.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoDiagnostics _$VideoDiagnosticsFromJson(Map<String, dynamic> json) =>
    _VideoDiagnostics(
      liveEdgeOffsetMs: (json['liveEdgeOffsetMs'] as num?)?.toInt() ?? 0,
      currentBufferSize: (json['currentBufferSize'] as num?)?.toInt() ?? 0,
      playingBitrate: (json['playingBitrate'] as num?)?.toInt() ?? 0,
      cumulativeDroppedFrames:
          (json['cumulativeDroppedFrames'] as num?)?.toInt() ?? 0,
      positionMs: (json['positionMs'] as num?)?.toInt() ?? 0,
      durationMs: (json['durationMs'] as num?)?.toInt() ?? 0,
      width: (json['width'] as num?)?.toInt() ?? 0,
      height: (json['height'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$VideoDiagnosticsToJson(_VideoDiagnostics instance) =>
    <String, dynamic>{
      'liveEdgeOffsetMs': instance.liveEdgeOffsetMs,
      'currentBufferSize': instance.currentBufferSize,
      'playingBitrate': instance.playingBitrate,
      'cumulativeDroppedFrames': instance.cumulativeDroppedFrames,
      'positionMs': instance.positionMs,
      'durationMs': instance.durationMs,
      'width': instance.width,
      'height': instance.height,
    };
