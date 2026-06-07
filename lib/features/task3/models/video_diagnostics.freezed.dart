// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_diagnostics.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VideoDiagnostics {

 int get liveEdgeOffsetMs; int get currentBufferSize; int get playingBitrate; int get cumulativeDroppedFrames; int get positionMs; int get durationMs; int get width; int get height;
/// Create a copy of VideoDiagnostics
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoDiagnosticsCopyWith<VideoDiagnostics> get copyWith => _$VideoDiagnosticsCopyWithImpl<VideoDiagnostics>(this as VideoDiagnostics, _$identity);

  /// Serializes this VideoDiagnostics to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoDiagnostics&&(identical(other.liveEdgeOffsetMs, liveEdgeOffsetMs) || other.liveEdgeOffsetMs == liveEdgeOffsetMs)&&(identical(other.currentBufferSize, currentBufferSize) || other.currentBufferSize == currentBufferSize)&&(identical(other.playingBitrate, playingBitrate) || other.playingBitrate == playingBitrate)&&(identical(other.cumulativeDroppedFrames, cumulativeDroppedFrames) || other.cumulativeDroppedFrames == cumulativeDroppedFrames)&&(identical(other.positionMs, positionMs) || other.positionMs == positionMs)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,liveEdgeOffsetMs,currentBufferSize,playingBitrate,cumulativeDroppedFrames,positionMs,durationMs,width,height);

@override
String toString() {
  return 'VideoDiagnostics(liveEdgeOffsetMs: $liveEdgeOffsetMs, currentBufferSize: $currentBufferSize, playingBitrate: $playingBitrate, cumulativeDroppedFrames: $cumulativeDroppedFrames, positionMs: $positionMs, durationMs: $durationMs, width: $width, height: $height)';
}


}

