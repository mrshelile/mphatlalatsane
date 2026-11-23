// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chess_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChessState {

 Position get position; String get whiteName; String get blackName; int get timeControlSeconds; int get whiteSeconds; int get blackSeconds; List<String> get san; List<String> get positionKeys;/// Black pieces captured by White.
 List<Piece> get capturedByWhite;/// White pieces captured by Black.
 List<Piece> get capturedByBlack; int? get selected; List<Move> get legalMoves; Move? get lastMove; List<Move> get promotionMoves; GameOutcome get outcome; PieceColor? get winner; bool get saveFailed;
/// Create a copy of ChessState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChessStateCopyWith<ChessState> get copyWith => _$ChessStateCopyWithImpl<ChessState>(this as ChessState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChessState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChessState&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.whiteName, _this.whiteName) || other.whiteName == _this.whiteName)&&(identical(other.blackName, _this.blackName) || other.blackName == _this.blackName)&&(identical(other.timeControlSeconds, _this.timeControlSeconds) || other.timeControlSeconds == _this.timeControlSeconds)&&(identical(other.whiteSeconds, _this.whiteSeconds) || other.whiteSeconds == _this.whiteSeconds)&&(identical(other.blackSeconds, _this.blackSeconds) || other.blackSeconds == _this.blackSeconds)&&const DeepCollectionEquality().equals(other.san, _this.san)&&const DeepCollectionEquality().equals(other.positionKeys, _this.positionKeys)&&const DeepCollectionEquality().equals(other.capturedByWhite, _this.capturedByWhite)&&const DeepCollectionEquality().equals(other.capturedByBlack, _this.capturedByBlack)&&(identical(other.selected, _this.selected) || other.selected == _this.selected)&&const DeepCollectionEquality().equals(other.legalMoves, _this.legalMoves)&&(identical(other.lastMove, _this.lastMove) || other.lastMove == _this.lastMove)&&const DeepCollectionEquality().equals(other.promotionMoves, _this.promotionMoves)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.winner, _this.winner) || other.winner == _this.winner)&&(identical(other.saveFailed, _this.saveFailed) || other.saveFailed == _this.saveFailed));
}


@override
int get hashCode {
  final _this = this as ChessState;
  return Object.hash(runtimeType,_this.position,_this.whiteName,_this.blackName,_this.timeControlSeconds,_this.whiteSeconds,_this.blackSeconds,const DeepCollectionEquality().hash(_this.san),const DeepCollectionEquality().hash(_this.positionKeys),const DeepCollectionEquality().hash(_this.capturedByWhite),const DeepCollectionEquality().hash(_this.capturedByBlack),_this.selected,const DeepCollectionEquality().hash(_this.legalMoves),_this.lastMove,const DeepCollectionEquality().hash(_this.promotionMoves),_this.outcome,_this.winner,_this.saveFailed);
}

@override
String toString() {
  final _this = this as ChessState;
  return 'ChessState(position: ${_this.position}, whiteName: ${_this.whiteName}, blackName: ${_this.blackName}, timeControlSeconds: ${_this.timeControlSeconds}, whiteSeconds: ${_this.whiteSeconds}, blackSeconds: ${_this.blackSeconds}, san: ${_this.san}, positionKeys: ${_this.positionKeys}, capturedByWhite: ${_this.capturedByWhite}, capturedByBlack: ${_this.capturedByBlack}, selected: ${_this.selected}, legalMoves: ${_this.legalMoves}, lastMove: ${_this.lastMove}, promotionMoves: ${_this.promotionMoves}, outcome: ${_this.outcome}, winner: ${_this.winner}, saveFailed: ${_this.saveFailed})';
}


}

