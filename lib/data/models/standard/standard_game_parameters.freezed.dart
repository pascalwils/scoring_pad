// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'standard_game_parameters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StandardGameParameters {

 bool get highScoreWins; bool get roundScoreDefined; int get roundScore; bool get authorizedNegativeScore; bool get endScoreDefined; int get endScore;
/// Create a copy of StandardGameParameters
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StandardGameParametersCopyWith<StandardGameParameters> get copyWith => _$StandardGameParametersCopyWithImpl<StandardGameParameters>(this as StandardGameParameters, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StandardGameParameters&&(identical(other.highScoreWins, highScoreWins) || other.highScoreWins == highScoreWins)&&(identical(other.roundScoreDefined, roundScoreDefined) || other.roundScoreDefined == roundScoreDefined)&&(identical(other.roundScore, roundScore) || other.roundScore == roundScore)&&(identical(other.authorizedNegativeScore, authorizedNegativeScore) || other.authorizedNegativeScore == authorizedNegativeScore)&&(identical(other.endScoreDefined, endScoreDefined) || other.endScoreDefined == endScoreDefined)&&(identical(other.endScore, endScore) || other.endScore == endScore));
}


@override
int get hashCode => Object.hash(runtimeType,highScoreWins,roundScoreDefined,roundScore,authorizedNegativeScore,endScoreDefined,endScore);

@override
String toString() {
  return 'StandardGameParameters(highScoreWins: $highScoreWins, roundScoreDefined: $roundScoreDefined, roundScore: $roundScore, authorizedNegativeScore: $authorizedNegativeScore, endScoreDefined: $endScoreDefined, endScore: $endScore)';
}


}

/// @nodoc
abstract mixin class $StandardGameParametersCopyWith<$Res>  {
  factory $StandardGameParametersCopyWith(StandardGameParameters value, $Res Function(StandardGameParameters) _then) = _$StandardGameParametersCopyWithImpl;
@useResult
$Res call({
 bool highScoreWins, bool roundScoreDefined, int roundScore, bool authorizedNegativeScore, bool endScoreDefined, int endScore
});




}
/// @nodoc
class _$StandardGameParametersCopyWithImpl<$Res>
    implements $StandardGameParametersCopyWith<$Res> {
  _$StandardGameParametersCopyWithImpl(this._self, this._then);

  final StandardGameParameters _self;
  final $Res Function(StandardGameParameters) _then;

/// Create a copy of StandardGameParameters
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? highScoreWins = null,Object? roundScoreDefined = null,Object? roundScore = null,Object? authorizedNegativeScore = null,Object? endScoreDefined = null,Object? endScore = null,}) {
  return _then(_self.copyWith(
highScoreWins: null == highScoreWins ? _self.highScoreWins : highScoreWins // ignore: cast_nullable_to_non_nullable
as bool,roundScoreDefined: null == roundScoreDefined ? _self.roundScoreDefined : roundScoreDefined // ignore: cast_nullable_to_non_nullable
as bool,roundScore: null == roundScore ? _self.roundScore : roundScore // ignore: cast_nullable_to_non_nullable
as int,authorizedNegativeScore: null == authorizedNegativeScore ? _self.authorizedNegativeScore : authorizedNegativeScore // ignore: cast_nullable_to_non_nullable
as bool,endScoreDefined: null == endScoreDefined ? _self.endScoreDefined : endScoreDefined // ignore: cast_nullable_to_non_nullable
as bool,endScore: null == endScore ? _self.endScore : endScore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StandardGameParameters].
extension StandardGameParametersPatterns on StandardGameParameters {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StandardGameParameters value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StandardGameParameters() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StandardGameParameters value)  $default,){
final _that = this;
switch (_that) {
case _StandardGameParameters():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StandardGameParameters value)?  $default,){
final _that = this;
switch (_that) {
case _StandardGameParameters() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool highScoreWins,  bool roundScoreDefined,  int roundScore,  bool authorizedNegativeScore,  bool endScoreDefined,  int endScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StandardGameParameters() when $default != null:
return $default(_that.highScoreWins,_that.roundScoreDefined,_that.roundScore,_that.authorizedNegativeScore,_that.endScoreDefined,_that.endScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool highScoreWins,  bool roundScoreDefined,  int roundScore,  bool authorizedNegativeScore,  bool endScoreDefined,  int endScore)  $default,) {final _that = this;
switch (_that) {
case _StandardGameParameters():
return $default(_that.highScoreWins,_that.roundScoreDefined,_that.roundScore,_that.authorizedNegativeScore,_that.endScoreDefined,_that.endScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool highScoreWins,  bool roundScoreDefined,  int roundScore,  bool authorizedNegativeScore,  bool endScoreDefined,  int endScore)?  $default,) {final _that = this;
switch (_that) {
case _StandardGameParameters() when $default != null:
return $default(_that.highScoreWins,_that.roundScoreDefined,_that.roundScore,_that.authorizedNegativeScore,_that.endScoreDefined,_that.endScore);case _:
  return null;

}
}

}

/// @nodoc


class _StandardGameParameters implements StandardGameParameters {
  const _StandardGameParameters({this.highScoreWins = true, this.roundScoreDefined = false, this.roundScore = 0, this.authorizedNegativeScore = false, this.endScoreDefined = false, this.endScore = 0});
  

@override@JsonKey() final  bool highScoreWins;
@override@JsonKey() final  bool roundScoreDefined;
@override@JsonKey() final  int roundScore;
@override@JsonKey() final  bool authorizedNegativeScore;
@override@JsonKey() final  bool endScoreDefined;
@override@JsonKey() final  int endScore;

/// Create a copy of StandardGameParameters
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StandardGameParametersCopyWith<_StandardGameParameters> get copyWith => __$StandardGameParametersCopyWithImpl<_StandardGameParameters>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StandardGameParameters&&(identical(other.highScoreWins, highScoreWins) || other.highScoreWins == highScoreWins)&&(identical(other.roundScoreDefined, roundScoreDefined) || other.roundScoreDefined == roundScoreDefined)&&(identical(other.roundScore, roundScore) || other.roundScore == roundScore)&&(identical(other.authorizedNegativeScore, authorizedNegativeScore) || other.authorizedNegativeScore == authorizedNegativeScore)&&(identical(other.endScoreDefined, endScoreDefined) || other.endScoreDefined == endScoreDefined)&&(identical(other.endScore, endScore) || other.endScore == endScore));
}


@override
int get hashCode => Object.hash(runtimeType,highScoreWins,roundScoreDefined,roundScore,authorizedNegativeScore,endScoreDefined,endScore);

@override
String toString() {
  return 'StandardGameParameters(highScoreWins: $highScoreWins, roundScoreDefined: $roundScoreDefined, roundScore: $roundScore, authorizedNegativeScore: $authorizedNegativeScore, endScoreDefined: $endScoreDefined, endScore: $endScore)';
}


}

