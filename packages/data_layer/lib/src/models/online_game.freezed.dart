// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'online_game.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OnlineGame {

 String get id; String get gameType; OnlineGameStatus get status; String? get whiteId; int get baseSeconds; int get incrementSeconds; String get fen; OnlineGameTurn get turn; int get ply; DateTime get createdAt; String? get blackId; int? get whiteMs; int? get blackMs; DateTime? get lastMoveAt; OnlineGameResult? get result; String? get termination; DateTime? get startedAt; DateTime? get finishedAt;
/// Create a copy of OnlineGame
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnlineGameCopyWith<OnlineGame> get copyWith => _$OnlineGameCopyWithImpl<OnlineGame>(this as OnlineGame, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnlineGame;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnlineGame&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.gameType, _this.gameType) || other.gameType == _this.gameType)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.whiteId, _this.whiteId) || other.whiteId == _this.whiteId)&&(identical(other.baseSeconds, _this.baseSeconds) || other.baseSeconds == _this.baseSeconds)&&(identical(other.incrementSeconds, _this.incrementSeconds) || other.incrementSeconds == _this.incrementSeconds)&&(identical(other.fen, _this.fen) || other.fen == _this.fen)&&(identical(other.turn, _this.turn) || other.turn == _this.turn)&&(identical(other.ply, _this.ply) || other.ply == _this.ply)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.blackId, _this.blackId) || other.blackId == _this.blackId)&&(identical(other.whiteMs, _this.whiteMs) || other.whiteMs == _this.whiteMs)&&(identical(other.blackMs, _this.blackMs) || other.blackMs == _this.blackMs)&&(identical(other.lastMoveAt, _this.lastMoveAt) || other.lastMoveAt == _this.lastMoveAt)&&(identical(other.result, _this.result) || other.result == _this.result)&&(identical(other.termination, _this.termination) || other.termination == _this.termination)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.finishedAt, _this.finishedAt) || other.finishedAt == _this.finishedAt));
}


@override
int get hashCode {
  final _this = this as OnlineGame;
  return Object.hash(runtimeType,_this.id,_this.gameType,_this.status,_this.whiteId,_this.baseSeconds,_this.incrementSeconds,_this.fen,_this.turn,_this.ply,_this.createdAt,_this.blackId,_this.whiteMs,_this.blackMs,_this.lastMoveAt,_this.result,_this.termination,_this.startedAt,_this.finishedAt);
}

@override
String toString() {
  final _this = this as OnlineGame;
  return 'OnlineGame(id: ${_this.id}, gameType: ${_this.gameType}, status: ${_this.status}, whiteId: ${_this.whiteId}, baseSeconds: ${_this.baseSeconds}, incrementSeconds: ${_this.incrementSeconds}, fen: ${_this.fen}, turn: ${_this.turn}, ply: ${_this.ply}, createdAt: ${_this.createdAt}, blackId: ${_this.blackId}, whiteMs: ${_this.whiteMs}, blackMs: ${_this.blackMs}, lastMoveAt: ${_this.lastMoveAt}, result: ${_this.result}, termination: ${_this.termination}, startedAt: ${_this.startedAt}, finishedAt: ${_this.finishedAt})';
}


}

