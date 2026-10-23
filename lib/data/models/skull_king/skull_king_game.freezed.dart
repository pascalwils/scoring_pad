// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'skull_king_game.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SkullKingGame {

 List<GamePlayer> get players; int get currentRound; bool get finished; DateTime get startTime; SkullKingGameParameters get parameters; List<SkullKingPlayerGame> get playerGames;
/// Create a copy of SkullKingGame
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkullKingGameCopyWith<SkullKingGame> get copyWith => _$SkullKingGameCopyWithImpl<SkullKingGame>(this as SkullKingGame, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SkullKingGame&&super == other&&const DeepCollectionEquality().equals(other.players, players)&&(identical(other.currentRound, currentRound) || other.currentRound == currentRound)&&(identical(other.finished, finished) || other.finished == finished)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.parameters, parameters) || other.parameters == parameters)&&const DeepCollectionEquality().equals(other.playerGames, playerGames));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,const DeepCollectionEquality().hash(players),currentRound,finished,startTime,parameters,const DeepCollectionEquality().hash(playerGames));

@override
String toString() {
  return 'SkullKingGame(players: $players, currentRound: $currentRound, finished: $finished, startTime: $startTime, parameters: $parameters, playerGames: $playerGames)';
}


}

/// @nodoc
abstract mixin class $SkullKingGameCopyWith<$Res>  {
  factory $SkullKingGameCopyWith(SkullKingGame value, $Res Function(SkullKingGame) _then) = _$SkullKingGameCopyWithImpl;
@useResult
$Res call({
 List<GamePlayer> players, int currentRound, bool finished, DateTime startTime, SkullKingGameParameters parameters, List<SkullKingPlayerGame> playerGames
});


$SkullKingGameParametersCopyWith<$Res> get parameters;

}
/// @nodoc
class _$SkullKingGameCopyWithImpl<$Res>
    implements $SkullKingGameCopyWith<$Res> {
  _$SkullKingGameCopyWithImpl(this._self, this._then);

  final SkullKingGame _self;
  final $Res Function(SkullKingGame) _then;

/// Create a copy of SkullKingGame
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? players = null,Object? currentRound = null,Object? finished = null,Object? startTime = null,Object? parameters = null,Object? playerGames = null,}) {
  return _then(_self.copyWith(
players: null == players ? _self.players : players // ignore: cast_nullable_to_non_nullable
as List<GamePlayer>,currentRound: null == currentRound ? _self.currentRound : currentRound // ignore: cast_nullable_to_non_nullable
as int,finished: null == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as bool,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,parameters: null == parameters ? _self.parameters : parameters // ignore: cast_nullable_to_non_nullable
as SkullKingGameParameters,playerGames: null == playerGames ? _self.playerGames : playerGames // ignore: cast_nullable_to_non_nullable
as List<SkullKingPlayerGame>,
  ));
}
/// Create a copy of SkullKingGame
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SkullKingGameParametersCopyWith<$Res> get parameters {
  
  return $SkullKingGameParametersCopyWith<$Res>(_self.parameters, (value) {
    return _then(_self.copyWith(parameters: value));
  });
}
}


/// Adds pattern-matching-related methods to [SkullKingGame].
extension SkullKingGamePatterns on SkullKingGame {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SkullKingGame value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SkullKingGame() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SkullKingGame value)  $default,){
final _that = this;
switch (_that) {
case _SkullKingGame():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SkullKingGame value)?  $default,){
final _that = this;
switch (_that) {
case _SkullKingGame() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<GamePlayer> players,  int currentRound,  bool finished,  DateTime startTime,  SkullKingGameParameters parameters,  List<SkullKingPlayerGame> playerGames)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SkullKingGame() when $default != null:
return $default(_that.players,_that.currentRound,_that.finished,_that.startTime,_that.parameters,_that.playerGames);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<GamePlayer> players,  int currentRound,  bool finished,  DateTime startTime,  SkullKingGameParameters parameters,  List<SkullKingPlayerGame> playerGames)  $default,) {final _that = this;
switch (_that) {
case _SkullKingGame():
return $default(_that.players,_that.currentRound,_that.finished,_that.startTime,_that.parameters,_that.playerGames);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<GamePlayer> players,  int currentRound,  bool finished,  DateTime startTime,  SkullKingGameParameters parameters,  List<SkullKingPlayerGame> playerGames)?  $default,) {final _that = this;
switch (_that) {
case _SkullKingGame() when $default != null:
return $default(_that.players,_that.currentRound,_that.finished,_that.startTime,_that.parameters,_that.playerGames);case _:
  return null;

}
}

}

