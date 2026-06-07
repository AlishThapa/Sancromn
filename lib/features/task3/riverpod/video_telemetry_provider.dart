import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/video_diagnostics.dart';

part 'video_telemetry_provider.g.dart';

@riverpod
Stream<VideoDiagnostics> videoTelemetry(Ref ref, int textureId) {
  final eventChannel = EventChannel('custom_video_player/telemetry/$textureId');
  return eventChannel.receiveBroadcastStream().map((event) {
    final Map<String, dynamic> map = Map<String, dynamic>.from(event);
    return VideoDiagnostics.fromJson(map);
  });
}
