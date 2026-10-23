// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'score_widget_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlayerScore {

 GamePlayer get player; List<int> get scores;
/// Create a copy of PlayerScore
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayerScoreCopyWith<PlayerScore> get copyWith => _$PlayerScoreCopyWithImpl<PlayerScore>(this as PlayerScore, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayerScore&&(identical(other.player, player) || other.player == player)&&const DeepCollectionEquality().equals(other.scores, scores));
}


@override
int get hashCode => Object.hash(runtimeType,player,const DeepCollectionEquality().hash(scores));

@override
String toString() {
  return 'PlayerScore(player: $player, scores: $scores)';
}


}

/// @nodoc
abstract mixin class $PlayerScoreCopyWith<$Res>  {
  factory $PlayerScoreCopyWith(PlayerScore value, $Res Function(PlayerScore) _then) = _$PlayerScoreCopyWithImpl;
@useResult
$Res call({
 GamePlayer player, List<int> scores
});


$GamePlayerCopyWith<$Res> get player;

}
/// @nodoc
class _$PlayerScoreCopyWithImpl<$Res>
    implements $PlayerScoreCopyWith<$Res> {
  _$PlayerScoreCopyWithImpl(this._self, this._then);

  final PlayerScore _self;
  final $Res Function(PlayerScore) _then;

/// Create a copy of PlayerScore
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? player = null,Object? scores = null,}) {
  return _then(_self.copyWith(
player: null == player ? _self.player : player // ignore: cast_nullable_to_non_nullable
as GamePlayer,scores: null == scores ? _self.scores : scores // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}
/// Create a copy of PlayerScore
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GamePlayerCopyWith<$Res> get player {
  
  return $GamePlayerCopyWith<$Res>(_self.player, (value) {
    return _then(_self.copyWith(player: value));
  });
}
}


/// Adds pattern-matching-related methods to [PlayerScore].
extension PlayerScorePatterns on PlayerScore {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayerScore value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayerScore() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayerScore value)  $default,){
final _that = this;
switch (_that) {
case _PlayerScore():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayerScore value)?  $default,){
final _that = this;
switch (_that) {
case _PlayerScore() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GamePlayer player,  List<int> scores)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayerScore() when $default != null:
return $default(_that.player,_that.scores);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GamePlayer player,  List<int> scores)  $default,) {final _that = this;
switch (_that) {
case _PlayerScore():
return $default(_that.player,_that.scores);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GamePlayer player,  List<int> scores)?  $default,) {final _that = this;
switch (_that) {
case _PlayerScore() when $default != null:
return $default(_that.player,_that.scores);case _:
  return null;

}
}

}

/// @nodoc


class _PlayerScore implements PlayerScore {
  const _PlayerScore({required this.player, required final  List<int> scores}): _scores = scores;
  

@override final  GamePlayer player;
 final  List<int> _scores;
@override List<int> get scores {
  if (_scores is EqualUnmodifiableListView) return _scores;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scores);
}


/// Create a copy of PlayerScore
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayerScoreCopyWith<_PlayerScore> get copyWith => __$PlayerScoreCopyWithImpl<_PlayerScore>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayerScore&&(identical(other.player, player) || other.player == player)&&const DeepCollectionEquality().equals(other._scores, _scores));
}


@override
int get hashCode => Object.hash(runtimeType,player,const DeepCollectionEquality().hash(_scores));

@override
String toString() {
  return 'PlayerScore(player: $player, scores: $scores)';
}


}

