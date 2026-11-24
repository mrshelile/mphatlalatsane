// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GameSettings {

 String get whiteName; String get blackName;/// 0 = untimed.
 int get timeMinutes;/// Seconds added after every move.
 int get incrementSeconds;/// Rotate black's pieces 180° so the player sitting opposite reads them.
 bool get rotateBlackPieces; bool get showLegalMoves;
/// Create a copy of GameSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameSettingsCopyWith<GameSettings> get copyWith => _$GameSettingsCopyWithImpl<GameSettings>(this as GameSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GameSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameSettings&&(identical(other.whiteName, _this.whiteName) || other.whiteName == _this.whiteName)&&(identical(other.blackName, _this.blackName) || other.blackName == _this.blackName)&&(identical(other.timeMinutes, _this.timeMinutes) || other.timeMinutes == _this.timeMinutes)&&(identical(other.incrementSeconds, _this.incrementSeconds) || other.incrementSeconds == _this.incrementSeconds)&&(identical(other.rotateBlackPieces, _this.rotateBlackPieces) || other.rotateBlackPieces == _this.rotateBlackPieces)&&(identical(other.showLegalMoves, _this.showLegalMoves) || other.showLegalMoves == _this.showLegalMoves));
}


@override
int get hashCode {
  final _this = this as GameSettings;
  return Object.hash(runtimeType,_this.whiteName,_this.blackName,_this.timeMinutes,_this.incrementSeconds,_this.rotateBlackPieces,_this.showLegalMoves);
}

@override
String toString() {
  final _this = this as GameSettings;
  return 'GameSettings(whiteName: ${_this.whiteName}, blackName: ${_this.blackName}, timeMinutes: ${_this.timeMinutes}, incrementSeconds: ${_this.incrementSeconds}, rotateBlackPieces: ${_this.rotateBlackPieces}, showLegalMoves: ${_this.showLegalMoves})';
}


}

/// @nodoc
abstract mixin class $GameSettingsCopyWith<$Res>  {
  factory $GameSettingsCopyWith(GameSettings value, $Res Function(GameSettings) _then) = _$GameSettingsCopyWithImpl;
@useResult
$Res call({
 String whiteName, String blackName, int timeMinutes, int incrementSeconds, bool rotateBlackPieces, bool showLegalMoves
});




}
/// @nodoc
class _$GameSettingsCopyWithImpl<$Res>
    implements $GameSettingsCopyWith<$Res> {
  _$GameSettingsCopyWithImpl(this._self, this._then);

  final GameSettings _self;
  final $Res Function(GameSettings) _then;

/// Create a copy of GameSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? whiteName = null,Object? blackName = null,Object? timeMinutes = null,Object? incrementSeconds = null,Object? rotateBlackPieces = null,Object? showLegalMoves = null,}) {
  return _then(GameSettings(
whiteName: null == whiteName ? _self.whiteName : whiteName // ignore: cast_nullable_to_non_nullable
as String,blackName: null == blackName ? _self.blackName : blackName // ignore: cast_nullable_to_non_nullable
as String,timeMinutes: null == timeMinutes ? _self.timeMinutes : timeMinutes // ignore: cast_nullable_to_non_nullable
as int,incrementSeconds: null == incrementSeconds ? _self.incrementSeconds : incrementSeconds // ignore: cast_nullable_to_non_nullable
as int,rotateBlackPieces: null == rotateBlackPieces ? _self.rotateBlackPieces : rotateBlackPieces // ignore: cast_nullable_to_non_nullable
as bool,showLegalMoves: null == showLegalMoves ? _self.showLegalMoves : showLegalMoves // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [GameSettings].
extension GameSettingsPatterns on GameSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameSettings value)  $default,){
final _that = this;
switch (_that) {
case _GameSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameSettings value)?  $default,){
final _that = this;
switch (_that) {
case _GameSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String whiteName,  String blackName,  int timeMinutes,  int incrementSeconds,  bool rotateBlackPieces,  bool showLegalMoves)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameSettings() when $default != null:
return $default(_that.whiteName,_that.blackName,_that.timeMinutes,_that.incrementSeconds,_that.rotateBlackPieces,_that.showLegalMoves);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String whiteName,  String blackName,  int timeMinutes,  int incrementSeconds,  bool rotateBlackPieces,  bool showLegalMoves)  $default,) {final _that = this;
switch (_that) {
case _GameSettings():
return $default(_that.whiteName,_that.blackName,_that.timeMinutes,_that.incrementSeconds,_that.rotateBlackPieces,_that.showLegalMoves);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String whiteName,  String blackName,  int timeMinutes,  int incrementSeconds,  bool rotateBlackPieces,  bool showLegalMoves)?  $default,) {final _that = this;
switch (_that) {
case _GameSettings() when $default != null:
return $default(_that.whiteName,_that.blackName,_that.timeMinutes,_that.incrementSeconds,_that.rotateBlackPieces,_that.showLegalMoves);case _:
  return null;

}
}

}

