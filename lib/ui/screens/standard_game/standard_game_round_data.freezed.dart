// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'standard_game_round_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StandardGameRoundData {

 List<StandardGamePlayerRoundState> get players; int get total; int? get remainder;
/// Create a copy of StandardGameRoundData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StandardGameRoundDataCopyWith<StandardGameRoundData> get copyWith => _$StandardGameRoundDataCopyWithImpl<StandardGameRoundData>(this as StandardGameRoundData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StandardGameRoundData&&const DeepCollectionEquality().equals(other.players, players)&&(identical(other.total, total) || other.total == total)&&(identical(other.remainder, remainder) || other.remainder == remainder));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(players),total,remainder);

@override
String toString() {
  return 'StandardGameRoundData(players: $players, total: $total, remainder: $remainder)';
}


}

/// @nodoc
abstract mixin class $StandardGameRoundDataCopyWith<$Res>  {
  factory $StandardGameRoundDataCopyWith(StandardGameRoundData value, $Res Function(StandardGameRoundData) _then) = _$StandardGameRoundDataCopyWithImpl;
@useResult
$Res call({
 List<StandardGamePlayerRoundState> players, int total, int? remainder
});




}
/// @nodoc
class _$StandardGameRoundDataCopyWithImpl<$Res>
    implements $StandardGameRoundDataCopyWith<$Res> {
  _$StandardGameRoundDataCopyWithImpl(this._self, this._then);

  final StandardGameRoundData _self;
  final $Res Function(StandardGameRoundData) _then;

/// Create a copy of StandardGameRoundData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? players = null,Object? total = null,Object? remainder = freezed,}) {
  return _then(_self.copyWith(
players: null == players ? _self.players : players // ignore: cast_nullable_to_non_nullable
as List<StandardGamePlayerRoundState>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,remainder: freezed == remainder ? _self.remainder : remainder // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StandardGameRoundData].
extension StandardGameRoundDataPatterns on StandardGameRoundData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StandardGameRoundData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StandardGameRoundData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StandardGameRoundData value)  $default,){
final _that = this;
switch (_that) {
case _StandardGameRoundData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StandardGameRoundData value)?  $default,){
final _that = this;
switch (_that) {
case _StandardGameRoundData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<StandardGamePlayerRoundState> players,  int total,  int? remainder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StandardGameRoundData() when $default != null:
return $default(_that.players,_that.total,_that.remainder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<StandardGamePlayerRoundState> players,  int total,  int? remainder)  $default,) {final _that = this;
switch (_that) {
case _StandardGameRoundData():
return $default(_that.players,_that.total,_that.remainder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<StandardGamePlayerRoundState> players,  int total,  int? remainder)?  $default,) {final _that = this;
switch (_that) {
case _StandardGameRoundData() when $default != null:
return $default(_that.players,_that.total,_that.remainder);case _:
  return null;

}
}

}

/// @nodoc


class _StandardGameRoundData implements StandardGameRoundData {
  const _StandardGameRoundData({required final  List<StandardGamePlayerRoundState> players, required this.total, this.remainder}): _players = players;
  

 final  List<StandardGamePlayerRoundState> _players;
@override List<StandardGamePlayerRoundState> get players {
  if (_players is EqualUnmodifiableListView) return _players;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_players);
}

@override final  int total;
@override final  int? remainder;

/// Create a copy of StandardGameRoundData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StandardGameRoundDataCopyWith<_StandardGameRoundData> get copyWith => __$StandardGameRoundDataCopyWithImpl<_StandardGameRoundData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StandardGameRoundData&&const DeepCollectionEquality().equals(other._players, _players)&&(identical(other.total, total) || other.total == total)&&(identical(other.remainder, remainder) || other.remainder == remainder));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_players),total,remainder);

@override
String toString() {
  return 'StandardGameRoundData(players: $players, total: $total, remainder: $remainder)';
}


}

/// @nodoc
abstract mixin class _$StandardGameRoundDataCopyWith<$Res> implements $StandardGameRoundDataCopyWith<$Res> {
  factory _$StandardGameRoundDataCopyWith(_StandardGameRoundData value, $Res Function(_StandardGameRoundData) _then) = __$StandardGameRoundDataCopyWithImpl;
@override @useResult
$Res call({
 List<StandardGamePlayerRoundState> players, int total, int? remainder
});




}
/// @nodoc
class __$StandardGameRoundDataCopyWithImpl<$Res>
    implements _$StandardGameRoundDataCopyWith<$Res> {
  __$StandardGameRoundDataCopyWithImpl(this._self, this._then);

  final _StandardGameRoundData _self;
  final $Res Function(_StandardGameRoundData) _then;

/// Create a copy of StandardGameRoundData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? players = null,Object? total = null,Object? remainder = freezed,}) {
  return _then(_StandardGameRoundData(
players: null == players ? _self._players : players // ignore: cast_nullable_to_non_nullable
as List<StandardGamePlayerRoundState>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,remainder: freezed == remainder ? _self.remainder : remainder // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