/// @nodoc
abstract mixin class $ChessStateCopyWith<$Res>  {
  factory $ChessStateCopyWith(ChessState value, $Res Function(ChessState) _then) = _$ChessStateCopyWithImpl;
@useResult
$Res call({
 Position position, String whiteName, String blackName, int timeControlSeconds, int whiteSeconds, int blackSeconds, List<String> san, List<String> positionKeys, List<Piece> capturedByWhite, List<Piece> capturedByBlack, int? selected, List<Move> legalMoves, Move? lastMove, List<Move> promotionMoves, GameOutcome outcome, PieceColor? winner, bool saveFailed
});




}
/// @nodoc
class _$ChessStateCopyWithImpl<$Res>
    implements $ChessStateCopyWith<$Res> {
  _$ChessStateCopyWithImpl(this._self, this._then);

  final ChessState _self;
  final $Res Function(ChessState) _then;

/// Create a copy of ChessState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? position = null,Object? whiteName = null,Object? blackName = null,Object? timeControlSeconds = null,Object? whiteSeconds = null,Object? blackSeconds = null,Object? san = null,Object? positionKeys = null,Object? capturedByWhite = null,Object? capturedByBlack = null,Object? selected = freezed,Object? legalMoves = null,Object? lastMove = freezed,Object? promotionMoves = null,Object? outcome = null,Object? winner = freezed,Object? saveFailed = null,}) {
  return _then(ChessState(
position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Position,whiteName: null == whiteName ? _self.whiteName : whiteName // ignore: cast_nullable_to_non_nullable
as String,blackName: null == blackName ? _self.blackName : blackName // ignore: cast_nullable_to_non_nullable
as String,timeControlSeconds: null == timeControlSeconds ? _self.timeControlSeconds : timeControlSeconds // ignore: cast_nullable_to_non_nullable
as int,whiteSeconds: null == whiteSeconds ? _self.whiteSeconds : whiteSeconds // ignore: cast_nullable_to_non_nullable
as int,blackSeconds: null == blackSeconds ? _self.blackSeconds : blackSeconds // ignore: cast_nullable_to_non_nullable
as int,san: null == san ? _self.san : san // ignore: cast_nullable_to_non_nullable
as List<String>,positionKeys: null == positionKeys ? _self.positionKeys : positionKeys // ignore: cast_nullable_to_non_nullable
as List<String>,capturedByWhite: null == capturedByWhite ? _self.capturedByWhite : capturedByWhite // ignore: cast_nullable_to_non_nullable
as List<Piece>,capturedByBlack: null == capturedByBlack ? _self.capturedByBlack : capturedByBlack // ignore: cast_nullable_to_non_nullable
as List<Piece>,selected: freezed == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as int?,legalMoves: null == legalMoves ? _self.legalMoves : legalMoves // ignore: cast_nullable_to_non_nullable
as List<Move>,lastMove: freezed == lastMove ? _self.lastMove : lastMove // ignore: cast_nullable_to_non_nullable
as Move?,promotionMoves: null == promotionMoves ? _self.promotionMoves : promotionMoves // ignore: cast_nullable_to_non_nullable
as List<Move>,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as GameOutcome,winner: freezed == winner ? _self.winner : winner // ignore: cast_nullable_to_non_nullable
as PieceColor?,saveFailed: null == saveFailed ? _self.saveFailed : saveFailed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ChessState].
extension ChessStatePatterns on ChessState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChessState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChessState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChessState value)  $default,){
final _that = this;
switch (_that) {
case _ChessState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChessState value)?  $default,){
final _that = this;
switch (_that) {
case _ChessState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Position position,  String whiteName,  String blackName,  int timeControlSeconds,  int whiteSeconds,  int blackSeconds,  List<String> san,  List<String> positionKeys,  List<Piece> capturedByWhite,  List<Piece> capturedByBlack,  int? selected,  List<Move> legalMoves,  Move? lastMove,  List<Move> promotionMoves,  GameOutcome outcome,  PieceColor? winner,  bool saveFailed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChessState() when $default != null:
return $default(_that.position,_that.whiteName,_that.blackName,_that.timeControlSeconds,_that.whiteSeconds,_that.blackSeconds,_that.san,_that.positionKeys,_that.capturedByWhite,_that.capturedByBlack,_that.selected,_that.legalMoves,_that.lastMove,_that.promotionMoves,_that.outcome,_that.winner,_that.saveFailed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Position position,  String whiteName,  String blackName,  int timeControlSeconds,  int whiteSeconds,  int blackSeconds,  List<String> san,  List<String> positionKeys,  List<Piece> capturedByWhite,  List<Piece> capturedByBlack,  int? selected,  List<Move> legalMoves,  Move? lastMove,  List<Move> promotionMoves,  GameOutcome outcome,  PieceColor? winner,  bool saveFailed)  $default,) {final _that = this;
switch (_that) {
case _ChessState():
return $default(_that.position,_that.whiteName,_that.blackName,_that.timeControlSeconds,_that.whiteSeconds,_that.blackSeconds,_that.san,_that.positionKeys,_that.capturedByWhite,_that.capturedByBlack,_that.selected,_that.legalMoves,_that.lastMove,_that.promotionMoves,_that.outcome,_that.winner,_that.saveFailed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Position position,  String whiteName,  String blackName,  int timeControlSeconds,  int whiteSeconds,  int blackSeconds,  List<String> san,  List<String> positionKeys,  List<Piece> capturedByWhite,  List<Piece> capturedByBlack,  int? selected,  List<Move> legalMoves,  Move? lastMove,  List<Move> promotionMoves,  GameOutcome outcome,  PieceColor? winner,  bool saveFailed)?  $default,) {final _that = this;
switch (_that) {
case _ChessState() when $default != null:
return $default(_that.position,_that.whiteName,_that.blackName,_that.timeControlSeconds,_that.whiteSeconds,_that.blackSeconds,_that.san,_that.positionKeys,_that.capturedByWhite,_that.capturedByBlack,_that.selected,_that.legalMoves,_that.lastMove,_that.promotionMoves,_that.outcome,_that.winner,_that.saveFailed);case _:
  return null;

}
}

}

/// @nodoc


class _ChessState extends ChessState {
  const _ChessState({required this.position, required this.whiteName, required this.blackName, required this.timeControlSeconds, required this.whiteSeconds, required this.blackSeconds,  List<String> san = const <String>[],  List<String> positionKeys = const <String>[],  List<Piece> capturedByWhite = const <Piece>[],  List<Piece> capturedByBlack = const <Piece>[], this.selected,  List<Move> legalMoves = const <Move>[], this.lastMove,  List<Move> promotionMoves = const <Move>[], this.outcome = GameOutcome.ongoing, this.winner, this.saveFailed = false}): _san = san,_positionKeys = positionKeys,_capturedByWhite = capturedByWhite,_capturedByBlack = capturedByBlack,_legalMoves = legalMoves,_promotionMoves = promotionMoves,super._();
  

@override final  Position position;
@override final  String whiteName;
@override final  String blackName;
@override final  int timeControlSeconds;
@override final  int whiteSeconds;
@override final  int blackSeconds;
 final  List<String> _san;
@override@JsonKey() List<String> get san {
  if (_san is EqualUnmodifiableListView) return _san;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_san);
}

 final  List<String> _positionKeys;
@override@JsonKey() List<String> get positionKeys {
  if (_positionKeys is EqualUnmodifiableListView) return _positionKeys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_positionKeys);
}