/// @nodoc
abstract mixin class $VideoDiagnosticsCopyWith<$Res>  {
  factory $VideoDiagnosticsCopyWith(VideoDiagnostics value, $Res Function(VideoDiagnostics) _then) = _$VideoDiagnosticsCopyWithImpl;
@useResult
$Res call({
 int liveEdgeOffsetMs, int currentBufferSize, int playingBitrate, int cumulativeDroppedFrames, int positionMs, int durationMs, int width, int height
});




}
/// @nodoc
class _$VideoDiagnosticsCopyWithImpl<$Res>
    implements $VideoDiagnosticsCopyWith<$Res> {
  _$VideoDiagnosticsCopyWithImpl(this._self, this._then);

  final VideoDiagnostics _self;
  final $Res Function(VideoDiagnostics) _then;

/// Create a copy of VideoDiagnostics
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? liveEdgeOffsetMs = null,Object? currentBufferSize = null,Object? playingBitrate = null,Object? cumulativeDroppedFrames = null,Object? positionMs = null,Object? durationMs = null,Object? width = null,Object? height = null,}) {
  return _then(_self.copyWith(
liveEdgeOffsetMs: null == liveEdgeOffsetMs ? _self.liveEdgeOffsetMs : liveEdgeOffsetMs // ignore: cast_nullable_to_non_nullable
as int,currentBufferSize: null == currentBufferSize ? _self.currentBufferSize : currentBufferSize // ignore: cast_nullable_to_non_nullable
as int,playingBitrate: null == playingBitrate ? _self.playingBitrate : playingBitrate // ignore: cast_nullable_to_non_nullable
as int,cumulativeDroppedFrames: null == cumulativeDroppedFrames ? _self.cumulativeDroppedFrames : cumulativeDroppedFrames // ignore: cast_nullable_to_non_nullable
as int,positionMs: null == positionMs ? _self.positionMs : positionMs // ignore: cast_nullable_to_non_nullable
as int,durationMs: null == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoDiagnostics].
extension VideoDiagnosticsPatterns on VideoDiagnostics {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoDiagnostics value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoDiagnostics() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoDiagnostics value)  $default,){
final _that = this;
switch (_that) {
case _VideoDiagnostics():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoDiagnostics value)?  $default,){
final _that = this;
switch (_that) {
case _VideoDiagnostics() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int liveEdgeOffsetMs,  int currentBufferSize,  int playingBitrate,  int cumulativeDroppedFrames,  int positionMs,  int durationMs,  int width,  int height)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoDiagnostics() when $default != null:
return $default(_that.liveEdgeOffsetMs,_that.currentBufferSize,_that.playingBitrate,_that.cumulativeDroppedFrames,_that.positionMs,_that.durationMs,_that.width,_that.height);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int liveEdgeOffsetMs,  int currentBufferSize,  int playingBitrate,  int cumulativeDroppedFrames,  int positionMs,  int durationMs,  int width,  int height)  $default,) {final _that = this;
switch (_that) {
case _VideoDiagnostics():
return $default(_that.liveEdgeOffsetMs,_that.currentBufferSize,_that.playingBitrate,_that.cumulativeDroppedFrames,_that.positionMs,_that.durationMs,_that.width,_that.height);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int liveEdgeOffsetMs,  int currentBufferSize,  int playingBitrate,  int cumulativeDroppedFrames,  int positionMs,  int durationMs,  int width,  int height)?  $default,) {final _that = this;
switch (_that) {
case _VideoDiagnostics() when $default != null:
return $default(_that.liveEdgeOffsetMs,_that.currentBufferSize,_that.playingBitrate,_that.cumulativeDroppedFrames,_that.positionMs,_that.durationMs,_that.width,_that.height);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoDiagnostics implements VideoDiagnostics {
  const _VideoDiagnostics({this.liveEdgeOffsetMs = 0, this.currentBufferSize = 0, this.playingBitrate = 0, this.cumulativeDroppedFrames = 0, this.positionMs = 0, this.durationMs = 0, this.width = 0, this.height = 0});
  factory _VideoDiagnostics.fromJson(Map<String, dynamic> json) => _$VideoDiagnosticsFromJson(json);

@override@JsonKey() final  int liveEdgeOffsetMs;
@override@JsonKey() final  int currentBufferSize;
@override@JsonKey() final  int playingBitrate;
@override@JsonKey() final  int cumulativeDroppedFrames;
@override@JsonKey() final  int positionMs;
@override@JsonKey() final  int durationMs;
@override@JsonKey() final  int width;
@override@JsonKey() final  int height;

/// Create a copy of VideoDiagnostics
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoDiagnosticsCopyWith<_VideoDiagnostics> get copyWith => __$VideoDiagnosticsCopyWithImpl<_VideoDiagnostics>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoDiagnosticsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoDiagnostics&&(identical(other.liveEdgeOffsetMs, liveEdgeOffsetMs) || other.liveEdgeOffsetMs == liveEdgeOffsetMs)&&(identical(other.currentBufferSize, currentBufferSize) || other.currentBufferSize == currentBufferSize)&&(identical(other.playingBitrate, playingBitrate) || other.playingBitrate == playingBitrate)&&(identical(other.cumulativeDroppedFrames, cumulativeDroppedFrames) || other.cumulativeDroppedFrames == cumulativeDroppedFrames)&&(identical(other.positionMs, positionMs) || other.positionMs == positionMs)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,liveEdgeOffsetMs,currentBufferSize,playingBitrate,cumulativeDroppedFrames,positionMs,durationMs,width,height);

@override
String toString() {
  return 'VideoDiagnostics(liveEdgeOffsetMs: $liveEdgeOffsetMs, currentBufferSize: $currentBufferSize, playingBitrate: $playingBitrate, cumulativeDroppedFrames: $cumulativeDroppedFrames, positionMs: $positionMs, durationMs: $durationMs, width: $width, height: $height)';
}


}

/// @nodoc
abstract mixin class _$VideoDiagnosticsCopyWith<$Res> implements $VideoDiagnosticsCopyWith<$Res> {
  factory _$VideoDiagnosticsCopyWith(_VideoDiagnostics value, $Res Function(_VideoDiagnostics) _then) = __$VideoDiagnosticsCopyWithImpl;
@override @useResult
$Res call({
 int liveEdgeOffsetMs, int currentBufferSize, int playingBitrate, int cumulativeDroppedFrames, int positionMs, int durationMs, int width, int height
});




}
/// @nodoc
class __$VideoDiagnosticsCopyWithImpl<$Res>
    implements _$VideoDiagnosticsCopyWith<$Res> {
  __$VideoDiagnosticsCopyWithImpl(this._self, this._then);

  final _VideoDiagnostics _self;
  final $Res Function(_VideoDiagnostics) _then;

/// Create a copy of VideoDiagnostics
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? liveEdgeOffsetMs = null,Object? currentBufferSize = null,Object? playingBitrate = null,Object? cumulativeDroppedFrames = null,Object? positionMs = null,Object? durationMs = null,Object? width = null,Object? height = null,}) {
  return _then(_VideoDiagnostics(
liveEdgeOffsetMs: null == liveEdgeOffsetMs ? _self.liveEdgeOffsetMs : liveEdgeOffsetMs // ignore: cast_nullable_to_non_nullable
as int,currentBufferSize: null == currentBufferSize ? _self.currentBufferSize : currentBufferSize // ignore: cast_nullable_to_non_nullable
as int,playingBitrate: null == playingBitrate ? _self.playingBitrate : playingBitrate // ignore: cast_nullable_to_non_nullable
as int,cumulativeDroppedFrames: null == cumulativeDroppedFrames ? _self.cumulativeDroppedFrames : cumulativeDroppedFrames // ignore: cast_nullable_to_non_nullable
as int,positionMs: null == positionMs ? _self.positionMs : positionMs // ignore: cast_nullable_to_non_nullable
as int,durationMs: null == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
