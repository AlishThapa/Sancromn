import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_player_state.freezed.dart';

@freezed
abstract class VideoPlayerState with _$VideoPlayerState {
  const factory VideoPlayerState({
    int? textureId,
    @Default(true) bool isPlaying,
    @Default('Auto') String currentResolution,
    @Default(false) bool isStandardProfile,
    @Default(false) bool isChangingResolution,
  }) = _VideoPlayerState;
}