/// Black pieces captured by White.
 final  List<Piece> _capturedByWhite;
/// Black pieces captured by White.
@override@JsonKey() List<Piece> get capturedByWhite {
  if (_capturedByWhite is EqualUnmodifiableListView) return _capturedByWhite;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_capturedByWhite);
}

/// White pieces captured by Black.
 final  List<Piece> _capturedByBlack;
/// White pieces captured by Black.
@override@JsonKey() List<Piece> get capturedByBlack {
  if (_capturedByBlack is EqualUnmodifiableListView) return _capturedByBlack;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_capturedByBlack);
}

@override final  int? selected;
 final  List<Move> _legalMoves;
@override@JsonKey() List<Move> get legalMoves {
  if (_legalMoves is EqualUnmodifiableListView) return _legalMoves;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_legalMoves);
}

@override final  Move? lastMove;
 final  List<Move> _promotionMoves;
@override@JsonKey() List<Move> get promotionMoves {
  if (_promotionMoves is EqualUnmodifiableListView) return _promotionMoves;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_promotionMoves);
}

@override@JsonKey() final  GameOutcome outcome;
@override final  PieceColor? winner;
@override@JsonKey() final  bool saveFailed;

/// Create a copy of ChessState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChessStateCopyWith<_ChessState> get copyWith => __$ChessStateCopyWithImpl<_ChessState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChessState&&(identical(other.position, position) || other.position == position)&&(identical(other.whiteName, whiteName) || other.whiteName == whiteName)&&(identical(other.blackName, blackName) || other.blackName == blackName)&&(identical(other.timeControlSeconds, timeControlSeconds) || other.timeControlSeconds == timeControlSeconds)&&(identical(other.whiteSeconds, whiteSeconds) || other.whiteSeconds == whiteSeconds)&&(identical(other.blackSeconds, blackSeconds) || other.blackSeconds == blackSeconds)&&const DeepCollectionEquality().equals(other.san, _san)&&const DeepCollectionEquality().equals(other.positionKeys, _positionKeys)&&const DeepCollectionEquality().equals(other.capturedByWhite, _capturedByWhite)&&const DeepCollectionEquality().equals(other.capturedByBlack, _capturedByBlack)&&(identical(other.selected, selected) || other.selected == selected)&&const DeepCollectionEquality().equals(other.legalMoves, _legalMoves)&&(identical(other.lastMove, lastMove) || other.lastMove == lastMove)&&const DeepCollectionEquality().equals(other.promotionMoves, _promotionMoves)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.winner, winner) || other.winner == winner)&&(identical(other.saveFailed, saveFailed) || other.saveFailed == saveFailed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,position,whiteName,blackName,timeControlSeconds,whiteSeconds,blackSeconds,const DeepCollectionEquality().hash(_san),const DeepCollectionEquality().hash(_positionKeys),const DeepCollectionEquality().hash(_capturedByWhite),const DeepCollectionEquality().hash(_capturedByBlack),selected,const DeepCollectionEquality().hash(_legalMoves),lastMove,const DeepCollectionEquality().hash(_promotionMoves),outcome,winner,saveFailed);
}

