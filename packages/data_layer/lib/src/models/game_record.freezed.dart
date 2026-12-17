// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GameRecord {

 int? get id; String get whiteName; String get blackName;/// '1-0', '0-1' or '1/2-1/2'.
 String get result;/// Name of the engine `GameOutcome` (checkmate, timeout, ...).
 String get outcome; List<String> get moves; DateTime get playedAt; int get timeControlSeconds; String? get onlineGameId;
/// Create a copy of GameRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameRecordCopyWith<GameRecord> get copyWith => _$GameRecordCopyWithImpl<GameRecord>(this as GameRecord, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GameRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameRecord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.whiteName, _this.whiteName) || other.whiteName == _this.whiteName)&&(identical(other.blackName, _this.blackName) || other.blackName == _this.blackName)&&(identical(other.result, _this.result) || other.result == _this.result)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&const DeepCollectionEquality().equals(other.moves, _this.moves)&&(identical(other.playedAt, _this.playedAt) || other.playedAt == _this.playedAt)&&(identical(other.timeControlSeconds, _this.timeControlSeconds) || other.timeControlSeconds == _this.timeControlSeconds)&&(identical(other.onlineGameId, _this.onlineGameId) || other.onlineGameId == _this.onlineGameId));
}


@override
int get hashCode {
  final _this = this as GameRecord;
  return Object.hash(runtimeType,_this.id,_this.whiteName,_this.blackName,_this.result,_this.outcome,const DeepCollectionEquality().hash(_this.moves),_this.playedAt,_this.timeControlSeconds,_this.onlineGameId);
}

@override
String toString() {
  final _this = this as GameRecord;
  return 'GameRecord(id: ${_this.id}, whiteName: ${_this.whiteName}, blackName: ${_this.blackName}, result: ${_this.result}, outcome: ${_this.outcome}, moves: ${_this.moves}, playedAt: ${_this.playedAt}, timeControlSeconds: ${_this.timeControlSeconds}, onlineGameId: ${_this.onlineGameId})';
}


}

/// @nodoc
abstract mixin class $GameRecordCopyWith<$Res>  {
  factory $GameRecordCopyWith(GameRecord value, $Res Function(GameRecord) _then) = _$GameRecordCopyWithImpl;
@useResult
$Res call({
 int? id, String whiteName, String blackName, String result, String outcome, List<String> moves, DateTime playedAt, int timeControlSeconds, String? onlineGameId
});




}
/// @nodoc
class _$GameRecordCopyWithImpl<$Res>
    implements $GameRecordCopyWith<$Res> {
  _$GameRecordCopyWithImpl(this._self, this._then);

  final GameRecord _self;
  final $Res Function(GameRecord) _then;

/// Create a copy of GameRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? whiteName = null,Object? blackName = null,Object? result = null,Object? outcome = null,Object? moves = null,Object? playedAt = null,Object? timeControlSeconds = null,Object? onlineGameId = freezed,}) {
  return _then(GameRecord(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,whiteName: null == whiteName ? _self.whiteName : whiteName // ignore: cast_nullable_to_non_nullable
as String,blackName: null == blackName ? _self.blackName : blackName // ignore: cast_nullable_to_non_nullable
as String,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,moves: null == moves ? _self.moves : moves // ignore: cast_nullable_to_non_nullable
as List<String>,playedAt: null == playedAt ? _self.playedAt : playedAt // ignore: cast_nullable_to_non_nullable
as DateTime,timeControlSeconds: null == timeControlSeconds ? _self.timeControlSeconds : timeControlSeconds // ignore: cast_nullable_to_non_nullable
as int,onlineGameId: freezed == onlineGameId ? _self.onlineGameId : onlineGameId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GameRecord].
extension GameRecordPatterns on GameRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameRecord value)  $default,){
final _that = this;
switch (_that) {
case _GameRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameRecord value)?  $default,){
final _that = this;
switch (_that) {
case _GameRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String whiteName,  String blackName,  String result,  String outcome,  List<String> moves,  DateTime playedAt,  int timeControlSeconds,  String? onlineGameId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameRecord() when $default != null:
return $default(_that.id,_that.whiteName,_that.blackName,_that.result,_that.outcome,_that.moves,_that.playedAt,_that.timeControlSeconds,_that.onlineGameId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String whiteName,  String blackName,  String result,  String outcome,  List<String> moves,  DateTime playedAt,  int timeControlSeconds,  String? onlineGameId)  $default,) {final _that = this;
switch (_that) {
case _GameRecord():
return $default(_that.id,_that.whiteName,_that.blackName,_that.result,_that.outcome,_that.moves,_that.playedAt,_that.timeControlSeconds,_that.onlineGameId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String whiteName,  String blackName,  String result,  String outcome,  List<String> moves,  DateTime playedAt,  int timeControlSeconds,  String? onlineGameId)?  $default,) {final _that = this;
switch (_that) {
case _GameRecord() when $default != null:
return $default(_that.id,_that.whiteName,_that.blackName,_that.result,_that.outcome,_that.moves,_that.playedAt,_that.timeControlSeconds,_that.onlineGameId);case _:
  return null;

}
}

}

/// @nodoc


class _GameRecord implements GameRecord {
  const _GameRecord({this.id, required this.whiteName, required this.blackName, required this.result, required this.outcome, required  List<String> moves, required this.playedAt, required this.timeControlSeconds, this.onlineGameId}): _moves = moves;
  

@override final  int? id;
@override final  String whiteName;
@override final  String blackName;
/// '1-0', '0-1' or '1/2-1/2'.
@override final  String result;
/// Name of the engine `GameOutcome` (checkmate, timeout, ...).
@override final  String outcome;
 final  List<String> _moves;
@override List<String> get moves {
  if (_moves is EqualUnmodifiableListView) return _moves;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_moves);
}

@override final  DateTime playedAt;
@override final  int timeControlSeconds;
@override final  String? onlineGameId;

/// Create a copy of GameRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameRecordCopyWith<_GameRecord> get copyWith => __$GameRecordCopyWithImpl<_GameRecord>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.whiteName, whiteName) || other.whiteName == whiteName)&&(identical(other.blackName, blackName) || other.blackName == blackName)&&(identical(other.result, result) || other.result == result)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&const DeepCollectionEquality().equals(other.moves, _moves)&&(identical(other.playedAt, playedAt) || other.playedAt == playedAt)&&(identical(other.timeControlSeconds, timeControlSeconds) || other.timeControlSeconds == timeControlSeconds)&&(identical(other.onlineGameId, onlineGameId) || other.onlineGameId == onlineGameId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,whiteName,blackName,result,outcome,const DeepCollectionEquality().hash(_moves),playedAt,timeControlSeconds,onlineGameId);
}

