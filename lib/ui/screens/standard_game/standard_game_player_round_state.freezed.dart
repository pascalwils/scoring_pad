// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'standard_game_player_round_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StandardGamePlayerRoundState {

 String get name; int get colorIndex; int get totalScore; int get roundScore;
/// Create a copy of StandardGamePlayerRoundState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StandardGamePlayerRoundStateCopyWith<StandardGamePlayerRoundState> get copyWith => _$StandardGamePlayerRoundStateCopyWithImpl<StandardGamePlayerRoundState>(this as StandardGamePlayerRoundState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StandardGamePlayerRoundState&&(identical(other.name, name) || other.name == name)&&(identical(other.colorIndex, colorIndex) || other.colorIndex == colorIndex)&&(identical(other.totalScore, totalScore) || other.totalScore == totalScore)&&(identical(other.roundScore, roundScore) || other.roundScore == roundScore));
}


@override
int get hashCode => Object.hash(runtimeType,name,colorIndex,totalScore,roundScore);

@override
String toString() {
  return 'StandardGamePlayerRoundState(name: $name, colorIndex: $colorIndex, totalScore: $totalScore, roundScore: $roundScore)';
}


}

/// @nodoc
abstract mixin class $StandardGamePlayerRoundStateCopyWith<$Res>  {
  factory $StandardGamePlayerRoundStateCopyWith(StandardGamePlayerRoundState value, $Res Function(StandardGamePlayerRoundState) _then) = _$StandardGamePlayerRoundStateCopyWithImpl;
@useResult
$Res call({
 String name, int colorIndex, int totalScore, int roundScore
});




}
/// @nodoc
class _$StandardGamePlayerRoundStateCopyWithImpl<$Res>
    implements $StandardGamePlayerRoundStateCopyWith<$Res> {
  _$StandardGamePlayerRoundStateCopyWithImpl(this._self, this._then);

  final StandardGamePlayerRoundState _self;
  final $Res Function(StandardGamePlayerRoundState) _then;

/// Create a copy of StandardGamePlayerRoundState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? colorIndex = null,Object? totalScore = null,Object? roundScore = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,colorIndex: null == colorIndex ? _self.colorIndex : colorIndex // ignore: cast_nullable_to_non_nullable
as int,totalScore: null == totalScore ? _self.totalScore : totalScore // ignore: cast_nullable_to_non_nullable
as int,roundScore: null == roundScore ? _self.roundScore : roundScore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StandardGamePlayerRoundState].
extension StandardGamePlayerRoundStatePatterns on StandardGamePlayerRoundState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StandardGamePlayerRoundState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StandardGamePlayerRoundState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StandardGamePlayerRoundState value)  $default,){
final _that = this;
switch (_that) {
case _StandardGamePlayerRoundState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StandardGamePlayerRoundState value)?  $default,){
final _that = this;
switch (_that) {
case _StandardGamePlayerRoundState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  int colorIndex,  int totalScore,  int roundScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StandardGamePlayerRoundState() when $default != null:
return $default(_that.name,_that.colorIndex,_that.totalScore,_that.roundScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  int colorIndex,  int totalScore,  int roundScore)  $default,) {final _that = this;
switch (_that) {
case _StandardGamePlayerRoundState():
return $default(_that.name,_that.colorIndex,_that.totalScore,_that.roundScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  int colorIndex,  int totalScore,  int roundScore)?  $default,) {final _that = this;
switch (_that) {
case _StandardGamePlayerRoundState() when $default != null:
return $default(_that.name,_that.colorIndex,_that.totalScore,_that.roundScore);case _:
  return null;

}
}

}

/// @nodoc


class _StandardGamePlayerRoundState implements StandardGamePlayerRoundState {
  const _StandardGamePlayerRoundState({required this.name, required this.colorIndex, required this.totalScore, required this.roundScore});
  

@override final  String name;
@override final  int colorIndex;
@override final  int totalScore;
@override final  int roundScore;

/// Create a copy of StandardGamePlayerRoundState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StandardGamePlayerRoundStateCopyWith<_StandardGamePlayerRoundState> get copyWith => __$StandardGamePlayerRoundStateCopyWithImpl<_StandardGamePlayerRoundState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StandardGamePlayerRoundState&&(identical(other.name, name) || other.name == name)&&(identical(other.colorIndex, colorIndex) || other.colorIndex == colorIndex)&&(identical(other.totalScore, totalScore) || other.totalScore == totalScore)&&(identical(other.roundScore, roundScore) || other.roundScore == roundScore));
}


@override
int get hashCode => Object.hash(runtimeType,name,colorIndex,totalScore,roundScore);

@override
String toString() {
  return 'StandardGamePlayerRoundState(name: $name, colorIndex: $colorIndex, totalScore: $totalScore, roundScore: $roundScore)';
}


}

/// @nodoc
abstract mixin class _$StandardGamePlayerRoundStateCopyWith<$Res> implements $StandardGamePlayerRoundStateCopyWith<$Res> {
  factory _$StandardGamePlayerRoundStateCopyWith(_StandardGamePlayerRoundState value, $Res Function(_StandardGamePlayerRoundState) _then) = __$StandardGamePlayerRoundStateCopyWithImpl;
@override @useResult
$Res call({
 String name, int colorIndex, int totalScore, int roundScore
});




}
/// @nodoc
class __$StandardGamePlayerRoundStateCopyWithImpl<$Res>
    implements _$StandardGamePlayerRoundStateCopyWith<$Res> {
  __$StandardGamePlayerRoundStateCopyWithImpl(this._self, this._then);

  final _StandardGamePlayerRoundState _self;
  final $Res Function(_StandardGamePlayerRoundState) _then;

/// Create a copy of StandardGamePlayerRoundState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? colorIndex = null,Object? totalScore = null,Object? roundScore = null,}) {
  return _then(_StandardGamePlayerRoundState(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,colorIndex: null == colorIndex ? _self.colorIndex : colorIndex // ignore: cast_nullable_to_non_nullable
as int,totalScore: null == totalScore ? _self.totalScore : totalScore // ignore: cast_nullable_to_non_nullable
as int,roundScore: null == roundScore ? _self.roundScore : roundScore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
