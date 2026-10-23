// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'skull_king_player_game.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SkullKingPlayerGame {

 List<SkullKingPlayerRound> get rounds;
/// Create a copy of SkullKingPlayerGame
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkullKingPlayerGameCopyWith<SkullKingPlayerGame> get copyWith => _$SkullKingPlayerGameCopyWithImpl<SkullKingPlayerGame>(this as SkullKingPlayerGame, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SkullKingPlayerGame&&const DeepCollectionEquality().equals(other.rounds, rounds));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rounds));

@override
String toString() {
  return 'SkullKingPlayerGame(rounds: $rounds)';
}


}

/// @nodoc
abstract mixin class $SkullKingPlayerGameCopyWith<$Res>  {
  factory $SkullKingPlayerGameCopyWith(SkullKingPlayerGame value, $Res Function(SkullKingPlayerGame) _then) = _$SkullKingPlayerGameCopyWithImpl;
@useResult
$Res call({
 List<SkullKingPlayerRound> rounds
});




}
/// @nodoc
class _$SkullKingPlayerGameCopyWithImpl<$Res>
    implements $SkullKingPlayerGameCopyWith<$Res> {
  _$SkullKingPlayerGameCopyWithImpl(this._self, this._then);

  final SkullKingPlayerGame _self;
  final $Res Function(SkullKingPlayerGame) _then;

/// Create a copy of SkullKingPlayerGame
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rounds = null,}) {
  return _then(_self.copyWith(
rounds: null == rounds ? _self.rounds : rounds // ignore: cast_nullable_to_non_nullable
as List<SkullKingPlayerRound>,
  ));
}

}


/// Adds pattern-matching-related methods to [SkullKingPlayerGame].
extension SkullKingPlayerGamePatterns on SkullKingPlayerGame {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SkullKingPlayerGame value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SkullKingPlayerGame() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SkullKingPlayerGame value)  $default,){
final _that = this;
switch (_that) {
case _SkullKingPlayerGame():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SkullKingPlayerGame value)?  $default,){
final _that = this;
switch (_that) {
case _SkullKingPlayerGame() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SkullKingPlayerRound> rounds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SkullKingPlayerGame() when $default != null:
return $default(_that.rounds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SkullKingPlayerRound> rounds)  $default,) {final _that = this;
switch (_that) {
case _SkullKingPlayerGame():
return $default(_that.rounds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SkullKingPlayerRound> rounds)?  $default,) {final _that = this;
switch (_that) {
case _SkullKingPlayerGame() when $default != null:
return $default(_that.rounds);case _:
  return null;

}
}

}

/// @nodoc


class _SkullKingPlayerGame extends SkullKingPlayerGame {
  const _SkullKingPlayerGame({required final  List<SkullKingPlayerRound> rounds}): _rounds = rounds,super._();
  

 final  List<SkullKingPlayerRound> _rounds;
@override List<SkullKingPlayerRound> get rounds {
  if (_rounds is EqualUnmodifiableListView) return _rounds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rounds);
}


/// Create a copy of SkullKingPlayerGame
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkullKingPlayerGameCopyWith<_SkullKingPlayerGame> get copyWith => __$SkullKingPlayerGameCopyWithImpl<_SkullKingPlayerGame>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkullKingPlayerGame&&const DeepCollectionEquality().equals(other._rounds, _rounds));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rounds));

@override
String toString() {
  return 'SkullKingPlayerGame(rounds: $rounds)';
}


}

/// @nodoc
abstract mixin class _$SkullKingPlayerGameCopyWith<$Res> implements $SkullKingPlayerGameCopyWith<$Res> {
  factory _$SkullKingPlayerGameCopyWith(_SkullKingPlayerGame value, $Res Function(_SkullKingPlayerGame) _then) = __$SkullKingPlayerGameCopyWithImpl;
@override @useResult
$Res call({
 List<SkullKingPlayerRound> rounds
});




}
/// @nodoc
class __$SkullKingPlayerGameCopyWithImpl<$Res>
    implements _$SkullKingPlayerGameCopyWith<$Res> {
  __$SkullKingPlayerGameCopyWithImpl(this._self, this._then);

  final _SkullKingPlayerGame _self;
  final $Res Function(_SkullKingPlayerGame) _then;

/// Create a copy of SkullKingPlayerGame
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rounds = null,}) {
  return _then(_SkullKingPlayerGame(
rounds: null == rounds ? _self._rounds : rounds // ignore: cast_nullable_to_non_nullable
as List<SkullKingPlayerRound>,
  ));
}


}

// dart format on