/// @nodoc


class _SkullKingGame extends SkullKingGame {
  const _SkullKingGame({required final  List<GamePlayer> players, required this.currentRound, required this.finished, required this.startTime, required this.parameters, required final  List<SkullKingPlayerGame> playerGames}): _players = players,_playerGames = playerGames,super._();
  

 final  List<GamePlayer> _players;
@override List<GamePlayer> get players {
  if (_players is EqualUnmodifiableListView) return _players;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_players);
}

@override final  int currentRound;
@override final  bool finished;
@override final  DateTime startTime;
@override final  SkullKingGameParameters parameters;
 final  List<SkullKingPlayerGame> _playerGames;
@override List<SkullKingPlayerGame> get playerGames {
  if (_playerGames is EqualUnmodifiableListView) return _playerGames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_playerGames);
}


/// Create a copy of SkullKingGame
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkullKingGameCopyWith<_SkullKingGame> get copyWith => __$SkullKingGameCopyWithImpl<_SkullKingGame>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkullKingGame&&super == other&&const DeepCollectionEquality().equals(other._players, _players)&&(identical(other.currentRound, currentRound) || other.currentRound == currentRound)&&(identical(other.finished, finished) || other.finished == finished)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.parameters, parameters) || other.parameters == parameters)&&const DeepCollectionEquality().equals(other._playerGames, _playerGames));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,const DeepCollectionEquality().hash(_players),currentRound,finished,startTime,parameters,const DeepCollectionEquality().hash(_playerGames));

@override
String toString() {
  return 'SkullKingGame(players: $players, currentRound: $currentRound, finished: $finished, startTime: $startTime, parameters: $parameters, playerGames: $playerGames)';
}


}

/// @nodoc
abstract mixin class _$SkullKingGameCopyWith<$Res> implements $SkullKingGameCopyWith<$Res> {
  factory _$SkullKingGameCopyWith(_SkullKingGame value, $Res Function(_SkullKingGame) _then) = __$SkullKingGameCopyWithImpl;
@override @useResult
$Res call({
 List<GamePlayer> players, int currentRound, bool finished, DateTime startTime, SkullKingGameParameters parameters, List<SkullKingPlayerGame> playerGames
});


@override $SkullKingGameParametersCopyWith<$Res> get parameters;

}
/// @nodoc
class __$SkullKingGameCopyWithImpl<$Res>
    implements _$SkullKingGameCopyWith<$Res> {
  __$SkullKingGameCopyWithImpl(this._self, this._then);

  final _SkullKingGame _self;
  final $Res Function(_SkullKingGame) _then;

/// Create a copy of SkullKingGame
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? players = null,Object? currentRound = null,Object? finished = null,Object? startTime = null,Object? parameters = null,Object? playerGames = null,}) {
  return _then(_SkullKingGame(
players: null == players ? _self._players : players // ignore: cast_nullable_to_non_nullable
as List<GamePlayer>,currentRound: null == currentRound ? _self.currentRound : currentRound // ignore: cast_nullable_to_non_nullable
as int,finished: null == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as bool,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,parameters: null == parameters ? _self.parameters : parameters // ignore: cast_nullable_to_non_nullable
as SkullKingGameParameters,playerGames: null == playerGames ? _self._playerGames : playerGames // ignore: cast_nullable_to_non_nullable
as List<SkullKingPlayerGame>,
  ));
}

/// Create a copy of SkullKingGame
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SkullKingGameParametersCopyWith<$Res> get parameters {
  
  return $SkullKingGameParametersCopyWith<$Res>(_self.parameters, (value) {
    return _then(_self.copyWith(parameters: value));
  });
}
}

// dart format on
