// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'online_controller_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OnlineLobbyState {

 bool get isLoading; bool get isActionLoading; List<OnlineGame> get openGames; List<OnlineGame> get myWaitingGames; List<OnlineGame> get myActiveGames; Map<String, OnlinePlayerSummary> get playersById; String? get errorMessage; String? get actionErrorMessage;
/// Create a copy of OnlineLobbyState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnlineLobbyStateCopyWith<OnlineLobbyState> get copyWith => _$OnlineLobbyStateCopyWithImpl<OnlineLobbyState>(this as OnlineLobbyState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnlineLobbyState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnlineLobbyState&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isActionLoading, _this.isActionLoading) || other.isActionLoading == _this.isActionLoading)&&const DeepCollectionEquality().equals(other.openGames, _this.openGames)&&const DeepCollectionEquality().equals(other.myWaitingGames, _this.myWaitingGames)&&const DeepCollectionEquality().equals(other.myActiveGames, _this.myActiveGames)&&const DeepCollectionEquality().equals(other.playersById, _this.playersById)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.actionErrorMessage, _this.actionErrorMessage) || other.actionErrorMessage == _this.actionErrorMessage));
}


@override
int get hashCode {
  final _this = this as OnlineLobbyState;
  return Object.hash(runtimeType,_this.isLoading,_this.isActionLoading,const DeepCollectionEquality().hash(_this.openGames),const DeepCollectionEquality().hash(_this.myWaitingGames),const DeepCollectionEquality().hash(_this.myActiveGames),const DeepCollectionEquality().hash(_this.playersById),_this.errorMessage,_this.actionErrorMessage);
}

@override
String toString() {
  final _this = this as OnlineLobbyState;
  return 'OnlineLobbyState(isLoading: ${_this.isLoading}, isActionLoading: ${_this.isActionLoading}, openGames: ${_this.openGames}, myWaitingGames: ${_this.myWaitingGames}, myActiveGames: ${_this.myActiveGames}, playersById: ${_this.playersById}, errorMessage: ${_this.errorMessage}, actionErrorMessage: ${_this.actionErrorMessage})';
}


}

