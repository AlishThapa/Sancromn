import 'package:flutter/services.dart';

class NativeVideoService {
  static const MethodChannel _channel = MethodChannel('custom_video_player/methods');
  
  int? _textureId;
  int? get textureId => _textureId;

  Future<int> initialize() async {
    try {
      final int id = await _channel.invokeMethod('createTexture');
      _textureId = id;
      return id;
    } on PlatformException catch (e) {
      print("Failed to create texture: '${e.message}'.");
      rethrow;
    }
  }

  Future<void> setSource(String url) async {
    if (_textureId == null) return;
    await _channel.invokeMethod('setSource', {
      'textureId': _textureId,
      'url': url,
    });
  }

  Future<void> play() async {
    if (_textureId == null) return;
    await _channel.invokeMethod('play', {'textureId': _textureId});
  }

  Future<void> pause() async {
    if (_textureId == null) return;
    await _channel.invokeMethod('pause', {'textureId': _textureId});
  }

  Future<void> seek(int positionMs) async {
    if (_textureId == null) return;
    await _channel.invokeMethod('seek', {
      'textureId': _textureId,
      'positionMs': positionMs,
    });
  }

  Future<void> setResolution(int width, int height) async {
    if (_textureId == null) return;
    await _channel.invokeMethod('setResolution', {
      'textureId': _textureId,
      'width': width,
      'height': height,
    });
  }

  Future<void> dispose() async {
    if (_textureId == null) return;
    await _channel.invokeMethod('dispose', {'textureId': _textureId});
    _textureId = null;
  }
}
