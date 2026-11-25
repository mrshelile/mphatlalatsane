// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'player_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlayerProfile {

 String get id; String get username; String get displayName; String get country; String get playerNumber; int get rating; int get gamesPlayed; int get wins; int get losses; int get draws; DateTime get memberSince; List<String> get badges; String? get countryCode; String? get avatarUrl; bool get onboarded; bool get hasPlayerStats;
/// Create a copy of PlayerProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayerProfileCopyWith<PlayerProfile> get copyWith => _$PlayerProfileCopyWithImpl<PlayerProfile>(this as PlayerProfile, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlayerProfile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayerProfile&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.country, _this.country) || other.country == _this.country)&&(identical(other.playerNumber, _this.playerNumber) || other.playerNumber == _this.playerNumber)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.gamesPlayed, _this.gamesPlayed) || other.gamesPlayed == _this.gamesPlayed)&&(identical(other.wins, _this.wins) || other.wins == _this.wins)&&(identical(other.losses, _this.losses) || other.losses == _this.losses)&&(identical(other.draws, _this.draws) || other.draws == _this.draws)&&(identical(other.memberSince, _this.memberSince) || other.memberSince == _this.memberSince)&&const DeepCollectionEquality().equals(other.badges, _this.badges)&&(identical(other.countryCode, _this.countryCode) || other.countryCode == _this.countryCode)&&(identical(other.avatarUrl, _this.avatarUrl) || other.avatarUrl == _this.avatarUrl)&&(identical(other.onboarded, _this.onboarded) || other.onboarded == _this.onboarded)&&(identical(other.hasPlayerStats, _this.hasPlayerStats) || other.hasPlayerStats == _this.hasPlayerStats));
}


@override
int get hashCode {
  final _this = this as PlayerProfile;
  return Object.hash(runtimeType,_this.id,_this.username,_this.displayName,_this.country,_this.playerNumber,_this.rating,_this.gamesPlayed,_this.wins,_this.losses,_this.draws,_this.memberSince,const DeepCollectionEquality().hash(_this.badges),_this.countryCode,_this.avatarUrl,_this.onboarded,_this.hasPlayerStats);
}

@override
String toString() {
  final _this = this as PlayerProfile;
  return 'PlayerProfile(id: ${_this.id}, username: ${_this.username}, displayName: ${_this.displayName}, country: ${_this.country}, playerNumber: ${_this.playerNumber}, rating: ${_this.rating}, gamesPlayed: ${_this.gamesPlayed}, wins: ${_this.wins}, losses: ${_this.losses}, draws: ${_this.draws}, memberSince: ${_this.memberSince}, badges: ${_this.badges}, countryCode: ${_this.countryCode}, avatarUrl: ${_this.avatarUrl}, onboarded: ${_this.onboarded}, hasPlayerStats: ${_this.hasPlayerStats})';
}


}