/// @nodoc
abstract mixin class $OnlineLobbyStateCopyWith<$Res>  {
  factory $OnlineLobbyStateCopyWith(OnlineLobbyState value, $Res Function(OnlineLobbyState) _then) = _$OnlineLobbyStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, bool isActionLoading, List<OnlineGame> openGames, List<OnlineGame> myWaitingGames, List<OnlineGame> myActiveGames, Map<String, OnlinePlayerSummary> playersById, String? errorMessage, String? actionErrorMessage
});




}
/// @nodoc
class _$OnlineLobbyStateCopyWithImpl<$Res>
    implements $OnlineLobbyStateCopyWith<$Res> {
  _$OnlineLobbyStateCopyWithImpl(this._self, this._then);

  final OnlineLobbyState _self;
  final $Res Function(OnlineLobbyState) _then;

/// Create a copy of OnlineLobbyState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? isActionLoading = null,Object? openGames = null,Object? myWaitingGames = null,Object? myActiveGames = null,Object? playersById = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,}) {
  return _then(OnlineLobbyState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isActionLoading: null == isActionLoading ? _self.isActionLoading : isActionLoading // ignore: cast_nullable_to_non_nullable
as bool,openGames: null == openGames ? _self.openGames : openGames // ignore: cast_nullable_to_non_nullable
as List<OnlineGame>,myWaitingGames: null == myWaitingGames ? _self.myWaitingGames : myWaitingGames // ignore: cast_nullable_to_non_nullable
as List<OnlineGame>,myActiveGames: null == myActiveGames ? _self.myActiveGames : myActiveGames // ignore: cast_nullable_to_non_nullable
as List<OnlineGame>,playersById: null == playersById ? _self.playersById : playersById // ignore: cast_nullable_to_non_nullable
as Map<String, OnlinePlayerSummary>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OnlineLobbyState].
extension OnlineLobbyStatePatterns on OnlineLobbyState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnlineLobbyState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnlineLobbyState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnlineLobbyState value)  $default,){
final _that = this;
switch (_that) {
case _OnlineLobbyState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnlineLobbyState value)?  $default,){
final _that = this;
switch (_that) {
case _OnlineLobbyState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  bool isActionLoading,  List<OnlineGame> openGames,  List<OnlineGame> myWaitingGames,  List<OnlineGame> myActiveGames,  Map<String, OnlinePlayerSummary> playersById,  String? errorMessage,  String? actionErrorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnlineLobbyState() when $default != null:
return $default(_that.isLoading,_that.isActionLoading,_that.openGames,_that.myWaitingGames,_that.myActiveGames,_that.playersById,_that.errorMessage,_that.actionErrorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  bool isActionLoading,  List<OnlineGame> openGames,  List<OnlineGame> myWaitingGames,  List<OnlineGame> myActiveGames,  Map<String, OnlinePlayerSummary> playersById,  String? errorMessage,  String? actionErrorMessage)  $default,) {final _that = this;
switch (_that) {
case _OnlineLobbyState():
return $default(_that.isLoading,_that.isActionLoading,_that.openGames,_that.myWaitingGames,_that.myActiveGames,_that.playersById,_that.errorMessage,_that.actionErrorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  bool isActionLoading,  List<OnlineGame> openGames,  List<OnlineGame> myWaitingGames,  List<OnlineGame> myActiveGames,  Map<String, OnlinePlayerSummary> playersById,  String? errorMessage,  String? actionErrorMessage)?  $default,) {final _that = this;
switch (_that) {
case _OnlineLobbyState() when $default != null:
return $default(_that.isLoading,_that.isActionLoading,_that.openGames,_that.myWaitingGames,_that.myActiveGames,_that.playersById,_that.errorMessage,_that.actionErrorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _OnlineLobbyState implements OnlineLobbyState {
  const _OnlineLobbyState({this.isLoading = false, this.isActionLoading = false,  List<OnlineGame> openGames = const <OnlineGame>[],  List<OnlineGame> myWaitingGames = const <OnlineGame>[],  List<OnlineGame> myActiveGames = const <OnlineGame>[],  Map<String, OnlinePlayerSummary> playersById = const <String, OnlinePlayerSummary>{}, this.errorMessage, this.actionErrorMessage}): _openGames = openGames,_myWaitingGames = myWaitingGames,_myActiveGames = myActiveGames,_playersById = playersById;
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isActionLoading;
 final  List<OnlineGame> _openGames;
@override@JsonKey() List<OnlineGame> get openGames {
  if (_openGames is EqualUnmodifiableListView) return _openGames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_openGames);
}

 final  List<OnlineGame> _myWaitingGames;
@override@JsonKey() List<OnlineGame> get myWaitingGames {
  if (_myWaitingGames is EqualUnmodifiableListView) return _myWaitingGames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_myWaitingGames);
}

 final  List<OnlineGame> _myActiveGames;
@override@JsonKey() List<OnlineGame> get myActiveGames {
  if (_myActiveGames is EqualUnmodifiableListView) return _myActiveGames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_myActiveGames);
}

 final  Map<String, OnlinePlayerSummary> _playersById;
@override@JsonKey() Map<String, OnlinePlayerSummary> get playersById {
  if (_playersById is EqualUnmodifiableMapView) return _playersById;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_playersById);
}

@override final  String? errorMessage;
@override final  String? actionErrorMessage;

/// Create a copy of OnlineLobbyState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnlineLobbyStateCopyWith<_OnlineLobbyState> get copyWith => __$OnlineLobbyStateCopyWithImpl<_OnlineLobbyState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnlineLobbyState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isActionLoading, isActionLoading) || other.isActionLoading == isActionLoading)&&const DeepCollectionEquality().equals(other.openGames, _openGames)&&const DeepCollectionEquality().equals(other.myWaitingGames, _myWaitingGames)&&const DeepCollectionEquality().equals(other.myActiveGames, _myActiveGames)&&const DeepCollectionEquality().equals(other.playersById, _playersById)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isLoading,isActionLoading,const DeepCollectionEquality().hash(_openGames),const DeepCollectionEquality().hash(_myWaitingGames),const DeepCollectionEquality().hash(_myActiveGames),const DeepCollectionEquality().hash(_playersById),errorMessage,actionErrorMessage);
}

@override
String toString() {
    return 'OnlineLobbyState(isLoading: $isLoading, isActionLoading: $isActionLoading, openGames: $openGames, myWaitingGames: $myWaitingGames, myActiveGames: $myActiveGames, playersById: $playersById, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage)';
}


}

