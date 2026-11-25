// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'online_game_repository.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OnlineGameRepositoryFailure {

 String get message;
/// Create a copy of OnlineGameRepositoryFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnlineGameRepositoryFailureCopyWith<OnlineGameRepositoryFailure> get copyWith => _$OnlineGameRepositoryFailureCopyWithImpl<OnlineGameRepositoryFailure>(this as OnlineGameRepositoryFailure, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnlineGameRepositoryFailure;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnlineGameRepositoryFailure&&(identical(other.message, _this.message) || other.message == _this.message));
}


@override
int get hashCode {
  final _this = this as OnlineGameRepositoryFailure;
  return Object.hash(runtimeType,_this.message);
}

@override
String toString() {
  final _this = this as OnlineGameRepositoryFailure;
  return 'OnlineGameRepositoryFailure(message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $OnlineGameRepositoryFailureCopyWith<$Res>  {
  factory $OnlineGameRepositoryFailureCopyWith(OnlineGameRepositoryFailure value, $Res Function(OnlineGameRepositoryFailure) _then) = _$OnlineGameRepositoryFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$OnlineGameRepositoryFailureCopyWithImpl<$Res>
    implements $OnlineGameRepositoryFailureCopyWith<$Res> {
  _$OnlineGameRepositoryFailureCopyWithImpl(this._self, this._then);

  final OnlineGameRepositoryFailure _self;
  final $Res Function(OnlineGameRepositoryFailure) _then;

/// Create a copy of OnlineGameRepositoryFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,}) {
  return _then(OnlineGameRepositoryFailure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OnlineGameRepositoryFailure].
extension OnlineGameRepositoryFailurePatterns on OnlineGameRepositoryFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnlineGameRepositoryFailure value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnlineGameRepositoryFailure() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnlineGameRepositoryFailure value)  $default,){
final _that = this;
switch (_that) {
case _OnlineGameRepositoryFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnlineGameRepositoryFailure value)?  $default,){
final _that = this;
switch (_that) {
case _OnlineGameRepositoryFailure() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnlineGameRepositoryFailure() when $default != null:
return $default(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message)  $default,) {final _that = this;
switch (_that) {
case _OnlineGameRepositoryFailure():
return $default(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message)?  $default,) {final _that = this;
switch (_that) {
case _OnlineGameRepositoryFailure() when $default != null:
return $default(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _OnlineGameRepositoryFailure implements OnlineGameRepositoryFailure {
  const _OnlineGameRepositoryFailure({required this.message});
  

@override final  String message;

/// Create a copy of OnlineGameRepositoryFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnlineGameRepositoryFailureCopyWith<_OnlineGameRepositoryFailure> get copyWith => __$OnlineGameRepositoryFailureCopyWithImpl<_OnlineGameRepositoryFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnlineGameRepositoryFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'OnlineGameRepositoryFailure(message: $message)';
}


}

/// @nodoc
abstract mixin class _$OnlineGameRepositoryFailureCopyWith<$Res> implements $OnlineGameRepositoryFailureCopyWith<$Res> {
  factory _$OnlineGameRepositoryFailureCopyWith(_OnlineGameRepositoryFailure value, $Res Function(_OnlineGameRepositoryFailure) _then) = __$OnlineGameRepositoryFailureCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$OnlineGameRepositoryFailureCopyWithImpl<$Res>
    implements _$OnlineGameRepositoryFailureCopyWith<$Res> {
  __$OnlineGameRepositoryFailureCopyWithImpl(this._self, this._then);

  final _OnlineGameRepositoryFailure _self;
  final $Res Function(_OnlineGameRepositoryFailure) _then;

/// Create a copy of OnlineGameRepositoryFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_OnlineGameRepositoryFailure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