/// @nodoc
abstract mixin class _$PlayerScoreCopyWith<$Res> implements $PlayerScoreCopyWith<$Res> {
  factory _$PlayerScoreCopyWith(_PlayerScore value, $Res Function(_PlayerScore) _then) = __$PlayerScoreCopyWithImpl;
@override @useResult
$Res call({
 GamePlayer player, List<int> scores
});


@override $GamePlayerCopyWith<$Res> get player;

}
/// @nodoc
class __$PlayerScoreCopyWithImpl<$Res>
    implements _$PlayerScoreCopyWith<$Res> {
  __$PlayerScoreCopyWithImpl(this._self, this._then);

  final _PlayerScore _self;
  final $Res Function(_PlayerScore) _then;

/// Create a copy of PlayerScore
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? player = null,Object? scores = null,}) {
  return _then(_PlayerScore(
player: null == player ? _self.player : player // ignore: cast_nullable_to_non_nullable
as GamePlayer,scores: null == scores ? _self._scores : scores // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

/// Create a copy of PlayerScore
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GamePlayerCopyWith<$Res> get player {
  
  return $GamePlayerCopyWith<$Res>(_self.player, (value) {
    return _then(_self.copyWith(player: value));
  });
}
}

/// @nodoc
mixin _$ScoreWidgetState {

 List<PlayerScore> get scores;
/// Create a copy of ScoreWidgetState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScoreWidgetStateCopyWith<ScoreWidgetState> get copyWith => _$ScoreWidgetStateCopyWithImpl<ScoreWidgetState>(this as ScoreWidgetState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScoreWidgetState&&const DeepCollectionEquality().equals(other.scores, scores));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(scores));

@override
String toString() {
  return 'ScoreWidgetState(scores: $scores)';
}


}

/// @nodoc
abstract mixin class $ScoreWidgetStateCopyWith<$Res>  {
  factory $ScoreWidgetStateCopyWith(ScoreWidgetState value, $Res Function(ScoreWidgetState) _then) = _$ScoreWidgetStateCopyWithImpl;
@useResult
$Res call({
 List<PlayerScore> scores
});




}
/// @nodoc
class _$ScoreWidgetStateCopyWithImpl<$Res>
    implements $ScoreWidgetStateCopyWith<$Res> {
  _$ScoreWidgetStateCopyWithImpl(this._self, this._then);

  final ScoreWidgetState _self;
  final $Res Function(ScoreWidgetState) _then;

/// Create a copy of ScoreWidgetState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scores = null,}) {
  return _then(_self.copyWith(
scores: null == scores ? _self.scores : scores // ignore: cast_nullable_to_non_nullable
as List<PlayerScore>,
  ));
}

}


/// Adds pattern-matching-related methods to [ScoreWidgetState].
extension ScoreWidgetStatePatterns on ScoreWidgetState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScoreWidgetState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScoreWidgetState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScoreWidgetState value)  $default,){
final _that = this;
switch (_that) {
case _ScoreWidgetState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScoreWidgetState value)?  $default,){
final _that = this;
switch (_that) {
case _ScoreWidgetState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PlayerScore> scores)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScoreWidgetState() when $default != null:
return $default(_that.scores);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PlayerScore> scores)  $default,) {final _that = this;
switch (_that) {
case _ScoreWidgetState():
return $default(_that.scores);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PlayerScore> scores)?  $default,) {final _that = this;
switch (_that) {
case _ScoreWidgetState() when $default != null:
return $default(_that.scores);case _:
  return null;

}
}

}

/// @nodoc


class _ScoreWidgetState implements ScoreWidgetState {
  const _ScoreWidgetState({required final  List<PlayerScore> scores}): _scores = scores;
  

 final  List<PlayerScore> _scores;
@override List<PlayerScore> get scores {
  if (_scores is EqualUnmodifiableListView) return _scores;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scores);
}


/// Create a copy of ScoreWidgetState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScoreWidgetStateCopyWith<_ScoreWidgetState> get copyWith => __$ScoreWidgetStateCopyWithImpl<_ScoreWidgetState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScoreWidgetState&&const DeepCollectionEquality().equals(other._scores, _scores));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_scores));

@override
String toString() {
  return 'ScoreWidgetState(scores: $scores)';
}


}

/// @nodoc
abstract mixin class _$ScoreWidgetStateCopyWith<$Res> implements $ScoreWidgetStateCopyWith<$Res> {
  factory _$ScoreWidgetStateCopyWith(_ScoreWidgetState value, $Res Function(_ScoreWidgetState) _then) = __$ScoreWidgetStateCopyWithImpl;
@override @useResult
$Res call({
 List<PlayerScore> scores
});




}
/// @nodoc
class __$ScoreWidgetStateCopyWithImpl<$Res>
    implements _$ScoreWidgetStateCopyWith<$Res> {
  __$ScoreWidgetStateCopyWithImpl(this._self, this._then);

  final _ScoreWidgetState _self;
  final $Res Function(_ScoreWidgetState) _then;

/// Create a copy of ScoreWidgetState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scores = null,}) {
  return _then(_ScoreWidgetState(
scores: null == scores ? _self._scores : scores // ignore: cast_nullable_to_non_nullable
as List<PlayerScore>,
  ));
}


}

// dart format on