/// @nodoc
abstract mixin class $PlayerProfileCopyWith<$Res>  {
  factory $PlayerProfileCopyWith(PlayerProfile value, $Res Function(PlayerProfile) _then) = _$PlayerProfileCopyWithImpl;
@useResult
$Res call({
 String id, String username, String displayName, String country, String playerNumber, int rating, int gamesPlayed, int wins, int losses, int draws, DateTime memberSince, List<String> badges, String? countryCode, String? avatarUrl, bool onboarded, bool hasPlayerStats
});




}
/// @nodoc
class _$PlayerProfileCopyWithImpl<$Res>
    implements $PlayerProfileCopyWith<$Res> {
  _$PlayerProfileCopyWithImpl(this._self, this._then);

  final PlayerProfile _self;
  final $Res Function(PlayerProfile) _then;

/// Create a copy of PlayerProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? displayName = null,Object? country = null,Object? playerNumber = null,Object? rating = null,Object? gamesPlayed = null,Object? wins = null,Object? losses = null,Object? draws = null,Object? memberSince = null,Object? badges = null,Object? countryCode = freezed,Object? avatarUrl = freezed,Object? onboarded = null,Object? hasPlayerStats = null,}) {
  return _then(PlayerProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,playerNumber: null == playerNumber ? _self.playerNumber : playerNumber // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,gamesPlayed: null == gamesPlayed ? _self.gamesPlayed : gamesPlayed // ignore: cast_nullable_to_non_nullable
as int,wins: null == wins ? _self.wins : wins // ignore: cast_nullable_to_non_nullable
as int,losses: null == losses ? _self.losses : losses // ignore: cast_nullable_to_non_nullable
as int,draws: null == draws ? _self.draws : draws // ignore: cast_nullable_to_non_nullable
as int,memberSince: null == memberSince ? _self.memberSince : memberSince // ignore: cast_nullable_to_non_nullable
as DateTime,badges: null == badges ? _self.badges : badges // ignore: cast_nullable_to_non_nullable
as List<String>,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,onboarded: null == onboarded ? _self.onboarded : onboarded // ignore: cast_nullable_to_non_nullable
as bool,hasPlayerStats: null == hasPlayerStats ? _self.hasPlayerStats : hasPlayerStats // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PlayerProfile].
extension PlayerProfilePatterns on PlayerProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayerProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayerProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayerProfile value)  $default,){
final _that = this;
switch (_that) {
case _PlayerProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayerProfile value)?  $default,){
final _that = this;
switch (_that) {
case _PlayerProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String username,  String displayName,  String country,  String playerNumber,  int rating,  int gamesPlayed,  int wins,  int losses,  int draws,  DateTime memberSince,  List<String> badges,  String? countryCode,  String? avatarUrl,  bool onboarded,  bool hasPlayerStats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayerProfile() when $default != null:
return $default(_that.id,_that.username,_that.displayName,_that.country,_that.playerNumber,_that.rating,_that.gamesPlayed,_that.wins,_that.losses,_that.draws,_that.memberSince,_that.badges,_that.countryCode,_that.avatarUrl,_that.onboarded,_that.hasPlayerStats);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String username,  String displayName,  String country,  String playerNumber,  int rating,  int gamesPlayed,  int wins,  int losses,  int draws,  DateTime memberSince,  List<String> badges,  String? countryCode,  String? avatarUrl,  bool onboarded,  bool hasPlayerStats)  $default,) {final _that = this;
switch (_that) {
case _PlayerProfile():
return $default(_that.id,_that.username,_that.displayName,_that.country,_that.playerNumber,_that.rating,_that.gamesPlayed,_that.wins,_that.losses,_that.draws,_that.memberSince,_that.badges,_that.countryCode,_that.avatarUrl,_that.onboarded,_that.hasPlayerStats);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String username,  String displayName,  String country,  String playerNumber,  int rating,  int gamesPlayed,  int wins,  int losses,  int draws,  DateTime memberSince,  List<String> badges,  String? countryCode,  String? avatarUrl,  bool onboarded,  bool hasPlayerStats)?  $default,) {final _that = this;
switch (_that) {
case _PlayerProfile() when $default != null:
return $default(_that.id,_that.username,_that.displayName,_that.country,_that.playerNumber,_that.rating,_that.gamesPlayed,_that.wins,_that.losses,_that.draws,_that.memberSince,_that.badges,_that.countryCode,_that.avatarUrl,_that.onboarded,_that.hasPlayerStats);case _:
  return null;

}
}

}

/// @nodoc


class _PlayerProfile implements PlayerProfile {
  const _PlayerProfile({required this.id, required this.username, required this.displayName, required this.country, required this.playerNumber, required this.rating, required this.gamesPlayed, required this.wins, required this.losses, required this.draws, required this.memberSince,  List<String> badges = const <String>[], this.countryCode, this.avatarUrl, this.onboarded = false, this.hasPlayerStats = true}): _badges = badges;
  

@override final  String id;
@override final  String username;
@override final  String displayName;
@override final  String country;
@override final  String playerNumber;
@override final  int rating;
@override final  int gamesPlayed;
@override final  int wins;
@override final  int losses;
@override final  int draws;
@override final  DateTime memberSince;
 final  List<String> _badges;
@override@JsonKey() List<String> get badges {
  if (_badges is EqualUnmodifiableListView) return _badges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_badges);
}