@override
String toString() {
    return 'ChessState(position: $position, whiteName: $whiteName, blackName: $blackName, timeControlSeconds: $timeControlSeconds, whiteSeconds: $whiteSeconds, blackSeconds: $blackSeconds, san: $san, positionKeys: $positionKeys, capturedByWhite: $capturedByWhite, capturedByBlack: $capturedByBlack, selected: $selected, legalMoves: $legalMoves, lastMove: $lastMove, promotionMoves: $promotionMoves, outcome: $outcome, winner: $winner, saveFailed: $saveFailed)';
}


}

/// @nodoc
abstract mixin class _$ChessStateCopyWith<$Res> implements $ChessStateCopyWith<$Res> {
  factory _$ChessStateCopyWith(_ChessState value, $Res Function(_ChessState) _then) = __$ChessStateCopyWithImpl;
@override @useResult
$Res call({
 Position position, String whiteName, String blackName, int timeControlSeconds, int whiteSeconds, int blackSeconds, List<String> san, List<String> positionKeys, List<Piece> capturedByWhite, List<Piece> capturedByBlack, int? selected, List<Move> legalMoves, Move? lastMove, List<Move> promotionMoves, GameOutcome outcome, PieceColor? winner, bool saveFailed
});




}
/// @nodoc
class __$ChessStateCopyWithImpl<$Res>
    implements _$ChessStateCopyWith<$Res> {
  __$ChessStateCopyWithImpl(this._self, this._then);

  final _ChessState _self;
  final $Res Function(_ChessState) _then;

/// Create a copy of ChessState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? position = null,Object? whiteName = null,Object? blackName = null,Object? timeControlSeconds = null,Object? whiteSeconds = null,Object? blackSeconds = null,Object? san = null,Object? positionKeys = null,Object? capturedByWhite = null,Object? capturedByBlack = null,Object? selected = freezed,Object? legalMoves = null,Object? lastMove = freezed,Object? promotionMoves = null,Object? outcome = null,Object? winner = freezed,Object? saveFailed = null,}) {
  return _then(_ChessState(
position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Position,whiteName: null == whiteName ? _self.whiteName : whiteName // ignore: cast_nullable_to_non_nullable
as String,blackName: null == blackName ? _self.blackName : blackName // ignore: cast_nullable_to_non_nullable
as String,timeControlSeconds: null == timeControlSeconds ? _self.timeControlSeconds : timeControlSeconds // ignore: cast_nullable_to_non_nullable
as int,whiteSeconds: null == whiteSeconds ? _self.whiteSeconds : whiteSeconds // ignore: cast_nullable_to_non_nullable
as int,blackSeconds: null == blackSeconds ? _self.blackSeconds : blackSeconds // ignore: cast_nullable_to_non_nullable
as int,san: null == san ? _self._san : san // ignore: cast_nullable_to_non_nullable
as List<String>,positionKeys: null == positionKeys ? _self._positionKeys : positionKeys // ignore: cast_nullable_to_non_nullable
as List<String>,capturedByWhite: null == capturedByWhite ? _self._capturedByWhite : capturedByWhite // ignore: cast_nullable_to_non_nullable
as List<Piece>,capturedByBlack: null == capturedByBlack ? _self._capturedByBlack : capturedByBlack // ignore: cast_nullable_to_non_nullable
as List<Piece>,selected: freezed == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as int?,legalMoves: null == legalMoves ? _self._legalMoves : legalMoves // ignore: cast_nullable_to_non_nullable
as List<Move>,lastMove: freezed == lastMove ? _self.lastMove : lastMove // ignore: cast_nullable_to_non_nullable
as Move?,promotionMoves: null == promotionMoves ? _self._promotionMoves : promotionMoves // ignore: cast_nullable_to_non_nullable
as List<Move>,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as GameOutcome,winner: freezed == winner ? _self.winner : winner // ignore: cast_nullable_to_non_nullable
as PieceColor?,saveFailed: null == saveFailed ? _self.saveFailed : saveFailed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
