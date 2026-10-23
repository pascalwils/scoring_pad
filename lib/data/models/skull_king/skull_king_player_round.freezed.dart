// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'skull_king_player_round.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SkullKingPlayerRound {

 Map<SkullKingRoundField, int> get fields; bool? get cannonball;
/// Create a copy of SkullKingPlayerRound
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkullKingPlayerRoundCopyWith<SkullKingPlayerRound> get copyWith => _$SkullKingPlayerRoundCopyWithImpl<SkullKingPlayerRound>(this as SkullKingPlayerRound, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SkullKingPlayerRound&&const DeepCollectionEquality().equals(other.fields, fields)&&(identical(other.cannonball, cannonball) || other.cannonball == cannonball));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(fields),cannonball);

@override
String toString() {
  return 'SkullKingPlayerRound(fields: $fields, cannonball: $cannonball)';
}


}

/// @nodoc
abstract mixin class $SkullKingPlayerRoundCopyWith<$Res>  {
  factory $SkullKingPlayerRoundCopyWith(SkullKingPlayerRound value, $Res Function(SkullKingPlayerRound) _then) = _$SkullKingPlayerRoundCopyWithImpl;
@useResult
$Res call({
 Map<SkullKingRoundField, int> fields, bool? cannonball
});




}
/// @nodoc
class _$SkullKingPlayerRoundCopyWithImpl<$Res>
    implements $SkullKingPlayerRoundCopyWith<$Res> {
  _$SkullKingPlayerRoundCopyWithImpl(this._self, this._then);

  final SkullKingPlayerRound _self;
  final $Res Function(SkullKingPlayerRound) _then;

/// Create a copy of SkullKingPlayerRound
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fields = null,Object? cannonball = freezed,}) {
  return _then(_self.copyWith(
fields: null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as Map<SkullKingRoundField, int>,cannonball: freezed == cannonball ? _self.cannonball : cannonball // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [SkullKingPlayerRound].
extension SkullKingPlayerRoundPatterns on SkullKingPlayerRound {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SkullKingPlayerRound value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SkullKingPlayerRound() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SkullKingPlayerRound value)  $default,){
final _that = this;
switch (_that) {
case _SkullKingPlayerRound():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SkullKingPlayerRound value)?  $default,){
final _that = this;
switch (_that) {
case _SkullKingPlayerRound() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<SkullKingRoundField, int> fields,  bool? cannonball)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SkullKingPlayerRound() when $default != null:
return $default(_that.fields,_that.cannonball);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<SkullKingRoundField, int> fields,  bool? cannonball)  $default,) {final _that = this;
switch (_that) {
case _SkullKingPlayerRound():
return $default(_that.fields,_that.cannonball);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<SkullKingRoundField, int> fields,  bool? cannonball)?  $default,) {final _that = this;
switch (_that) {
case _SkullKingPlayerRound() when $default != null:
return $default(_that.fields,_that.cannonball);case _:
  return null;

}
}

}

/// @nodoc


class _SkullKingPlayerRound extends SkullKingPlayerRound {
  const _SkullKingPlayerRound({final  Map<SkullKingRoundField, int> fields = const {}, this.cannonball = null}): _fields = fields,super._();
  

 final  Map<SkullKingRoundField, int> _fields;
@override@JsonKey() Map<SkullKingRoundField, int> get fields {
  if (_fields is EqualUnmodifiableMapView) return _fields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_fields);
}

@override@JsonKey() final  bool? cannonball;

/// Create a copy of SkullKingPlayerRound
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkullKingPlayerRoundCopyWith<_SkullKingPlayerRound> get copyWith => __$SkullKingPlayerRoundCopyWithImpl<_SkullKingPlayerRound>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkullKingPlayerRound&&const DeepCollectionEquality().equals(other._fields, _fields)&&(identical(other.cannonball, cannonball) || other.cannonball == cannonball));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_fields),cannonball);

@override
String toString() {
  return 'SkullKingPlayerRound(fields: $fields, cannonball: $cannonball)';
}


}

/// @nodoc
abstract mixin class _$SkullKingPlayerRoundCopyWith<$Res> implements $SkullKingPlayerRoundCopyWith<$Res> {
  factory _$SkullKingPlayerRoundCopyWith(_SkullKingPlayerRound value, $Res Function(_SkullKingPlayerRound) _then) = __$SkullKingPlayerRoundCopyWithImpl;
@override @useResult
$Res call({
 Map<SkullKingRoundField, int> fields, bool? cannonball
});




}
/// @nodoc
class __$SkullKingPlayerRoundCopyWithImpl<$Res>
    implements _$SkullKingPlayerRoundCopyWith<$Res> {
  __$SkullKingPlayerRoundCopyWithImpl(this._self, this._then);

  final _SkullKingPlayerRound _self;
  final $Res Function(_SkullKingPlayerRound) _then;

/// Create a copy of SkullKingPlayerRound
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fields = null,Object? cannonball = freezed,}) {
  return _then(_SkullKingPlayerRound(
fields: null == fields ? _self._fields : fields // ignore: cast_nullable_to_non_nullable
as Map<SkullKingRoundField, int>,cannonball: freezed == cannonball ? _self.cannonball : cannonball // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
