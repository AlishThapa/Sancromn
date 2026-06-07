// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_player_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VideoPlayerState {

 int? get textureId; bool get isPlaying; String get currentResolution; bool get isStandardProfile; bool get isChangingResolution;
/// Create a copy of VideoPlayerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoPlayerStateCopyWith<VideoPlayerState> get copyWith => _$VideoPlayerStateCopyWithImpl<VideoPlayerState>(this as VideoPlayerState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoPlayerState&&(identical(other.textureId, textureId) || other.textureId == textureId)&&(identical(other.isPlaying, isPlaying) || other.isPlaying == isPlaying)&&(identical(other.currentResolution, currentResolution) || other.currentResolution == currentResolution)&&(identical(other.isStandardProfile, isStandardProfile) || other.isStandardProfile == isStandardProfile)&&(identical(other.isChangingResolution, isChangingResolution) || other.isChangingResolution == isChangingResolution));
}


@override
int get hashCode => Object.hash(runtimeType,textureId,isPlaying,currentResolution,isStandardProfile,isChangingResolution);

@override
String toString() {
  return 'VideoPlayerState(textureId: $textureId, isPlaying: $isPlaying, currentResolution: $currentResolution, isStandardProfile: $isStandardProfile, isChangingResolution: $isChangingResolution)';
}


}

/// @nodoc
abstract mixin class $VideoPlayerStateCopyWith<$Res>  {
  factory $VideoPlayerStateCopyWith(VideoPlayerState value, $Res Function(VideoPlayerState) _then) = _$VideoPlayerStateCopyWithImpl;
@useResult
$Res call({
 int? textureId, bool isPlaying, String currentResolution, bool isStandardProfile, bool isChangingResolution
});




}
/// @nodoc
class _$VideoPlayerStateCopyWithImpl<$Res>
    implements $VideoPlayerStateCopyWith<$Res> {
  _$VideoPlayerStateCopyWithImpl(this._self, this._then);

  final VideoPlayerState _self;
  final $Res Function(VideoPlayerState) _then;

/// Create a copy of VideoPlayerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? textureId = freezed,Object? isPlaying = null,Object? currentResolution = null,Object? isStandardProfile = null,Object? isChangingResolution = null,}) {
  return _then(_self.copyWith(
textureId: freezed == textureId ? _self.textureId : textureId // ignore: cast_nullable_to_non_nullable
as int?,isPlaying: null == isPlaying ? _self.isPlaying : isPlaying // ignore: cast_nullable_to_non_nullable
as bool,currentResolution: null == currentResolution ? _self.currentResolution : currentResolution // ignore: cast_nullable_to_non_nullable
as String,isStandardProfile: null == isStandardProfile ? _self.isStandardProfile : isStandardProfile // ignore: cast_nullable_to_non_nullable
as bool,isChangingResolution: null == isChangingResolution ? _self.isChangingResolution : isChangingResolution // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoPlayerState].
extension VideoPlayerStatePatterns on VideoPlayerState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoPlayerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoPlayerState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoPlayerState value)  $default,){
final _that = this;
switch (_that) {
case _VideoPlayerState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoPlayerState value)?  $default,){
final _that = this;
switch (_that) {
case _VideoPlayerState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? textureId,  bool isPlaying,  String currentResolution,  bool isStandardProfile,  bool isChangingResolution)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoPlayerState() when $default != null:
return $default(_that.textureId,_that.isPlaying,_that.currentResolution,_that.isStandardProfile,_that.isChangingResolution);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? textureId,  bool isPlaying,  String currentResolution,  bool isStandardProfile,  bool isChangingResolution)  $default,) {final _that = this;
switch (_that) {
case _VideoPlayerState():
return $default(_that.textureId,_that.isPlaying,_that.currentResolution,_that.isStandardProfile,_that.isChangingResolution);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? textureId,  bool isPlaying,  String currentResolution,  bool isStandardProfile,  bool isChangingResolution)?  $default,) {final _that = this;
switch (_that) {
case _VideoPlayerState() when $default != null:
return $default(_that.textureId,_that.isPlaying,_that.currentResolution,_that.isStandardProfile,_that.isChangingResolution);case _:
  return null;

}
}

}

/// @nodoc


class _VideoPlayerState implements VideoPlayerState {
  const _VideoPlayerState({this.textureId, this.isPlaying = true, this.currentResolution = 'Auto', this.isStandardProfile = false, this.isChangingResolution = false});
  

@override final  int? textureId;
@override@JsonKey() final  bool isPlaying;
@override@JsonKey() final  String currentResolution;
@override@JsonKey() final  bool isStandardProfile;
@override@JsonKey() final  bool isChangingResolution;

/// Create a copy of VideoPlayerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoPlayerStateCopyWith<_VideoPlayerState> get copyWith => __$VideoPlayerStateCopyWithImpl<_VideoPlayerState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoPlayerState&&(identical(other.textureId, textureId) || other.textureId == textureId)&&(identical(other.isPlaying, isPlaying) || other.isPlaying == isPlaying)&&(identical(other.currentResolution, currentResolution) || other.currentResolution == currentResolution)&&(identical(other.isStandardProfile, isStandardProfile) || other.isStandardProfile == isStandardProfile)&&(identical(other.isChangingResolution, isChangingResolution) || other.isChangingResolution == isChangingResolution));
}


@override
int get hashCode => Object.hash(runtimeType,textureId,isPlaying,currentResolution,isStandardProfile,isChangingResolution);

@override
String toString() {
  return 'VideoPlayerState(textureId: $textureId, isPlaying: $isPlaying, currentResolution: $currentResolution, isStandardProfile: $isStandardProfile, isChangingResolution: $isChangingResolution)';
}


}

/// @nodoc
abstract mixin class _$VideoPlayerStateCopyWith<$Res> implements $VideoPlayerStateCopyWith<$Res> {
  factory _$VideoPlayerStateCopyWith(_VideoPlayerState value, $Res Function(_VideoPlayerState) _then) = __$VideoPlayerStateCopyWithImpl;
@override @useResult
$Res call({
 int? textureId, bool isPlaying, String currentResolution, bool isStandardProfile, bool isChangingResolution
});




}
/// @nodoc
class __$VideoPlayerStateCopyWithImpl<$Res>
    implements _$VideoPlayerStateCopyWith<$Res> {
  __$VideoPlayerStateCopyWithImpl(this._self, this._then);

  final _VideoPlayerState _self;
  final $Res Function(_VideoPlayerState) _then;

/// Create a copy of VideoPlayerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? textureId = freezed,Object? isPlaying = null,Object? currentResolution = null,Object? isStandardProfile = null,Object? isChangingResolution = null,}) {
  return _then(_VideoPlayerState(
textureId: freezed == textureId ? _self.textureId : textureId // ignore: cast_nullable_to_non_nullable
as int?,isPlaying: null == isPlaying ? _self.isPlaying : isPlaying // ignore: cast_nullable_to_non_nullable
as bool,currentResolution: null == currentResolution ? _self.currentResolution : currentResolution // ignore: cast_nullable_to_non_nullable
as String,isStandardProfile: null == isStandardProfile ? _self.isStandardProfile : isStandardProfile // ignore: cast_nullable_to_non_nullable
as bool,isChangingResolution: null == isChangingResolution ? _self.isChangingResolution : isChangingResolution // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