/// @nodoc
abstract mixin class $OnlineGameCopyWith<$Res>  {
  factory $OnlineGameCopyWith(OnlineGame value, $Res Function(OnlineGame) _then) = _$OnlineGameCopyWithImpl;
@useResult
$Res call({
 String id, String gameType, OnlineGameStatus status, String? whiteId, int baseSeconds, int incrementSeconds, String fen, OnlineGameTurn turn, int ply, DateTime createdAt, String? blackId, int? whiteMs, int? blackMs, DateTime? lastMoveAt, OnlineGameResult? result, String? termination, DateTime? startedAt, DateTime? finishedAt
});




}
/// @nodoc
class _$OnlineGameCopyWithImpl<$Res>
    implements $OnlineGameCopyWith<$Res> {
  _$OnlineGameCopyWithImpl(this._self, this._then);

  final OnlineGame _self;
  final $Res Function(OnlineGame) _then;

/// Create a copy of OnlineGame
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gameType = null,Object? status = null,Object? whiteId = freezed,Object? baseSeconds = null,Object? incrementSeconds = null,Object? fen = null,Object? turn = null,Object? ply = null,Object? createdAt = null,Object? blackId = freezed,Object? whiteMs = freezed,Object? blackMs = freezed,Object? lastMoveAt = freezed,Object? result = freezed,Object? termination = freezed,Object? startedAt = freezed,Object? finishedAt = freezed,}) {
  return _then(OnlineGame(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gameType: null == gameType ? _self.gameType : gameType // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OnlineGameStatus,whiteId: freezed == whiteId ? _self.whiteId : whiteId // ignore: cast_nullable_to_non_nullable
as String?,baseSeconds: null == baseSeconds ? _self.baseSeconds : baseSeconds // ignore: cast_nullable_to_non_nullable
as int,incrementSeconds: null == incrementSeconds ? _self.incrementSeconds : incrementSeconds // ignore: cast_nullable_to_non_nullable
as int,fen: null == fen ? _self.fen : fen // ignore: cast_nullable_to_non_nullable
as String,turn: null == turn ? _self.turn : turn // ignore: cast_nullable_to_non_nullable
as OnlineGameTurn,ply: null == ply ? _self.ply : ply // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,blackId: freezed == blackId ? _self.blackId : blackId // ignore: cast_nullable_to_non_nullable
as String?,whiteMs: freezed == whiteMs ? _self.whiteMs : whiteMs // ignore: cast_nullable_to_non_nullable
as int?,blackMs: freezed == blackMs ? _self.blackMs : blackMs // ignore: cast_nullable_to_non_nullable
as int?,lastMoveAt: freezed == lastMoveAt ? _self.lastMoveAt : lastMoveAt // ignore: cast_nullable_to_non_nullable
as DateTime?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as OnlineGameResult?,termination: freezed == termination ? _self.termination : termination // ignore: cast_nullable_to_non_nullable
as String?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,finishedAt: freezed == finishedAt ? _self.finishedAt : finishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [OnlineGame].
extension OnlineGamePatterns on OnlineGame {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnlineGame value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnlineGame() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnlineGame value)  $default,){
final _that = this;
switch (_that) {
case _OnlineGame():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnlineGame value)?  $default,){
final _that = this;
switch (_that) {
case _OnlineGame() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gameType,  OnlineGameStatus status,  String? whiteId,  int baseSeconds,  int incrementSeconds,  String fen,  OnlineGameTurn turn,  int ply,  DateTime createdAt,  String? blackId,  int? whiteMs,  int? blackMs,  DateTime? lastMoveAt,  OnlineGameResult? result,  String? termination,  DateTime? startedAt,  DateTime? finishedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnlineGame() when $default != null:
return $default(_that.id,_that.gameType,_that.status,_that.whiteId,_that.baseSeconds,_that.incrementSeconds,_that.fen,_that.turn,_that.ply,_that.createdAt,_that.blackId,_that.whiteMs,_that.blackMs,_that.lastMoveAt,_that.result,_that.termination,_that.startedAt,_that.finishedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gameType,  OnlineGameStatus status,  String? whiteId,  int baseSeconds,  int incrementSeconds,  String fen,  OnlineGameTurn turn,  int ply,  DateTime createdAt,  String? blackId,  int? whiteMs,  int? blackMs,  DateTime? lastMoveAt,  OnlineGameResult? result,  String? termination,  DateTime? startedAt,  DateTime? finishedAt)  $default,) {final _that = this;
switch (_that) {
case _OnlineGame():
return $default(_that.id,_that.gameType,_that.status,_that.whiteId,_that.baseSeconds,_that.incrementSeconds,_that.fen,_that.turn,_that.ply,_that.createdAt,_that.blackId,_that.whiteMs,_that.blackMs,_that.lastMoveAt,_that.result,_that.termination,_that.startedAt,_that.finishedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gameType,  OnlineGameStatus status,  String? whiteId,  int baseSeconds,  int incrementSeconds,  String fen,  OnlineGameTurn turn,  int ply,  DateTime createdAt,  String? blackId,  int? whiteMs,  int? blackMs,  DateTime? lastMoveAt,  OnlineGameResult? result,  String? termination,  DateTime? startedAt,  DateTime? finishedAt)?  $default,) {final _that = this;
switch (_that) {
case _OnlineGame() when $default != null:
return $default(_that.id,_that.gameType,_that.status,_that.whiteId,_that.baseSeconds,_that.incrementSeconds,_that.fen,_that.turn,_that.ply,_that.createdAt,_that.blackId,_that.whiteMs,_that.blackMs,_that.lastMoveAt,_that.result,_that.termination,_that.startedAt,_that.finishedAt);case _:
  return null;

}
}

}

/// @nodoc


class _OnlineGame extends OnlineGame {
  const _OnlineGame({required this.id, required this.gameType, required this.status, required this.whiteId, required this.baseSeconds, required this.incrementSeconds, required this.fen, required this.turn, required this.ply, required this.createdAt, this.blackId, this.whiteMs, this.blackMs, this.lastMoveAt, this.result, this.termination, this.startedAt, this.finishedAt}): super._();
  

@override final  String id;
@override final  String gameType;
@override final  OnlineGameStatus status;
@override final  String? whiteId;
@override final  int baseSeconds;
@override final  int incrementSeconds;
@override final  String fen;
@override final  OnlineGameTurn turn;
@override final  int ply;
@override final  DateTime createdAt;
@override final  String? blackId;
@override final  int? whiteMs;
@override final  int? blackMs;
@override final  DateTime? lastMoveAt;
@override final  OnlineGameResult? result;
@override final  String? termination;
@override final  DateTime? startedAt;
@override final  DateTime? finishedAt;

/// Create a copy of OnlineGame
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnlineGameCopyWith<_OnlineGame> get copyWith => __$OnlineGameCopyWithImpl<_OnlineGame>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnlineGame&&(identical(other.id, id) || other.id == id)&&(identical(other.gameType, gameType) || other.gameType == gameType)&&(identical(other.status, status) || other.status == status)&&(identical(other.whiteId, whiteId) || other.whiteId == whiteId)&&(identical(other.baseSeconds, baseSeconds) || other.baseSeconds == baseSeconds)&&(identical(other.incrementSeconds, incrementSeconds) || other.incrementSeconds == incrementSeconds)&&(identical(other.fen, fen) || other.fen == fen)&&(identical(other.turn, turn) || other.turn == turn)&&(identical(other.ply, ply) || other.ply == ply)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.blackId, blackId) || other.blackId == blackId)&&(identical(other.whiteMs, whiteMs) || other.whiteMs == whiteMs)&&(identical(other.blackMs, blackMs) || other.blackMs == blackMs)&&(identical(other.lastMoveAt, lastMoveAt) || other.lastMoveAt == lastMoveAt)&&(identical(other.result, result) || other.result == result)&&(identical(other.termination, termination) || other.termination == termination)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.finishedAt, finishedAt) || other.finishedAt == finishedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,gameType,status,whiteId,baseSeconds,incrementSeconds,fen,turn,ply,createdAt,blackId,whiteMs,blackMs,lastMoveAt,result,termination,startedAt,finishedAt);
}

