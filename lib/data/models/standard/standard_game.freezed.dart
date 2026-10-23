// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'standard_game.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StandardGame {

 GameType get type; List<GamePlayer> get players; int get currentRound; bool get finished; DateTime get startTime; StandardGameParameters get parameters; List<List<int>> get rounds;
/// Create a copy of StandardGame
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StandardGameCopyWith<StandardGame> get copyWith => _$StandardGameCopyWithImpl<StandardGame>(this as StandardGame, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StandardGame&&super == other&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.players, players)&&(identical(other.currentRound, currentRound) || other.currentRound == currentRound)&&(identical(other.finished, finished) || other.finished == finished)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.parameters, parameters) || other.parameters == parameters)&&const DeepCollectionEquality().equals(other.rounds, rounds));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,type,const DeepCollectionEquality().hash(players),currentRound,finished,startTime,parameters,const DeepCollectionEquality().hash(rounds));

@override
String toString() {
  return 'StandardGame(type: $type, players: $players, currentRound: $currentRound, finished: $finished, startTime: $startTime, parameters: $parameters, rounds: $rounds)';
}


}

/// @nodoc
abstract mixin class $StandardGameCopyWith<$Res>  {
  factory $StandardGameCopyWith(StandardGame value, $Res Function(StandardGame) _then) = _$StandardGameCopyWithImpl;
@useResult
$Res call({
 GameType type, List<GamePlayer> players, int currentRound, bool finished, DateTime startTime, StandardGameParameters parameters, List<List<int>> rounds
});


$StandardGameParametersCopyWith<$Res> get parameters;

}
/// @nodoc
class _$StandardGameCopyWithImpl<$Res>
    implements $StandardGameCopyWith<$Res> {
  _$StandardGameCopyWithImpl(this._self, this._then);

  final StandardGame _self;
  final $Res Function(StandardGame) _then;

/// Create a copy of StandardGame
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? players = null,Object? currentRound = null,Object? finished = null,Object? startTime = null,Object? parameters = null,Object? rounds = null,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as GameType,players: null == players ? _self.players : players // ignore: cast_nullable_to_non_nullable
as List<GamePlayer>,currentRound: null == currentRound ? _self.currentRound : currentRound // ignore: cast_nullable_to_non_nullable
as int,finished: null == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as bool,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,parameters: null == parameters ? _self.parameters : parameters // ignore: cast_nullable_to_non_nullable
as StandardGameParameters,rounds: null == rounds ? _self.rounds : rounds // ignore: cast_nullable_to_non_nullable
as List<List<int>>,
  ));
}
/// Create a copy of StandardGame
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StandardGameParametersCopyWith<$Res> get parameters {
  
  return $StandardGameParametersCopyWith<$Res>(_self.parameters, (value) {
    return _then(_self.copyWith(parameters: value));
  });
}
}


/// Adds pattern-matching-related methods to [StandardGame].
extension StandardGamePatterns on StandardGame {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StandardGame value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StandardGame() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StandardGame value)  $default,){
final _that = this;
switch (_that) {
case _StandardGame():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StandardGame value)?  $default,){
final _that = this;
switch (_that) {
case _StandardGame() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GameType type,  List<GamePlayer> players,  int currentRound,  bool finished,  DateTime startTime,  StandardGameParameters parameters,  List<List<int>> rounds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StandardGame() when $default != null:
return $default(_that.type,_that.players,_that.currentRound,_that.finished,_that.startTime,_that.parameters,_that.rounds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GameType type,  List<GamePlayer> players,  int currentRound,  bool finished,  DateTime startTime,  StandardGameParameters parameters,  List<List<int>> rounds)  $default,) {final _that = this;
switch (_that) {
case _StandardGame():
return $default(_that.type,_that.players,_that.currentRound,_that.finished,_that.startTime,_that.parameters,_that.rounds);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GameType type,  List<GamePlayer> players,  int currentRound,  bool finished,  DateTime startTime,  StandardGameParameters parameters,  List<List<int>> rounds)?  $default,) {final _that = this;
switch (_that) {
case _StandardGame() when $default != null:
return $default(_that.type,_that.players,_that.currentRound,_that.finished,_that.startTime,_that.parameters,_that.rounds);case _:
  return null;

}
}

}

/// @nodoc


class _StandardGame extends StandardGame {
  const _StandardGame({required this.type, required final  List<GamePlayer> players, required this.currentRound, required this.finished, required this.startTime, required this.parameters, required final  List<List<int>> rounds}): _players = players,_rounds = rounds,super._();
  

@override final  GameType type;
 final  List<GamePlayer> _players;
@override List<GamePlayer> get players {
  if (_players is EqualUnmodifiableListView) return _players;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_players);
}

@override final  int currentRound;
@override final  bool finished;
@override final  DateTime startTime;
@override final  StandardGameParameters parameters;
 final  List<List<int>> _rounds;
@override List<List<int>> get rounds {
  if (_rounds is EqualUnmodifiableListView) return _rounds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rounds);
}


/// Create a copy of StandardGame
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StandardGameCopyWith<_StandardGame> get copyWith => __$StandardGameCopyWithImpl<_StandardGame>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StandardGame&&super == other&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other._players, _players)&&(identical(other.currentRound, currentRound) || other.currentRound == currentRound)&&(identical(other.finished, finished) || other.finished == finished)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.parameters, parameters) || other.parameters == parameters)&&const DeepCollectionEquality().equals(other._rounds, _rounds));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,type,const DeepCollectionEquality().hash(_players),currentRound,finished,startTime,parameters,const DeepCollectionEquality().hash(_rounds));

@override
String toString() {
  return 'StandardGame(type: $type, players: $players, currentRound: $currentRound, finished: $finished, startTime: $startTime, parameters: $parameters, rounds: $rounds)';
}


}

/// @nodoc
abstract mixin class _$StandardGameCopyWith<$Res> implements $StandardGameCopyWith<$Res> {
  factory _$StandardGameCopyWith(_StandardGame value, $Res Function(_StandardGame) _then) = __$StandardGameCopyWithImpl;
@override @useResult
$Res call({
 GameType type, List<GamePlayer> players, int currentRound, bool finished, DateTime startTime, StandardGameParameters parameters, List<List<int>> rounds
});


@override $StandardGameParametersCopyWith<$Res> get parameters;

}
/// @nodoc
class __$StandardGameCopyWithImpl<$Res>
    implements _$StandardGameCopyWith<$Res> {
  __$StandardGameCopyWithImpl(this._self, this._then);

  final _StandardGame _self;
  final $Res Function(_StandardGame) _then;

/// Create a copy of StandardGame
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? players = null,Object? currentRound = null,Object? finished = null,Object? startTime = null,Object? parameters = null,Object? rounds = null,}) {
  return _then(_StandardGame(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as GameType,players: null == players ? _self._players : players // ignore: cast_nullable_to_non_nullable
as List<GamePlayer>,currentRound: null == currentRound ? _self.currentRound : currentRound // ignore: cast_nullable_to_non_nullable
as int,finished: null == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as bool,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,parameters: null == parameters ? _self.parameters : parameters // ignore: cast_nullable_to_non_nullable
as StandardGameParameters,rounds: null == rounds ? _self._rounds : rounds // ignore: cast_nullable_to_non_nullable
as List<List<int>>,
  ));
}

/// Create a copy of StandardGame
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StandardGameParametersCopyWith<$Res> get parameters {
  
  return $StandardGameParametersCopyWith<$Res>(_self.parameters, (value) {
    return _then(_self.copyWith(parameters: value));
  });
}
}

// dart format on
