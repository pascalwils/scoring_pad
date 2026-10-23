// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'skull_king_game_parameters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SkullKingGameParameters {

 SkullKingGameMode get mode; SkullKingRules get rules; bool get lootCardsPresent; bool get advancedPirateAbilitiesEnabled; bool get additionalBonusesEnabled; bool get rascalScore; bool get rascalCannonball;
/// Create a copy of SkullKingGameParameters
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkullKingGameParametersCopyWith<SkullKingGameParameters> get copyWith => _$SkullKingGameParametersCopyWithImpl<SkullKingGameParameters>(this as SkullKingGameParameters, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SkullKingGameParameters&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.rules, rules) || other.rules == rules)&&(identical(other.lootCardsPresent, lootCardsPresent) || other.lootCardsPresent == lootCardsPresent)&&(identical(other.advancedPirateAbilitiesEnabled, advancedPirateAbilitiesEnabled) || other.advancedPirateAbilitiesEnabled == advancedPirateAbilitiesEnabled)&&(identical(other.additionalBonusesEnabled, additionalBonusesEnabled) || other.additionalBonusesEnabled == additionalBonusesEnabled)&&(identical(other.rascalScore, rascalScore) || other.rascalScore == rascalScore)&&(identical(other.rascalCannonball, rascalCannonball) || other.rascalCannonball == rascalCannonball));
}


@override
int get hashCode => Object.hash(runtimeType,mode,rules,lootCardsPresent,advancedPirateAbilitiesEnabled,additionalBonusesEnabled,rascalScore,rascalCannonball);

@override
String toString() {
  return 'SkullKingGameParameters(mode: $mode, rules: $rules, lootCardsPresent: $lootCardsPresent, advancedPirateAbilitiesEnabled: $advancedPirateAbilitiesEnabled, additionalBonusesEnabled: $additionalBonusesEnabled, rascalScore: $rascalScore, rascalCannonball: $rascalCannonball)';
}


}

/// @nodoc
abstract mixin class $SkullKingGameParametersCopyWith<$Res>  {
  factory $SkullKingGameParametersCopyWith(SkullKingGameParameters value, $Res Function(SkullKingGameParameters) _then) = _$SkullKingGameParametersCopyWithImpl;
@useResult
$Res call({
 SkullKingGameMode mode, SkullKingRules rules, bool lootCardsPresent, bool advancedPirateAbilitiesEnabled, bool additionalBonusesEnabled, bool rascalScore, bool rascalCannonball
});




}
/// @nodoc
class _$SkullKingGameParametersCopyWithImpl<$Res>
    implements $SkullKingGameParametersCopyWith<$Res> {
  _$SkullKingGameParametersCopyWithImpl(this._self, this._then);

  final SkullKingGameParameters _self;
  final $Res Function(SkullKingGameParameters) _then;

/// Create a copy of SkullKingGameParameters
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mode = null,Object? rules = null,Object? lootCardsPresent = null,Object? advancedPirateAbilitiesEnabled = null,Object? additionalBonusesEnabled = null,Object? rascalScore = null,Object? rascalCannonball = null,}) {
  return _then(_self.copyWith(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as SkullKingGameMode,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as SkullKingRules,lootCardsPresent: null == lootCardsPresent ? _self.lootCardsPresent : lootCardsPresent // ignore: cast_nullable_to_non_nullable
as bool,advancedPirateAbilitiesEnabled: null == advancedPirateAbilitiesEnabled ? _self.advancedPirateAbilitiesEnabled : advancedPirateAbilitiesEnabled // ignore: cast_nullable_to_non_nullable
as bool,additionalBonusesEnabled: null == additionalBonusesEnabled ? _self.additionalBonusesEnabled : additionalBonusesEnabled // ignore: cast_nullable_to_non_nullable
as bool,rascalScore: null == rascalScore ? _self.rascalScore : rascalScore // ignore: cast_nullable_to_non_nullable
as bool,rascalCannonball: null == rascalCannonball ? _self.rascalCannonball : rascalCannonball // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SkullKingGameParameters].
extension SkullKingGameParametersPatterns on SkullKingGameParameters {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SkullKingGameParameters value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SkullKingGameParameters() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SkullKingGameParameters value)  $default,){
final _that = this;
switch (_that) {
case _SkullKingGameParameters():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SkullKingGameParameters value)?  $default,){
final _that = this;
switch (_that) {
case _SkullKingGameParameters() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SkullKingGameMode mode,  SkullKingRules rules,  bool lootCardsPresent,  bool advancedPirateAbilitiesEnabled,  bool additionalBonusesEnabled,  bool rascalScore,  bool rascalCannonball)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SkullKingGameParameters() when $default != null:
return $default(_that.mode,_that.rules,_that.lootCardsPresent,_that.advancedPirateAbilitiesEnabled,_that.additionalBonusesEnabled,_that.rascalScore,_that.rascalCannonball);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SkullKingGameMode mode,  SkullKingRules rules,  bool lootCardsPresent,  bool advancedPirateAbilitiesEnabled,  bool additionalBonusesEnabled,  bool rascalScore,  bool rascalCannonball)  $default,) {final _that = this;
switch (_that) {
case _SkullKingGameParameters():
return $default(_that.mode,_that.rules,_that.lootCardsPresent,_that.advancedPirateAbilitiesEnabled,_that.additionalBonusesEnabled,_that.rascalScore,_that.rascalCannonball);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SkullKingGameMode mode,  SkullKingRules rules,  bool lootCardsPresent,  bool advancedPirateAbilitiesEnabled,  bool additionalBonusesEnabled,  bool rascalScore,  bool rascalCannonball)?  $default,) {final _that = this;
switch (_that) {
case _SkullKingGameParameters() when $default != null:
return $default(_that.mode,_that.rules,_that.lootCardsPresent,_that.advancedPirateAbilitiesEnabled,_that.additionalBonusesEnabled,_that.rascalScore,_that.rascalCannonball);case _:
  return null;

}
}

}

