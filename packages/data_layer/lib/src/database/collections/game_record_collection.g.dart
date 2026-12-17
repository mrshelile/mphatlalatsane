// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_record_collection.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetGameRecordCollectionCollection on Isar {
  IsarCollection<GameRecordCollection> get gameRecordCollections =>
      this.collection();
}

const GameRecordCollectionSchema = CollectionSchema(
  name: r'GameRecordCollection',
  id: -416901037234782110,
  properties: {
    r'blackName': PropertySchema(
      id: 0,
      name: r'blackName',
      type: IsarType.string,
    ),
    r'moves': PropertySchema(id: 1, name: r'moves', type: IsarType.stringList),
    r'onlineGameId': PropertySchema(
      id: 2,
      name: r'onlineGameId',
      type: IsarType.string,
    ),
    r'outcome': PropertySchema(id: 3, name: r'outcome', type: IsarType.string),
    r'playedAt': PropertySchema(
      id: 4,
      name: r'playedAt',
      type: IsarType.dateTime,
    ),
    r'result': PropertySchema(id: 5, name: r'result', type: IsarType.string),
    r'timeControlSeconds': PropertySchema(
      id: 6,
      name: r'timeControlSeconds',
      type: IsarType.long,
    ),
    r'whiteName': PropertySchema(
      id: 7,
      name: r'whiteName',
      type: IsarType.string,
    ),
  },

  estimateSize: _gameRecordCollectionEstimateSize,
  serialize: _gameRecordCollectionSerialize,
  deserialize: _gameRecordCollectionDeserialize,
  deserializeProp: _gameRecordCollectionDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _gameRecordCollectionGetId,
  getLinks: _gameRecordCollectionGetLinks,
  attach: _gameRecordCollectionAttach,
  version: '3.4.1',
);

int _gameRecordCollectionEstimateSize(
  GameRecordCollection object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.blackName.length * 3;
  bytesCount += 3 + object.moves.length * 3;
  {
    for (var i = 0; i < object.moves.length; i++) {
      final value = object.moves[i];
      bytesCount += value.length * 3;
    }
  }
  {
    final value = object.onlineGameId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.outcome.length * 3;
  bytesCount += 3 + object.result.length * 3;
  bytesCount += 3 + object.whiteName.length * 3;
  return bytesCount;
}

void _gameRecordCollectionSerialize(
  GameRecordCollection object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.blackName);
  writer.writeStringList(offsets[1], object.moves);
  writer.writeString(offsets[2], object.onlineGameId);
  writer.writeString(offsets[3], object.outcome);
  writer.writeDateTime(offsets[4], object.playedAt);
  writer.writeString(offsets[5], object.result);
  writer.writeLong(offsets[6], object.timeControlSeconds);
  writer.writeString(offsets[7], object.whiteName);
}

GameRecordCollection _gameRecordCollectionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = GameRecordCollection();
  object.blackName = reader.readString(offsets[0]);
  object.id = id;
  object.moves = reader.readStringList(offsets[1]) ?? [];
  object.onlineGameId = reader.readStringOrNull(offsets[2]);
  object.outcome = reader.readString(offsets[3]);
  object.playedAt = reader.readDateTime(offsets[4]);
  object.result = reader.readString(offsets[5]);
  object.timeControlSeconds = reader.readLong(offsets[6]);
  object.whiteName = reader.readString(offsets[7]);
  return object;
}

P _gameRecordCollectionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readStringList(offset) ?? []) as P;
    case 2:
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readDateTime(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _gameRecordCollectionGetId(GameRecordCollection object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _gameRecordCollectionGetLinks(
  GameRecordCollection object,
) {
  return [];
}

void _gameRecordCollectionAttach(
  IsarCollection<dynamic> col,
  Id id,
  GameRecordCollection object,
) {
  object.id = id;
}

extension GameRecordCollectionQueryWhereSort
    on QueryBuilder<GameRecordCollection, GameRecordCollection, QWhere> {
  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterWhere>
  anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension GameRecordCollectionQueryWhere
    on QueryBuilder<GameRecordCollection, GameRecordCollection, QWhereClause> {
  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterWhereClause>
  idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterWhereClause>
  idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterWhereClause>
  idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension GameRecordCollectionQueryFilter
    on
        QueryBuilder<
          GameRecordCollection,
          GameRecordCollection,
          QFilterCondition
        > {
  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  blackNameEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'blackName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  blackNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'blackName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  blackNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'blackName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  blackNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'blackName',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  blackNameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'blackName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  blackNameEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'blackName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  blackNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'blackName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  blackNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'blackName',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  blackNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'blackName', value: ''),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  blackNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'blackName', value: ''),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  movesElementEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'moves',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  movesElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'moves',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  movesElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'moves',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  movesElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'moves',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  movesElementStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'moves',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  movesElementEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'moves',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  movesElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'moves',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  movesElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'moves',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  movesElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'moves', value: ''),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  movesElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'moves', value: ''),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  movesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'moves', length, true, length, true);
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  movesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'moves', 0, true, 0, true);
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  movesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'moves', 0, false, 999999, true);
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  movesLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'moves', 0, true, length, include);
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  movesLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'moves', length, include, 999999, true);
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  movesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'moves',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  onlineGameIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'onlineGameId'),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  onlineGameIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'onlineGameId'),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  onlineGameIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'onlineGameId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  onlineGameIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'onlineGameId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  onlineGameIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'onlineGameId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  onlineGameIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'onlineGameId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  onlineGameIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'onlineGameId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  onlineGameIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'onlineGameId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  onlineGameIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'onlineGameId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  onlineGameIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'onlineGameId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  onlineGameIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'onlineGameId', value: ''),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  onlineGameIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'onlineGameId', value: ''),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  outcomeEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'outcome',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  outcomeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'outcome',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  outcomeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'outcome',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  outcomeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'outcome',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  outcomeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'outcome',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  outcomeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'outcome',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  outcomeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'outcome',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  outcomeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'outcome',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  outcomeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'outcome', value: ''),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  outcomeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'outcome', value: ''),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  playedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'playedAt', value: value),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  playedAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'playedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  playedAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'playedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  playedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'playedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  resultEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'result',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  resultGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'result',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  resultLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'result',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  resultBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'result',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  resultStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'result',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  resultEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'result',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  resultContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'result',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  resultMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'result',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  resultIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'result', value: ''),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  resultIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'result', value: ''),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  timeControlSecondsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'timeControlSeconds', value: value),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  timeControlSecondsGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'timeControlSeconds',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  timeControlSecondsLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'timeControlSeconds',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  timeControlSecondsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'timeControlSeconds',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  whiteNameEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'whiteName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  whiteNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'whiteName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  whiteNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'whiteName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  whiteNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'whiteName',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  whiteNameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'whiteName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  whiteNameEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'whiteName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  whiteNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'whiteName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  whiteNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'whiteName',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  whiteNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'whiteName', value: ''),
      );
    });
  }

  QueryBuilder<
    GameRecordCollection,
    GameRecordCollection,
    QAfterFilterCondition
  >
  whiteNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'whiteName', value: ''),
      );
    });
  }
}