/// @nodoc


class _GameSettings implements GameSettings {
  const _GameSettings({this.whiteName = 'Player 1', this.blackName = 'Player 2', this.timeMinutes = 10, this.incrementSeconds = 0, this.rotateBlackPieces = true, this.showLegalMoves = true});
  

@override@JsonKey() final  String whiteName;
@override@JsonKey() final  String blackName;
/// 0 = untimed.
@override@JsonKey() final  int timeMinutes;
/// Seconds added after every move.
@override@JsonKey() final  int incrementSeconds;
/// Rotate black's pieces 180° so the player sitting opposite reads them.
@override@JsonKey() final  bool rotateBlackPieces;
@override@JsonKey() final  bool showLegalMoves;

/// Create a copy of GameSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameSettingsCopyWith<_GameSettings> get copyWith => __$GameSettingsCopyWithImpl<_GameSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameSettings&&(identical(other.whiteName, whiteName) || other.whiteName == whiteName)&&(identical(other.blackName, blackName) || other.blackName == blackName)&&(identical(other.timeMinutes, timeMinutes) || other.timeMinutes == timeMinutes)&&(identical(other.incrementSeconds, incrementSeconds) || other.incrementSeconds == incrementSeconds)&&(identical(other.rotateBlackPieces, rotateBlackPieces) || other.rotateBlackPieces == rotateBlackPieces)&&(identical(other.showLegalMoves, showLegalMoves) || other.showLegalMoves == showLegalMoves));
}


@override
int get hashCode {
    return Object.hash(runtimeType,whiteName,blackName,timeMinutes,incrementSeconds,rotateBlackPieces,showLegalMoves);
}

@override
String toString() {
    return 'GameSettings(whiteName: $whiteName, blackName: $blackName, timeMinutes: $timeMinutes, incrementSeconds: $incrementSeconds, rotateBlackPieces: $rotateBlackPieces, showLegalMoves: $showLegalMoves)';
}


}

/// @nodoc
abstract mixin class _$GameSettingsCopyWith<$Res> implements $GameSettingsCopyWith<$Res> {
  factory _$GameSettingsCopyWith(_GameSettings value, $Res Function(_GameSettings) _then) = __$GameSettingsCopyWithImpl;
@override @useResult
$Res call({
 String whiteName, String blackName, int timeMinutes, int incrementSeconds, bool rotateBlackPieces, bool showLegalMoves
});




}
/// @nodoc
class __$GameSettingsCopyWithImpl<$Res>
    implements _$GameSettingsCopyWith<$Res> {
  __$GameSettingsCopyWithImpl(this._self, this._then);

  final _GameSettings _self;
  final $Res Function(_GameSettings) _then;

/// Create a copy of GameSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? whiteName = null,Object? blackName = null,Object? timeMinutes = null,Object? incrementSeconds = null,Object? rotateBlackPieces = null,Object? showLegalMoves = null,}) {
  return _then(_GameSettings(
whiteName: null == whiteName ? _self.whiteName : whiteName // ignore: cast_nullable_to_non_nullable
as String,blackName: null == blackName ? _self.blackName : blackName // ignore: cast_nullable_to_non_nullable
as String,timeMinutes: null == timeMinutes ? _self.timeMinutes : timeMinutes // ignore: cast_nullable_to_non_nullable
as int,incrementSeconds: null == incrementSeconds ? _self.incrementSeconds : incrementSeconds // ignore: cast_nullable_to_non_nullable
as int,rotateBlackPieces: null == rotateBlackPieces ? _self.rotateBlackPieces : rotateBlackPieces // ignore: cast_nullable_to_non_nullable
as bool,showLegalMoves: null == showLegalMoves ? _self.showLegalMoves : showLegalMoves // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