/// @nodoc


class _SkullKingGameParameters implements SkullKingGameParameters {
  const _SkullKingGameParameters({this.mode = SkullKingGameMode.regular, this.rules = SkullKingRules.initial, this.lootCardsPresent = false, this.advancedPirateAbilitiesEnabled = false, this.additionalBonusesEnabled = false, this.rascalScore = false, this.rascalCannonball = false});
  

@override@JsonKey() final  SkullKingGameMode mode;
@override@JsonKey() final  SkullKingRules rules;
@override@JsonKey() final  bool lootCardsPresent;
@override@JsonKey() final  bool advancedPirateAbilitiesEnabled;
@override@JsonKey() final  bool additionalBonusesEnabled;
@override@JsonKey() final  bool rascalScore;
@override@JsonKey() final  bool rascalCannonball;

/// Create a copy of SkullKingGameParameters
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkullKingGameParametersCopyWith<_SkullKingGameParameters> get copyWith => __$SkullKingGameParametersCopyWithImpl<_SkullKingGameParameters>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkullKingGameParameters&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.rules, rules) || other.rules == rules)&&(identical(other.lootCardsPresent, lootCardsPresent) || other.lootCardsPresent == lootCardsPresent)&&(identical(other.advancedPirateAbilitiesEnabled, advancedPirateAbilitiesEnabled) || other.advancedPirateAbilitiesEnabled == advancedPirateAbilitiesEnabled)&&(identical(other.additionalBonusesEnabled, additionalBonusesEnabled) || other.additionalBonusesEnabled == additionalBonusesEnabled)&&(identical(other.rascalScore, rascalScore) || other.rascalScore == rascalScore)&&(identical(other.rascalCannonball, rascalCannonball) || other.rascalCannonball == rascalCannonball));
}


@override
int get hashCode => Object.hash(runtimeType,mode,rules,lootCardsPresent,advancedPirateAbilitiesEnabled,additionalBonusesEnabled,rascalScore,rascalCannonball);

@override
String toString() {
  return 'SkullKingGameParameters(mode: $mode, rules: $rules, lootCardsPresent: $lootCardsPresent, advancedPirateAbilitiesEnabled: $advancedPirateAbilitiesEnabled, additionalBonusesEnabled: $additionalBonusesEnabled, rascalScore: $rascalScore, rascalCannonball: $rascalCannonball)';
}


}

/// @nodoc
abstract mixin class _$SkullKingGameParametersCopyWith<$Res> implements $SkullKingGameParametersCopyWith<$Res> {
  factory _$SkullKingGameParametersCopyWith(_SkullKingGameParameters value, $Res Function(_SkullKingGameParameters) _then) = __$SkullKingGameParametersCopyWithImpl;
@override @useResult
$Res call({
 SkullKingGameMode mode, SkullKingRules rules, bool lootCardsPresent, bool advancedPirateAbilitiesEnabled, bool additionalBonusesEnabled, bool rascalScore, bool rascalCannonball
});




}
/// @nodoc
class __$SkullKingGameParametersCopyWithImpl<$Res>
    implements _$SkullKingGameParametersCopyWith<$Res> {
  __$SkullKingGameParametersCopyWithImpl(this._self, this._then);

  final _SkullKingGameParameters _self;
  final $Res Function(_SkullKingGameParameters) _then;

/// Create a copy of SkullKingGameParameters
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mode = null,Object? rules = null,Object? lootCardsPresent = null,Object? advancedPirateAbilitiesEnabled = null,Object? additionalBonusesEnabled = null,Object? rascalScore = null,Object? rascalCannonball = null,}) {
  return _then(_SkullKingGameParameters(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as SkullKingGameMode,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as SkullKingRules,lootCardsPresent: null == lootCardsPresent ? _self.lootCardsPresent : lootCardsPresent // ignore: cast_nullable_to_non_nullable
as bool,advancedPirateAbilitiesEnabled: null == advancedPirateAbilitiesEnabled ? _self.advancedPirateAbilitiesEnabled : advancedPirateAbilitiesEnabled // ignore: cast_nullable_to_non_nullable
as bool,additionalBonusesEnabled: null == additionalBonusesEnabled ? _self.additionalBonusesEnabled : additionalBonusesEnabled // ignore: cast_nullable_to_non_nullable
as bool,rascalScore: null == rascalScore ? _self.rascalScore : rascalScore // ignore: cast_nullable_to_non_nullable
as bool,rascalCannonball: null == rascalCannonball ? _self.rascalCannonball : rascalCannonball // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