/// @nodoc
abstract mixin class _$StandardGameParametersCopyWith<$Res> implements $StandardGameParametersCopyWith<$Res> {
  factory _$StandardGameParametersCopyWith(_StandardGameParameters value, $Res Function(_StandardGameParameters) _then) = __$StandardGameParametersCopyWithImpl;
@override @useResult
$Res call({
 bool highScoreWins, bool roundScoreDefined, int roundScore, bool authorizedNegativeScore, bool endScoreDefined, int endScore
});




}
/// @nodoc
class __$StandardGameParametersCopyWithImpl<$Res>
    implements _$StandardGameParametersCopyWith<$Res> {
  __$StandardGameParametersCopyWithImpl(this._self, this._then);

  final _StandardGameParameters _self;
  final $Res Function(_StandardGameParameters) _then;

/// Create a copy of StandardGameParameters
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? highScoreWins = null,Object? roundScoreDefined = null,Object? roundScore = null,Object? authorizedNegativeScore = null,Object? endScoreDefined = null,Object? endScore = null,}) {
  return _then(_StandardGameParameters(
highScoreWins: null == highScoreWins ? _self.highScoreWins : highScoreWins // ignore: cast_nullable_to_non_nullable
as bool,roundScoreDefined: null == roundScoreDefined ? _self.roundScoreDefined : roundScoreDefined // ignore: cast_nullable_to_non_nullable
as bool,roundScore: null == roundScore ? _self.roundScore : roundScore // ignore: cast_nullable_to_non_nullable
as int,authorizedNegativeScore: null == authorizedNegativeScore ? _self.authorizedNegativeScore : authorizedNegativeScore // ignore: cast_nullable_to_non_nullable
as bool,endScoreDefined: null == endScoreDefined ? _self.endScoreDefined : endScoreDefined // ignore: cast_nullable_to_non_nullable
as bool,endScore: null == endScore ? _self.endScore : endScore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