@override
String toString() {
    return 'GameRecord(id: $id, whiteName: $whiteName, blackName: $blackName, result: $result, outcome: $outcome, moves: $moves, playedAt: $playedAt, timeControlSeconds: $timeControlSeconds, onlineGameId: $onlineGameId)';
}


}

/// @nodoc
abstract mixin class _$GameRecordCopyWith<$Res> implements $GameRecordCopyWith<$Res> {
  factory _$GameRecordCopyWith(_GameRecord value, $Res Function(_GameRecord) _then) = __$GameRecordCopyWithImpl;
@override @useResult
$Res call({
 int? id, String whiteName, String blackName, String result, String outcome, List<String> moves, DateTime playedAt, int timeControlSeconds, String? onlineGameId
});




}
/// @nodoc
class __$GameRecordCopyWithImpl<$Res>
    implements _$GameRecordCopyWith<$Res> {
  __$GameRecordCopyWithImpl(this._self, this._then);

  final _GameRecord _self;
  final $Res Function(_GameRecord) _then;

/// Create a copy of GameRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? whiteName = null,Object? blackName = null,Object? result = null,Object? outcome = null,Object? moves = null,Object? playedAt = null,Object? timeControlSeconds = null,Object? onlineGameId = freezed,}) {
  return _then(_GameRecord(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,whiteName: null == whiteName ? _self.whiteName : whiteName // ignore: cast_nullable_to_non_nullable
as String,blackName: null == blackName ? _self.blackName : blackName // ignore: cast_nullable_to_non_nullable
as String,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,moves: null == moves ? _self._moves : moves // ignore: cast_nullable_to_non_nullable
as List<String>,playedAt: null == playedAt ? _self.playedAt : playedAt // ignore: cast_nullable_to_non_nullable
as DateTime,timeControlSeconds: null == timeControlSeconds ? _self.timeControlSeconds : timeControlSeconds // ignore: cast_nullable_to_non_nullable
as int,onlineGameId: freezed == onlineGameId ? _self.onlineGameId : onlineGameId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