extension GameRecordCollectionQueryObject
    on
        QueryBuilder<
          GameRecordCollection,
          GameRecordCollection,
          QFilterCondition
        > {}

extension GameRecordCollectionQueryLinks
    on
        QueryBuilder<
          GameRecordCollection,
          GameRecordCollection,
          QFilterCondition
        > {}

extension GameRecordCollectionQuerySortBy
    on QueryBuilder<GameRecordCollection, GameRecordCollection, QSortBy> {
  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  sortByBlackName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'blackName', Sort.asc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  sortByBlackNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'blackName', Sort.desc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  sortByOnlineGameId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'onlineGameId', Sort.asc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  sortByOnlineGameIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'onlineGameId', Sort.desc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  sortByOutcome() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'outcome', Sort.asc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  sortByOutcomeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'outcome', Sort.desc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  sortByPlayedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'playedAt', Sort.asc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  sortByPlayedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'playedAt', Sort.desc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  sortByResult() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'result', Sort.asc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  sortByResultDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'result', Sort.desc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  sortByTimeControlSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timeControlSeconds', Sort.asc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  sortByTimeControlSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timeControlSeconds', Sort.desc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  sortByWhiteName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'whiteName', Sort.asc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  sortByWhiteNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'whiteName', Sort.desc);
    });
  }
}

extension GameRecordCollectionQuerySortThenBy
    on QueryBuilder<GameRecordCollection, GameRecordCollection, QSortThenBy> {
  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  thenByBlackName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'blackName', Sort.asc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  thenByBlackNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'blackName', Sort.desc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  thenByOnlineGameId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'onlineGameId', Sort.asc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  thenByOnlineGameIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'onlineGameId', Sort.desc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  thenByOutcome() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'outcome', Sort.asc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  thenByOutcomeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'outcome', Sort.desc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  thenByPlayedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'playedAt', Sort.asc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  thenByPlayedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'playedAt', Sort.desc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  thenByResult() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'result', Sort.asc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  thenByResultDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'result', Sort.desc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  thenByTimeControlSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timeControlSeconds', Sort.asc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  thenByTimeControlSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timeControlSeconds', Sort.desc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  thenByWhiteName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'whiteName', Sort.asc);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QAfterSortBy>
  thenByWhiteNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'whiteName', Sort.desc);
    });
  }
}

extension GameRecordCollectionQueryWhereDistinct
    on QueryBuilder<GameRecordCollection, GameRecordCollection, QDistinct> {
  QueryBuilder<GameRecordCollection, GameRecordCollection, QDistinct>
  distinctByBlackName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'blackName', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QDistinct>
  distinctByMoves() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'moves');
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QDistinct>
  distinctByOnlineGameId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'onlineGameId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QDistinct>
  distinctByOutcome({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'outcome', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QDistinct>
  distinctByPlayedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'playedAt');
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QDistinct>
  distinctByResult({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'result', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QDistinct>
  distinctByTimeControlSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'timeControlSeconds');
    });
  }

  QueryBuilder<GameRecordCollection, GameRecordCollection, QDistinct>
  distinctByWhiteName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'whiteName', caseSensitive: caseSensitive);
    });
  }
}

extension GameRecordCollectionQueryProperty
    on
        QueryBuilder<
          GameRecordCollection,
          GameRecordCollection,
          QQueryProperty
        > {
  QueryBuilder<GameRecordCollection, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<GameRecordCollection, String, QQueryOperations>
  blackNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'blackName');
    });
  }

  QueryBuilder<GameRecordCollection, List<String>, QQueryOperations>
  movesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'moves');
    });
  }

  QueryBuilder<GameRecordCollection, String?, QQueryOperations>
  onlineGameIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'onlineGameId');
    });
  }

  QueryBuilder<GameRecordCollection, String, QQueryOperations>
  outcomeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'outcome');
    });
  }

  QueryBuilder<GameRecordCollection, DateTime, QQueryOperations>
  playedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'playedAt');
    });
  }

  QueryBuilder<GameRecordCollection, String, QQueryOperations>
  resultProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'result');
    });
  }

  QueryBuilder<GameRecordCollection, int, QQueryOperations>
  timeControlSecondsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'timeControlSeconds');
    });
  }

  QueryBuilder<GameRecordCollection, String, QQueryOperations>
  whiteNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'whiteName');
    });
  }
}