/// @nodoc
abstract mixin class _$OnlineLobbyStateCopyWith<$Res> implements $OnlineLobbyStateCopyWith<$Res> {
  factory _$OnlineLobbyStateCopyWith(_OnlineLobbyState value, $Res Function(_OnlineLobbyState) _then) = __$OnlineLobbyStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, bool isActionLoading, List<OnlineGame> openGames, List<OnlineGame> myWaitingGames, List<OnlineGame> myActiveGames, Map<String, OnlinePlayerSummary> playersById, String? errorMessage, String? actionErrorMessage
});




}
/// @nodoc
class __$OnlineLobbyStateCopyWithImpl<$Res>
    implements _$OnlineLobbyStateCopyWith<$Res> {
  __$OnlineLobbyStateCopyWithImpl(this._self, this._then);

  final _OnlineLobbyState _self;
  final $Res Function(_OnlineLobbyState) _then;

/// Create a copy of OnlineLobbyState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? isActionLoading = null,Object? openGames = null,Object? myWaitingGames = null,Object? myActiveGames = null,Object? playersById = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,}) {
  return _then(_OnlineLobbyState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isActionLoading: null == isActionLoading ? _self.isActionLoading : isActionLoading // ignore: cast_nullable_to_non_nullable
as bool,openGames: null == openGames ? _self._openGames : openGames // ignore: cast_nullable_to_non_nullable
as List<OnlineGame>,myWaitingGames: null == myWaitingGames ? _self._myWaitingGames : myWaitingGames // ignore: cast_nullable_to_non_nullable
as List<OnlineGame>,myActiveGames: null == myActiveGames ? _self._myActiveGames : myActiveGames // ignore: cast_nullable_to_non_nullable
as List<OnlineGame>,playersById: null == playersById ? _self._playersById : playersById // ignore: cast_nullable_to_non_nullable
as Map<String, OnlinePlayerSummary>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$OnlineGameState {

 OnlineGamePhase get phase; OnlineGame? get game; List<OnlineGameMove> get moves; OnlineDrawOffer? get drawOffer; Position? get confirmedPosition; Position? get displayPosition; OnlineClockReading? get clock; bool get isActionInFlight; bool get hasUnconfirmedMove; String? get errorMessage;
/// Create a copy of OnlineGameState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnlineGameStateCopyWith<OnlineGameState> get copyWith => _$OnlineGameStateCopyWithImpl<OnlineGameState>(this as OnlineGameState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnlineGameState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnlineGameState&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.game, _this.game) || other.game == _this.game)&&const DeepCollectionEquality().equals(other.moves, _this.moves)&&(identical(other.drawOffer, _this.drawOffer) || other.drawOffer == _this.drawOffer)&&(identical(other.confirmedPosition, _this.confirmedPosition) || other.confirmedPosition == _this.confirmedPosition)&&(identical(other.displayPosition, _this.displayPosition) || other.displayPosition == _this.displayPosition)&&(identical(other.clock, _this.clock) || other.clock == _this.clock)&&(identical(other.isActionInFlight, _this.isActionInFlight) || other.isActionInFlight == _this.isActionInFlight)&&(identical(other.hasUnconfirmedMove, _this.hasUnconfirmedMove) || other.hasUnconfirmedMove == _this.hasUnconfirmedMove)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as OnlineGameState;
  return Object.hash(runtimeType,_this.phase,_this.game,const DeepCollectionEquality().hash(_this.moves),_this.drawOffer,_this.confirmedPosition,_this.displayPosition,_this.clock,_this.isActionInFlight,_this.hasUnconfirmedMove,_this.errorMessage);
}

@override
String toString() {
  final _this = this as OnlineGameState;
  return 'OnlineGameState(phase: ${_this.phase}, game: ${_this.game}, moves: ${_this.moves}, drawOffer: ${_this.drawOffer}, confirmedPosition: ${_this.confirmedPosition}, displayPosition: ${_this.displayPosition}, clock: ${_this.clock}, isActionInFlight: ${_this.isActionInFlight}, hasUnconfirmedMove: ${_this.hasUnconfirmedMove}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $OnlineGameStateCopyWith<$Res>  {
  factory $OnlineGameStateCopyWith(OnlineGameState value, $Res Function(OnlineGameState) _then) = _$OnlineGameStateCopyWithImpl;
@useResult
$Res call({
 OnlineGamePhase phase, OnlineGame? game, List<OnlineGameMove> moves, OnlineDrawOffer? drawOffer, Position? confirmedPosition, Position? displayPosition, OnlineClockReading? clock, bool isActionInFlight, bool hasUnconfirmedMove, String? errorMessage
});


$OnlineGameCopyWith<$Res>? get game;

}
/// @nodoc
class _$OnlineGameStateCopyWithImpl<$Res>
    implements $OnlineGameStateCopyWith<$Res> {
  _$OnlineGameStateCopyWithImpl(this._self, this._then);

  final OnlineGameState _self;
  final $Res Function(OnlineGameState) _then;

/// Create a copy of OnlineGameState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? game = freezed,Object? moves = null,Object? drawOffer = freezed,Object? confirmedPosition = freezed,Object? displayPosition = freezed,Object? clock = freezed,Object? isActionInFlight = null,Object? hasUnconfirmedMove = null,Object? errorMessage = freezed,}) {
  return _then(OnlineGameState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as OnlineGamePhase,game: freezed == game ? _self.game : game // ignore: cast_nullable_to_non_nullable
as OnlineGame?,moves: null == moves ? _self.moves : moves // ignore: cast_nullable_to_non_nullable
as List<OnlineGameMove>,drawOffer: freezed == drawOffer ? _self.drawOffer : drawOffer // ignore: cast_nullable_to_non_nullable
as OnlineDrawOffer?,confirmedPosition: freezed == confirmedPosition ? _self.confirmedPosition : confirmedPosition // ignore: cast_nullable_to_non_nullable
as Position?,displayPosition: freezed == displayPosition ? _self.displayPosition : displayPosition // ignore: cast_nullable_to_non_nullable
as Position?,clock: freezed == clock ? _self.clock : clock // ignore: cast_nullable_to_non_nullable
as OnlineClockReading?,isActionInFlight: null == isActionInFlight ? _self.isActionInFlight : isActionInFlight // ignore: cast_nullable_to_non_nullable
as bool,hasUnconfirmedMove: null == hasUnconfirmedMove ? _self.hasUnconfirmedMove : hasUnconfirmedMove // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of OnlineGameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OnlineGameCopyWith<$Res>? get game {
    if (_self.game == null) {
    return null;
  }

  return $OnlineGameCopyWith<$Res>(_self.game!, (value) {
    return _then(_self.copyWith(game: value));
  });
}
}


/// Adds pattern-matching-related methods to [OnlineGameState].
extension OnlineGameStatePatterns on OnlineGameState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnlineGameState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnlineGameState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnlineGameState value)  $default,){
final _that = this;
switch (_that) {
case _OnlineGameState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnlineGameState value)?  $default,){
final _that = this;
switch (_that) {
case _OnlineGameState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OnlineGamePhase phase,  OnlineGame? game,  List<OnlineGameMove> moves,  OnlineDrawOffer? drawOffer,  Position? confirmedPosition,  Position? displayPosition,  OnlineClockReading? clock,  bool isActionInFlight,  bool hasUnconfirmedMove,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnlineGameState() when $default != null:
return $default(_that.phase,_that.game,_that.moves,_that.drawOffer,_that.confirmedPosition,_that.displayPosition,_that.clock,_that.isActionInFlight,_that.hasUnconfirmedMove,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OnlineGamePhase phase,  OnlineGame? game,  List<OnlineGameMove> moves,  OnlineDrawOffer? drawOffer,  Position? confirmedPosition,  Position? displayPosition,  OnlineClockReading? clock,  bool isActionInFlight,  bool hasUnconfirmedMove,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _OnlineGameState():
return $default(_that.phase,_that.game,_that.moves,_that.drawOffer,_that.confirmedPosition,_that.displayPosition,_that.clock,_that.isActionInFlight,_that.hasUnconfirmedMove,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OnlineGamePhase phase,  OnlineGame? game,  List<OnlineGameMove> moves,  OnlineDrawOffer? drawOffer,  Position? confirmedPosition,  Position? displayPosition,  OnlineClockReading? clock,  bool isActionInFlight,  bool hasUnconfirmedMove,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _OnlineGameState() when $default != null:
return $default(_that.phase,_that.game,_that.moves,_that.drawOffer,_that.confirmedPosition,_that.displayPosition,_that.clock,_that.isActionInFlight,_that.hasUnconfirmedMove,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _OnlineGameState implements OnlineGameState {
  const _OnlineGameState({this.phase = OnlineGamePhase.loading, this.game,  List<OnlineGameMove> moves = const <OnlineGameMove>[], this.drawOffer, this.confirmedPosition, this.displayPosition, this.clock, this.isActionInFlight = false, this.hasUnconfirmedMove = false, this.errorMessage}): _moves = moves;
  

@override@JsonKey() final  OnlineGamePhase phase;
@override final  OnlineGame? game;
 final  List<OnlineGameMove> _moves;
@override@JsonKey() List<OnlineGameMove> get moves {
  if (_moves is EqualUnmodifiableListView) return _moves;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_moves);
}

@override final  OnlineDrawOffer? drawOffer;
@override final  Position? confirmedPosition;
@override final  Position? displayPosition;
@override final  OnlineClockReading? clock;
@override@JsonKey() final  bool isActionInFlight;
@override@JsonKey() final  bool hasUnconfirmedMove;
@override final  String? errorMessage;

/// Create a copy of OnlineGameState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnlineGameStateCopyWith<_OnlineGameState> get copyWith => __$OnlineGameStateCopyWithImpl<_OnlineGameState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnlineGameState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.game, game) || other.game == game)&&const DeepCollectionEquality().equals(other.moves, _moves)&&(identical(other.drawOffer, drawOffer) || other.drawOffer == drawOffer)&&(identical(other.confirmedPosition, confirmedPosition) || other.confirmedPosition == confirmedPosition)&&(identical(other.displayPosition, displayPosition) || other.displayPosition == displayPosition)&&(identical(other.clock, clock) || other.clock == clock)&&(identical(other.isActionInFlight, isActionInFlight) || other.isActionInFlight == isActionInFlight)&&(identical(other.hasUnconfirmedMove, hasUnconfirmedMove) || other.hasUnconfirmedMove == hasUnconfirmedMove)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,phase,game,const DeepCollectionEquality().hash(_moves),drawOffer,confirmedPosition,displayPosition,clock,isActionInFlight,hasUnconfirmedMove,errorMessage);
}

@override
String toString() {
    return 'OnlineGameState(phase: $phase, game: $game, moves: $moves, drawOffer: $drawOffer, confirmedPosition: $confirmedPosition, displayPosition: $displayPosition, clock: $clock, isActionInFlight: $isActionInFlight, hasUnconfirmedMove: $hasUnconfirmedMove, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$OnlineGameStateCopyWith<$Res> implements $OnlineGameStateCopyWith<$Res> {
  factory _$OnlineGameStateCopyWith(_OnlineGameState value, $Res Function(_OnlineGameState) _then) = __$OnlineGameStateCopyWithImpl;
@override @useResult
$Res call({
 OnlineGamePhase phase, OnlineGame? game, List<OnlineGameMove> moves, OnlineDrawOffer? drawOffer, Position? confirmedPosition, Position? displayPosition, OnlineClockReading? clock, bool isActionInFlight, bool hasUnconfirmedMove, String? errorMessage
});


@override $OnlineGameCopyWith<$Res>? get game;

}
/// @nodoc
class __$OnlineGameStateCopyWithImpl<$Res>
    implements _$OnlineGameStateCopyWith<$Res> {
  __$OnlineGameStateCopyWithImpl(this._self, this._then);

  final _OnlineGameState _self;
  final $Res Function(_OnlineGameState) _then;

/// Create a copy of OnlineGameState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? game = freezed,Object? moves = null,Object? drawOffer = freezed,Object? confirmedPosition = freezed,Object? displayPosition = freezed,Object? clock = freezed,Object? isActionInFlight = null,Object? hasUnconfirmedMove = null,Object? errorMessage = freezed,}) {
  return _then(_OnlineGameState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as OnlineGamePhase,game: freezed == game ? _self.game : game // ignore: cast_nullable_to_non_nullable
as OnlineGame?,moves: null == moves ? _self._moves : moves // ignore: cast_nullable_to_non_nullable
as List<OnlineGameMove>,drawOffer: freezed == drawOffer ? _self.drawOffer : drawOffer // ignore: cast_nullable_to_non_nullable
as OnlineDrawOffer?,confirmedPosition: freezed == confirmedPosition ? _self.confirmedPosition : confirmedPosition // ignore: cast_nullable_to_non_nullable
as Position?,displayPosition: freezed == displayPosition ? _self.displayPosition : displayPosition // ignore: cast_nullable_to_non_nullable
as Position?,clock: freezed == clock ? _self.clock : clock // ignore: cast_nullable_to_non_nullable
as OnlineClockReading?,isActionInFlight: null == isActionInFlight ? _self.isActionInFlight : isActionInFlight // ignore: cast_nullable_to_non_nullable
as bool,hasUnconfirmedMove: null == hasUnconfirmedMove ? _self.hasUnconfirmedMove : hasUnconfirmedMove // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of OnlineGameState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OnlineGameCopyWith<$Res>? get game {
    if (_self.game == null) {
    return null;
  }

  return $OnlineGameCopyWith<$Res>(_self.game!, (value) {
    return _then(_self.copyWith(game: value));
  });
}
}

// dart format on