@override
String toString() {
    return 'OnlineGame(id: $id, gameType: $gameType, status: $status, whiteId: $whiteId, baseSeconds: $baseSeconds, incrementSeconds: $incrementSeconds, fen: $fen, turn: $turn, ply: $ply, createdAt: $createdAt, blackId: $blackId, whiteMs: $whiteMs, blackMs: $blackMs, lastMoveAt: $lastMoveAt, result: $result, termination: $termination, startedAt: $startedAt, finishedAt: $finishedAt)';
}


}

/// @nodoc
abstract mixin class _$OnlineGameCopyWith<$Res> implements $OnlineGameCopyWith<$Res> {
  factory _$OnlineGameCopyWith(_OnlineGame value, $Res Function(_OnlineGame) _then) = __$OnlineGameCopyWithImpl;
@override @useResult
$Res call({
 String id, String gameType, OnlineGameStatus status, String? whiteId, int baseSeconds, int incrementSeconds, String fen, OnlineGameTurn turn, int ply, DateTime createdAt, String? blackId, int? whiteMs, int? blackMs, DateTime? lastMoveAt, OnlineGameResult? result, String? termination, DateTime? startedAt, DateTime? finishedAt
});




}
/// @nodoc
class __$OnlineGameCopyWithImpl<$Res>
    implements _$OnlineGameCopyWith<$Res> {
  __$OnlineGameCopyWithImpl(this._self, this._then);

  final _OnlineGame _self;
  final $Res Function(_OnlineGame) _then;

/// Create a copy of OnlineGame
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gameType = null,Object? status = null,Object? whiteId = freezed,Object? baseSeconds = null,Object? incrementSeconds = null,Object? fen = null,Object? turn = null,Object? ply = null,Object? createdAt = null,Object? blackId = freezed,Object? whiteMs = freezed,Object? blackMs = freezed,Object? lastMoveAt = freezed,Object? result = freezed,Object? termination = freezed,Object? startedAt = freezed,Object? finishedAt = freezed,}) {
  return _then(_OnlineGame(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gameType: null == gameType ? _self.gameType : gameType // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OnlineGameStatus,whiteId: freezed == whiteId ? _self.whiteId : whiteId // ignore: cast_nullable_to_non_nullable
as String?,baseSeconds: null == baseSeconds ? _self.baseSeconds : baseSeconds // ignore: cast_nullable_to_non_nullable
as int,incrementSeconds: null == incrementSeconds ? _self.incrementSeconds : incrementSeconds // ignore: cast_nullable_to_non_nullable
as int,fen: null == fen ? _self.fen : fen // ignore: cast_nullable_to_non_nullable
as String,turn: null == turn ? _self.turn : turn // ignore: cast_nullable_to_non_nullable
as OnlineGameTurn,ply: null == ply ? _self.ply : ply // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,blackId: freezed == blackId ? _self.blackId : blackId // ignore: cast_nullable_to_non_nullable
as String?,whiteMs: freezed == whiteMs ? _self.whiteMs : whiteMs // ignore: cast_nullable_to_non_nullable
as int?,blackMs: freezed == blackMs ? _self.blackMs : blackMs // ignore: cast_nullable_to_non_nullable
as int?,lastMoveAt: freezed == lastMoveAt ? _self.lastMoveAt : lastMoveAt // ignore: cast_nullable_to_non_nullable
as DateTime?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as OnlineGameResult?,termination: freezed == termination ? _self.termination : termination // ignore: cast_nullable_to_non_nullable
as String?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,finishedAt: freezed == finishedAt ? _self.finishedAt : finishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$OnlineGameMove {

 String get gameId; int get ply; String get uci; String get san; String get fenAfter; int get whiteMs; int get blackMs;
/// Create a copy of OnlineGameMove
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnlineGameMoveCopyWith<OnlineGameMove> get copyWith => _$OnlineGameMoveCopyWithImpl<OnlineGameMove>(this as OnlineGameMove, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnlineGameMove;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnlineGameMove&&(identical(other.gameId, _this.gameId) || other.gameId == _this.gameId)&&(identical(other.ply, _this.ply) || other.ply == _this.ply)&&(identical(other.uci, _this.uci) || other.uci == _this.uci)&&(identical(other.san, _this.san) || other.san == _this.san)&&(identical(other.fenAfter, _this.fenAfter) || other.fenAfter == _this.fenAfter)&&(identical(other.whiteMs, _this.whiteMs) || other.whiteMs == _this.whiteMs)&&(identical(other.blackMs, _this.blackMs) || other.blackMs == _this.blackMs));
}


@override
int get hashCode {
  final _this = this as OnlineGameMove;
  return Object.hash(runtimeType,_this.gameId,_this.ply,_this.uci,_this.san,_this.fenAfter,_this.whiteMs,_this.blackMs);
}

@override
String toString() {
  final _this = this as OnlineGameMove;
  return 'OnlineGameMove(gameId: ${_this.gameId}, ply: ${_this.ply}, uci: ${_this.uci}, san: ${_this.san}, fenAfter: ${_this.fenAfter}, whiteMs: ${_this.whiteMs}, blackMs: ${_this.blackMs})';
}


}

/// @nodoc
abstract mixin class $OnlineGameMoveCopyWith<$Res>  {
  factory $OnlineGameMoveCopyWith(OnlineGameMove value, $Res Function(OnlineGameMove) _then) = _$OnlineGameMoveCopyWithImpl;
@useResult
$Res call({
 String gameId, int ply, String uci, String san, String fenAfter, int whiteMs, int blackMs
});




}
/// @nodoc
class _$OnlineGameMoveCopyWithImpl<$Res>
    implements $OnlineGameMoveCopyWith<$Res> {
  _$OnlineGameMoveCopyWithImpl(this._self, this._then);

  final OnlineGameMove _self;
  final $Res Function(OnlineGameMove) _then;

/// Create a copy of OnlineGameMove
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gameId = null,Object? ply = null,Object? uci = null,Object? san = null,Object? fenAfter = null,Object? whiteMs = null,Object? blackMs = null,}) {
  return _then(OnlineGameMove(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as String,ply: null == ply ? _self.ply : ply // ignore: cast_nullable_to_non_nullable
as int,uci: null == uci ? _self.uci : uci // ignore: cast_nullable_to_non_nullable
as String,san: null == san ? _self.san : san // ignore: cast_nullable_to_non_nullable
as String,fenAfter: null == fenAfter ? _self.fenAfter : fenAfter // ignore: cast_nullable_to_non_nullable
as String,whiteMs: null == whiteMs ? _self.whiteMs : whiteMs // ignore: cast_nullable_to_non_nullable
as int,blackMs: null == blackMs ? _self.blackMs : blackMs // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OnlineGameMove].
extension OnlineGameMovePatterns on OnlineGameMove {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnlineGameMove value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnlineGameMove() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnlineGameMove value)  $default,){
final _that = this;
switch (_that) {
case _OnlineGameMove():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnlineGameMove value)?  $default,){
final _that = this;
switch (_that) {
case _OnlineGameMove() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String gameId,  int ply,  String uci,  String san,  String fenAfter,  int whiteMs,  int blackMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnlineGameMove() when $default != null:
return $default(_that.gameId,_that.ply,_that.uci,_that.san,_that.fenAfter,_that.whiteMs,_that.blackMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String gameId,  int ply,  String uci,  String san,  String fenAfter,  int whiteMs,  int blackMs)  $default,) {final _that = this;
switch (_that) {
case _OnlineGameMove():
return $default(_that.gameId,_that.ply,_that.uci,_that.san,_that.fenAfter,_that.whiteMs,_that.blackMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String gameId,  int ply,  String uci,  String san,  String fenAfter,  int whiteMs,  int blackMs)?  $default,) {final _that = this;
switch (_that) {
case _OnlineGameMove() when $default != null:
return $default(_that.gameId,_that.ply,_that.uci,_that.san,_that.fenAfter,_that.whiteMs,_that.blackMs);case _:
  return null;

}
}

}

/// @nodoc


class _OnlineGameMove implements OnlineGameMove {
  const _OnlineGameMove({required this.gameId, required this.ply, required this.uci, required this.san, required this.fenAfter, required this.whiteMs, required this.blackMs});
  

@override final  String gameId;
@override final  int ply;
@override final  String uci;
@override final  String san;
@override final  String fenAfter;
@override final  int whiteMs;
@override final  int blackMs;

/// Create a copy of OnlineGameMove
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnlineGameMoveCopyWith<_OnlineGameMove> get copyWith => __$OnlineGameMoveCopyWithImpl<_OnlineGameMove>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnlineGameMove&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.ply, ply) || other.ply == ply)&&(identical(other.uci, uci) || other.uci == uci)&&(identical(other.san, san) || other.san == san)&&(identical(other.fenAfter, fenAfter) || other.fenAfter == fenAfter)&&(identical(other.whiteMs, whiteMs) || other.whiteMs == whiteMs)&&(identical(other.blackMs, blackMs) || other.blackMs == blackMs));
}


@override
int get hashCode {
    return Object.hash(runtimeType,gameId,ply,uci,san,fenAfter,whiteMs,blackMs);
}

@override
String toString() {
    return 'OnlineGameMove(gameId: $gameId, ply: $ply, uci: $uci, san: $san, fenAfter: $fenAfter, whiteMs: $whiteMs, blackMs: $blackMs)';
}


}

