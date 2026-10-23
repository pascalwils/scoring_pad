// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favorites.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Favorites {

 List<GameType> get entries;
/// Create a copy of Favorites
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoritesCopyWith<Favorites> get copyWith => _$FavoritesCopyWithImpl<Favorites>(this as Favorites, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Favorites&&const DeepCollectionEquality().equals(other.entries, entries));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(entries));

@override
String toString() {
  return 'Favorites(entries: $entries)';
}


}

/// @nodoc
abstract mixin class $FavoritesCopyWith<$Res>  {
  factory $FavoritesCopyWith(Favorites value, $Res Function(Favorites) _then) = _$FavoritesCopyWithImpl;
@useResult
$Res call({
 List<GameType> entries
});




}
/// @nodoc
class _$FavoritesCopyWithImpl<$Res>
    implements $FavoritesCopyWith<$Res> {
  _$FavoritesCopyWithImpl(this._self, this._then);

  final Favorites _self;
  final $Res Function(Favorites) _then;

/// Create a copy of Favorites
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entries = null,}) {
  return _then(_self.copyWith(
entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<GameType>,
  ));
}

}


/// Adds pattern-matching-related methods to [Favorites].
extension FavoritesPatterns on Favorites {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Favorites value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Favorites() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Favorites value)  $default,){
final _that = this;
switch (_that) {
case _Favorites():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Favorites value)?  $default,){
final _that = this;
switch (_that) {
case _Favorites() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<GameType> entries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Favorites() when $default != null:
return $default(_that.entries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<GameType> entries)  $default,) {final _that = this;
switch (_that) {
case _Favorites():
return $default(_that.entries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<GameType> entries)?  $default,) {final _that = this;
switch (_that) {
case _Favorites() when $default != null:
return $default(_that.entries);case _:
  return null;

}
}

}

/// @nodoc


class _Favorites extends Favorites {
  const _Favorites({required final  List<GameType> entries}): _entries = entries,super._();
  

 final  List<GameType> _entries;
@override List<GameType> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}


/// Create a copy of Favorites
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoritesCopyWith<_Favorites> get copyWith => __$FavoritesCopyWithImpl<_Favorites>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Favorites&&const DeepCollectionEquality().equals(other._entries, _entries));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_entries));

@override
String toString() {
  return 'Favorites(entries: $entries)';
}


}

/// @nodoc
abstract mixin class _$FavoritesCopyWith<$Res> implements $FavoritesCopyWith<$Res> {
  factory _$FavoritesCopyWith(_Favorites value, $Res Function(_Favorites) _then) = __$FavoritesCopyWithImpl;
@override @useResult
$Res call({
 List<GameType> entries
});




}
/// @nodoc
class __$FavoritesCopyWithImpl<$Res>
    implements _$FavoritesCopyWith<$Res> {
  __$FavoritesCopyWithImpl(this._self, this._then);

  final _Favorites _self;
  final $Res Function(_Favorites) _then;

/// Create a copy of Favorites
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entries = null,}) {
  return _then(_Favorites(
entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<GameType>,
  ));
}


}

// dart format on