@override final  String? countryCode;
@override final  String? avatarUrl;
@override@JsonKey() final  bool onboarded;
@override@JsonKey() final  bool hasPlayerStats;

/// Create a copy of PlayerProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayerProfileCopyWith<_PlayerProfile> get copyWith => __$PlayerProfileCopyWithImpl<_PlayerProfile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayerProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.country, country) || other.country == country)&&(identical(other.playerNumber, playerNumber) || other.playerNumber == playerNumber)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.gamesPlayed, gamesPlayed) || other.gamesPlayed == gamesPlayed)&&(identical(other.wins, wins) || other.wins == wins)&&(identical(other.losses, losses) || other.losses == losses)&&(identical(other.draws, draws) || other.draws == draws)&&(identical(other.memberSince, memberSince) || other.memberSince == memberSince)&&const DeepCollectionEquality().equals(other.badges, _badges)&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.onboarded, onboarded) || other.onboarded == onboarded)&&(identical(other.hasPlayerStats, hasPlayerStats) || other.hasPlayerStats == hasPlayerStats));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,username,displayName,country,playerNumber,rating,gamesPlayed,wins,losses,draws,memberSince,const DeepCollectionEquality().hash(_badges),countryCode,avatarUrl,onboarded,hasPlayerStats);
}

@override
String toString() {
    return 'PlayerProfile(id: $id, username: $username, displayName: $displayName, country: $country, playerNumber: $playerNumber, rating: $rating, gamesPlayed: $gamesPlayed, wins: $wins, losses: $losses, draws: $draws, memberSince: $memberSince, badges: $badges, countryCode: $countryCode, avatarUrl: $avatarUrl, onboarded: $onboarded, hasPlayerStats: $hasPlayerStats)';
}


}

/// @nodoc
abstract mixin class _$PlayerProfileCopyWith<$Res> implements $PlayerProfileCopyWith<$Res> {
  factory _$PlayerProfileCopyWith(_PlayerProfile value, $Res Function(_PlayerProfile) _then) = __$PlayerProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String username, String displayName, String country, String playerNumber, int rating, int gamesPlayed, int wins, int losses, int draws, DateTime memberSince, List<String> badges, String? countryCode, String? avatarUrl, bool onboarded, bool hasPlayerStats
});




}
/// @nodoc
class __$PlayerProfileCopyWithImpl<$Res>
    implements _$PlayerProfileCopyWith<$Res> {
  __$PlayerProfileCopyWithImpl(this._self, this._then);

  final _PlayerProfile _self;
  final $Res Function(_PlayerProfile) _then;

/// Create a copy of PlayerProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? displayName = null,Object? country = null,Object? playerNumber = null,Object? rating = null,Object? gamesPlayed = null,Object? wins = null,Object? losses = null,Object? draws = null,Object? memberSince = null,Object? badges = null,Object? countryCode = freezed,Object? avatarUrl = freezed,Object? onboarded = null,Object? hasPlayerStats = null,}) {
  return _then(_PlayerProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,playerNumber: null == playerNumber ? _self.playerNumber : playerNumber // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,gamesPlayed: null == gamesPlayed ? _self.gamesPlayed : gamesPlayed // ignore: cast_nullable_to_non_nullable
as int,wins: null == wins ? _self.wins : wins // ignore: cast_nullable_to_non_nullable
as int,losses: null == losses ? _self.losses : losses // ignore: cast_nullable_to_non_nullable
as int,draws: null == draws ? _self.draws : draws // ignore: cast_nullable_to_non_nullable
as int,memberSince: null == memberSince ? _self.memberSince : memberSince // ignore: cast_nullable_to_non_nullable
as DateTime,badges: null == badges ? _self._badges : badges // ignore: cast_nullable_to_non_nullable
as List<String>,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,onboarded: null == onboarded ? _self.onboarded : onboarded // ignore: cast_nullable_to_non_nullable
as bool,hasPlayerStats: null == hasPlayerStats ? _self.hasPlayerStats : hasPlayerStats // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