/// @nodoc
abstract mixin class _$OnlineGameMoveCopyWith<$Res> implements $OnlineGameMoveCopyWith<$Res> {
  factory _$OnlineGameMoveCopyWith(_OnlineGameMove value, $Res Function(_OnlineGameMove) _then) = __$OnlineGameMoveCopyWithImpl;
@override @useResult
$Res call({
 String gameId, int ply, String uci, String san, String fenAfter, int whiteMs, int blackMs
});




}
/// @nodoc
class __$OnlineGameMoveCopyWithImpl<$Res>
    implements _$OnlineGameMoveCopyWith<$Res> {
  __$OnlineGameMoveCopyWithImpl(this._self, this._then);

  final _OnlineGameMove _self;
  final $Res Function(_OnlineGameMove) _then;

/// Create a copy of OnlineGameMove
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gameId = null,Object? ply = null,Object? uci = null,Object? san = null,Object? fenAfter = null,Object? whiteMs = null,Object? blackMs = null,}) {
  return _then(_OnlineGameMove(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as String,ply: null == ply ? _self.ply : ply // ignore: cast_nullable_to_non_nullable
as int,uci: null == uci ? _self.uci : uci // ignore: cast_nullable_to_non_nullable
as String,san: null == san ? _self.san : san // ignore: cast_nullable_to_non_nullable
as String,fenAfter: null == fenAfter ? _self.fenAfter : fenAfter // ignore: cast_nullable_to_non_nullable
as String,whiteMs: null == whiteMs ? _self.whiteMs : whiteMs // ignore: cast_nullable_to_non_nullable
as int,blackMs: null == blackMs ? _self.blackMs : blackMs // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$OnlinePlayerSummary {

 String get id; String get username; String get displayName; String? get avatarUrl; String? get country;
/// Create a copy of OnlinePlayerSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnlinePlayerSummaryCopyWith<OnlinePlayerSummary> get copyWith => _$OnlinePlayerSummaryCopyWithImpl<OnlinePlayerSummary>(this as OnlinePlayerSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnlinePlayerSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnlinePlayerSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.avatarUrl, _this.avatarUrl) || other.avatarUrl == _this.avatarUrl)&&(identical(other.country, _this.country) || other.country == _this.country));
}


@override
int get hashCode {
  final _this = this as OnlinePlayerSummary;
  return Object.hash(runtimeType,_this.id,_this.username,_this.displayName,_this.avatarUrl,_this.country);
}

@override
String toString() {
  final _this = this as OnlinePlayerSummary;
  return 'OnlinePlayerSummary(id: ${_this.id}, username: ${_this.username}, displayName: ${_this.displayName}, avatarUrl: ${_this.avatarUrl}, country: ${_this.country})';
}


}

/// @nodoc
abstract mixin class $OnlinePlayerSummaryCopyWith<$Res>  {
  factory $OnlinePlayerSummaryCopyWith(OnlinePlayerSummary value, $Res Function(OnlinePlayerSummary) _then) = _$OnlinePlayerSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String username, String displayName, String? avatarUrl, String? country
});




}
/// @nodoc
class _$OnlinePlayerSummaryCopyWithImpl<$Res>
    implements $OnlinePlayerSummaryCopyWith<$Res> {
  _$OnlinePlayerSummaryCopyWithImpl(this._self, this._then);

  final OnlinePlayerSummary _self;
  final $Res Function(OnlinePlayerSummary) _then;

/// Create a copy of OnlinePlayerSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? displayName = null,Object? avatarUrl = freezed,Object? country = freezed,}) {
  return _then(OnlinePlayerSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OnlinePlayerSummary].
extension OnlinePlayerSummaryPatterns on OnlinePlayerSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnlinePlayerSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnlinePlayerSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnlinePlayerSummary value)  $default,){
final _that = this;
switch (_that) {
case _OnlinePlayerSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnlinePlayerSummary value)?  $default,){
final _that = this;
switch (_that) {
case _OnlinePlayerSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String username,  String displayName,  String? avatarUrl,  String? country)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnlinePlayerSummary() when $default != null:
return $default(_that.id,_that.username,_that.displayName,_that.avatarUrl,_that.country);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String username,  String displayName,  String? avatarUrl,  String? country)  $default,) {final _that = this;
switch (_that) {
case _OnlinePlayerSummary():
return $default(_that.id,_that.username,_that.displayName,_that.avatarUrl,_that.country);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String username,  String displayName,  String? avatarUrl,  String? country)?  $default,) {final _that = this;
switch (_that) {
case _OnlinePlayerSummary() when $default != null:
return $default(_that.id,_that.username,_that.displayName,_that.avatarUrl,_that.country);case _:
  return null;

}
}

}

