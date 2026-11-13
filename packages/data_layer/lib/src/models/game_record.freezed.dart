// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$GameRecord {
  int? get id => throw _privateConstructorUsedError;
  String get whiteName => throw _privateConstructorUsedError;
  String get blackName => throw _privateConstructorUsedError;

  /// '1-0', '0-1' or '1/2-1/2'.
  String get result => throw _privateConstructorUsedError;

  /// Name of the engine `GameOutcome` (checkmate, timeout, ...).
  String get outcome => throw _privateConstructorUsedError;
  List<String> get moves => throw _privateConstructorUsedError;
  DateTime get playedAt => throw _privateConstructorUsedError;
  int get timeControlSeconds => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $GameRecordCopyWith<GameRecord> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameRecordCopyWith<$Res> {
  factory $GameRecordCopyWith(
          GameRecord value, $Res Function(GameRecord) then) =
      _$GameRecordCopyWithImpl<$Res, GameRecord>;
  @useResult
  $Res call(
      {int? id,
      String whiteName,
      String blackName,
      String result,
      String outcome,
      List<String> moves,
      DateTime playedAt,
      int timeControlSeconds});
}

/// @nodoc
class _$GameRecordCopyWithImpl<$Res, $Val extends GameRecord>
    implements $GameRecordCopyWith<$Res> {
  _$GameRecordCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? whiteName = null,
    Object? blackName = null,
    Object? result = null,
    Object? outcome = null,
    Object? moves = null,
    Object? playedAt = null,
    Object? timeControlSeconds = null,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      whiteName: null == whiteName
          ? _value.whiteName
          : whiteName // ignore: cast_nullable_to_non_nullable
              as String,
      blackName: null == blackName
          ? _value.blackName
          : blackName // ignore: cast_nullable_to_non_nullable
              as String,
      result: null == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as String,
      outcome: null == outcome
          ? _value.outcome
          : outcome // ignore: cast_nullable_to_non_nullable
              as String,
      moves: null == moves
          ? _value.moves
          : moves // ignore: cast_nullable_to_non_nullable
              as List<String>,
      playedAt: null == playedAt
          ? _value.playedAt
          : playedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      timeControlSeconds: null == timeControlSeconds
          ? _value.timeControlSeconds
          : timeControlSeconds // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GameRecordImplCopyWith<$Res>
    implements $GameRecordCopyWith<$Res> {
  factory _$$GameRecordImplCopyWith(
          _$GameRecordImpl value, $Res Function(_$GameRecordImpl) then) =
      __$$GameRecordImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? id,
      String whiteName,
      String blackName,
      String result,
      String outcome,
      List<String> moves,
      DateTime playedAt,
      int timeControlSeconds});
}

/// @nodoc
class __$$GameRecordImplCopyWithImpl<$Res>
    extends _$GameRecordCopyWithImpl<$Res, _$GameRecordImpl>
    implements _$$GameRecordImplCopyWith<$Res> {
  __$$GameRecordImplCopyWithImpl(
      _$GameRecordImpl _value, $Res Function(_$GameRecordImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? whiteName = null,
    Object? blackName = null,
    Object? result = null,
    Object? outcome = null,
    Object? moves = null,
    Object? playedAt = null,
    Object? timeControlSeconds = null,
  }) {
    return _then(_$GameRecordImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      whiteName: null == whiteName
          ? _value.whiteName
          : whiteName // ignore: cast_nullable_to_non_nullable
              as String,
      blackName: null == blackName
          ? _value.blackName
          : blackName // ignore: cast_nullable_to_non_nullable
              as String,
      result: null == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as String,
      outcome: null == outcome
          ? _value.outcome
          : outcome // ignore: cast_nullable_to_non_nullable
              as String,
      moves: null == moves
          ? _value._moves
          : moves // ignore: cast_nullable_to_non_nullable
              as List<String>,
      playedAt: null == playedAt
          ? _value.playedAt
          : playedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      timeControlSeconds: null == timeControlSeconds
          ? _value.timeControlSeconds
          : timeControlSeconds // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$GameRecordImpl implements _GameRecord {
  const _$GameRecordImpl(
      {this.id,
      required this.whiteName,
      required this.blackName,
      required this.result,
      required this.outcome,
      required final List<String> moves,
      required this.playedAt,
      required this.timeControlSeconds})
      : _moves = moves;

  @override
  final int? id;
  @override
  final String whiteName;
  @override
  final String blackName;

  /// '1-0', '0-1' or '1/2-1/2'.
  @override
  final String result;

  /// Name of the engine `GameOutcome` (checkmate, timeout, ...).
  @override
  final String outcome;
  final List<String> _moves;
  @override
  List<String> get moves {
    if (_moves is EqualUnmodifiableListView) return _moves;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_moves);
  }

  @override
  final DateTime playedAt;
  @override
  final int timeControlSeconds;

  @override
  String toString() {
    return 'GameRecord(id: $id, whiteName: $whiteName, blackName: $blackName, result: $result, outcome: $outcome, moves: $moves, playedAt: $playedAt, timeControlSeconds: $timeControlSeconds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameRecordImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.whiteName, whiteName) ||
                other.whiteName == whiteName) &&
            (identical(other.blackName, blackName) ||
                other.blackName == blackName) &&
            (identical(other.result, result) || other.result == result) &&
            (identical(other.outcome, outcome) || other.outcome == outcome) &&
            const DeepCollectionEquality().equals(other._moves, _moves) &&
            (identical(other.playedAt, playedAt) ||
                other.playedAt == playedAt) &&
            (identical(other.timeControlSeconds, timeControlSeconds) ||
                other.timeControlSeconds == timeControlSeconds));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      whiteName,
      blackName,
      result,
      outcome,
      const DeepCollectionEquality().hash(_moves),
      playedAt,
      timeControlSeconds);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GameRecordImplCopyWith<_$GameRecordImpl> get copyWith =>
      __$$GameRecordImplCopyWithImpl<_$GameRecordImpl>(this, _$identity);
}

abstract class _GameRecord implements GameRecord {
  const factory _GameRecord(
      {final int? id,
      required final String whiteName,
      required final String blackName,
      required final String result,
      required final String outcome,
      required final List<String> moves,
      required final DateTime playedAt,
      required final int timeControlSeconds}) = _$GameRecordImpl;

  @override
  int? get id;
  @override
  String get whiteName;
  @override
  String get blackName;
  @override

  /// '1-0', '0-1' or '1/2-1/2'.
  String get result;
  @override

  /// Name of the engine `GameOutcome` (checkmate, timeout, ...).
  String get outcome;
  @override
  List<String> get moves;
  @override
  DateTime get playedAt;
  @override
  int get timeControlSeconds;
  @override
  @JsonKey(ignore: true)
  _$$GameRecordImplCopyWith<_$GameRecordImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