/// @nodoc


class _OnlinePlayerSummary implements OnlinePlayerSummary {
  const _OnlinePlayerSummary({required this.id, required this.username, required this.displayName, this.avatarUrl, this.country});
  

@override final  String id;
@override final  String username;
@override final  String displayName;
@override final  String? avatarUrl;
@override final  String? country;

/// Create a copy of OnlinePlayerSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnlinePlayerSummaryCopyWith<_OnlinePlayerSummary> get copyWith => __$OnlinePlayerSummaryCopyWithImpl<_OnlinePlayerSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnlinePlayerSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.country, country) || other.country == country));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,username,displayName,avatarUrl,country);
}

@override
String toString() {
    return 'OnlinePlayerSummary(id: $id, username: $username, displayName: $displayName, avatarUrl: $avatarUrl, country: $country)';
}


}

/// @nodoc
abstract mixin class _$OnlinePlayerSummaryCopyWith<$Res> implements $OnlinePlayerSummaryCopyWith<$Res> {
  factory _$OnlinePlayerSummaryCopyWith(_OnlinePlayerSummary value, $Res Function(_OnlinePlayerSummary) _then) = __$OnlinePlayerSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String username, String displayName, String? avatarUrl, String? country
});




}
/// @nodoc
class __$OnlinePlayerSummaryCopyWithImpl<$Res>
    implements _$OnlinePlayerSummaryCopyWith<$Res> {
  __$OnlinePlayerSummaryCopyWithImpl(this._self, this._then);

  final _OnlinePlayerSummary _self;
  final $Res Function(_OnlinePlayerSummary) _then;

/// Create a copy of OnlinePlayerSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? displayName = null,Object? avatarUrl = freezed,Object? country = freezed,}) {
  return _then(_OnlinePlayerSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$OnlineGameActionResult {

 OnlineGameStatus get status; bool? get accepted; int? get ply; OnlineGameResult? get result; String? get termination; int? get whiteMs; int? get blackMs;
/// Create a copy of OnlineGameActionResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnlineGameActionResultCopyWith<OnlineGameActionResult> get copyWith => _$OnlineGameActionResultCopyWithImpl<OnlineGameActionResult>(this as OnlineGameActionResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnlineGameActionResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnlineGameActionResult&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.accepted, _this.accepted) || other.accepted == _this.accepted)&&(identical(other.ply, _this.ply) || other.ply == _this.ply)&&(identical(other.result, _this.result) || other.result == _this.result)&&(identical(other.termination, _this.termination) || other.termination == _this.termination)&&(identical(other.whiteMs, _this.whiteMs) || other.whiteMs == _this.whiteMs)&&(identical(other.blackMs, _this.blackMs) || other.blackMs == _this.blackMs));
}


@override
int get hashCode {
  final _this = this as OnlineGameActionResult;
  return Object.hash(runtimeType,_this.status,_this.accepted,_this.ply,_this.result,_this.termination,_this.whiteMs,_this.blackMs);
}

@override
String toString() {
  final _this = this as OnlineGameActionResult;
  return 'OnlineGameActionResult(status: ${_this.status}, accepted: ${_this.accepted}, ply: ${_this.ply}, result: ${_this.result}, termination: ${_this.termination}, whiteMs: ${_this.whiteMs}, blackMs: ${_this.blackMs})';
}


}

/// @nodoc
abstract mixin class $OnlineGameActionResultCopyWith<$Res>  {
  factory $OnlineGameActionResultCopyWith(OnlineGameActionResult value, $Res Function(OnlineGameActionResult) _then) = _$OnlineGameActionResultCopyWithImpl;
@useResult
$Res call({
 OnlineGameStatus status, bool? accepted, int? ply, OnlineGameResult? result, String? termination, int? whiteMs, int? blackMs
});




}
/// @nodoc
class _$OnlineGameActionResultCopyWithImpl<$Res>
    implements $OnlineGameActionResultCopyWith<$Res> {
  _$OnlineGameActionResultCopyWithImpl(this._self, this._then);

  final OnlineGameActionResult _self;
  final $Res Function(OnlineGameActionResult) _then;

/// Create a copy of OnlineGameActionResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? accepted = freezed,Object? ply = freezed,Object? result = freezed,Object? termination = freezed,Object? whiteMs = freezed,Object? blackMs = freezed,}) {
  return _then(OnlineGameActionResult(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OnlineGameStatus,accepted: freezed == accepted ? _self.accepted : accepted // ignore: cast_nullable_to_non_nullable
as bool?,ply: freezed == ply ? _self.ply : ply // ignore: cast_nullable_to_non_nullable
as int?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as OnlineGameResult?,termination: freezed == termination ? _self.termination : termination // ignore: cast_nullable_to_non_nullable
as String?,whiteMs: freezed == whiteMs ? _self.whiteMs : whiteMs // ignore: cast_nullable_to_non_nullable
as int?,blackMs: freezed == blackMs ? _self.blackMs : blackMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [OnlineGameActionResult].
extension OnlineGameActionResultPatterns on OnlineGameActionResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnlineGameActionResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnlineGameActionResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnlineGameActionResult value)  $default,){
final _that = this;
switch (_that) {
case _OnlineGameActionResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnlineGameActionResult value)?  $default,){
final _that = this;
switch (_that) {
case _OnlineGameActionResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OnlineGameStatus status,  bool? accepted,  int? ply,  OnlineGameResult? result,  String? termination,  int? whiteMs,  int? blackMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnlineGameActionResult() when $default != null:
return $default(_that.status,_that.accepted,_that.ply,_that.result,_that.termination,_that.whiteMs,_that.blackMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OnlineGameStatus status,  bool? accepted,  int? ply,  OnlineGameResult? result,  String? termination,  int? whiteMs,  int? blackMs)  $default,) {final _that = this;
switch (_that) {
case _OnlineGameActionResult():
return $default(_that.status,_that.accepted,_that.ply,_that.result,_that.termination,_that.whiteMs,_that.blackMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OnlineGameStatus status,  bool? accepted,  int? ply,  OnlineGameResult? result,  String? termination,  int? whiteMs,  int? blackMs)?  $default,) {final _that = this;
switch (_that) {
case _OnlineGameActionResult() when $default != null:
return $default(_that.status,_that.accepted,_that.ply,_that.result,_that.termination,_that.whiteMs,_that.blackMs);case _:
  return null;

}
}

}

/// @nodoc


class _OnlineGameActionResult implements OnlineGameActionResult {
  const _OnlineGameActionResult({required this.status, this.accepted, this.ply, this.result, this.termination, this.whiteMs, this.blackMs});
  

@override final  OnlineGameStatus status;
@override final  bool? accepted;
@override final  int? ply;
@override final  OnlineGameResult? result;
@override final  String? termination;
@override final  int? whiteMs;
@override final  int? blackMs;

/// Create a copy of OnlineGameActionResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnlineGameActionResultCopyWith<_OnlineGameActionResult> get copyWith => __$OnlineGameActionResultCopyWithImpl<_OnlineGameActionResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnlineGameActionResult&&(identical(other.status, status) || other.status == status)&&(identical(other.accepted, accepted) || other.accepted == accepted)&&(identical(other.ply, ply) || other.ply == ply)&&(identical(other.result, result) || other.result == result)&&(identical(other.termination, termination) || other.termination == termination)&&(identical(other.whiteMs, whiteMs) || other.whiteMs == whiteMs)&&(identical(other.blackMs, blackMs) || other.blackMs == blackMs));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,accepted,ply,result,termination,whiteMs,blackMs);
}

@override
String toString() {
    return 'OnlineGameActionResult(status: $status, accepted: $accepted, ply: $ply, result: $result, termination: $termination, whiteMs: $whiteMs, blackMs: $blackMs)';
}


}

/// @nodoc
abstract mixin class _$OnlineGameActionResultCopyWith<$Res> implements $OnlineGameActionResultCopyWith<$Res> {
  factory _$OnlineGameActionResultCopyWith(_OnlineGameActionResult value, $Res Function(_OnlineGameActionResult) _then) = __$OnlineGameActionResultCopyWithImpl;
@override @useResult
$Res call({
 OnlineGameStatus status, bool? accepted, int? ply, OnlineGameResult? result, String? termination, int? whiteMs, int? blackMs
});




}
/// @nodoc
class __$OnlineGameActionResultCopyWithImpl<$Res>
    implements _$OnlineGameActionResultCopyWith<$Res> {
  __$OnlineGameActionResultCopyWithImpl(this._self, this._then);

  final _OnlineGameActionResult _self;
  final $Res Function(_OnlineGameActionResult) _then;

/// Create a copy of OnlineGameActionResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? accepted = freezed,Object? ply = freezed,Object? result = freezed,Object? termination = freezed,Object? whiteMs = freezed,Object? blackMs = freezed,}) {
  return _then(_OnlineGameActionResult(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OnlineGameStatus,accepted: freezed == accepted ? _self.accepted : accepted // ignore: cast_nullable_to_non_nullable
as bool?,ply: freezed == ply ? _self.ply : ply // ignore: cast_nullable_to_non_nullable
as int?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as OnlineGameResult?,termination: freezed == termination ? _self.termination : termination // ignore: cast_nullable_to_non_nullable
as String?,whiteMs: freezed == whiteMs ? _self.whiteMs : whiteMs // ignore: cast_nullable_to_non_nullable
as int?,blackMs: freezed == blackMs ? _self.blackMs : blackMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
