// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'standard_game_round_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StandardGameRoundViewModel {

 StandardGameRoundData get roundData; GameType get gameType; String? get rulesFilename; int get currentRound; bool get isGameEnd; bool get canEndCurrentRound; ScoreWidgetState get scoreState;
/// Create a copy of StandardGameRoundViewModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StandardGameRoundViewModelCopyWith<StandardGameRoundViewModel> get copyWith => _$StandardGameRoundViewModelCopyWithImpl<StandardGameRoundViewModel>(this as StandardGameRoundViewModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StandardGameRoundViewModel&&(identical(other.roundData, roundData) || other.roundData == roundData)&&(identical(other.gameType, gameType) || other.gameType == gameType)&&(identical(other.rulesFilename, rulesFilename) || other.rulesFilename == rulesFilename)&&(identical(other.currentRound, currentRound) || other.currentRound == currentRound)&&(identical(other.isGameEnd, isGameEnd) || other.isGameEnd == isGameEnd)&&(identical(other.canEndCurrentRound, canEndCurrentRound) || other.canEndCurrentRound == canEndCurrentRound)&&(identical(other.scoreState, scoreState) || other.scoreState == scoreState));
}


@override
int get hashCode => Object.hash(runtimeType,roundData,gameType,rulesFilename,currentRound,isGameEnd,canEndCurrentRound,scoreState);

@override
String toString() {
  return 'StandardGameRoundViewModel(roundData: $roundData, gameType: $gameType, rulesFilename: $rulesFilename, currentRound: $currentRound, isGameEnd: $isGameEnd, canEndCurrentRound: $canEndCurrentRound, scoreState: $scoreState)';
}


}

/// @nodoc
abstract mixin class $StandardGameRoundViewModelCopyWith<$Res>  {
  factory $StandardGameRoundViewModelCopyWith(StandardGameRoundViewModel value, $Res Function(StandardGameRoundViewModel) _then) = _$StandardGameRoundViewModelCopyWithImpl;
@useResult
$Res call({
 StandardGameRoundData roundData, GameType gameType, String? rulesFilename, int currentRound, bool isGameEnd, bool canEndCurrentRound, ScoreWidgetState scoreState
});


$StandardGameRoundDataCopyWith<$Res> get roundData;$ScoreWidgetStateCopyWith<$Res> get scoreState;

}
/// @nodoc
class _$StandardGameRoundViewModelCopyWithImpl<$Res>
    implements $StandardGameRoundViewModelCopyWith<$Res> {
  _$StandardGameRoundViewModelCopyWithImpl(this._self, this._then);

  final StandardGameRoundViewModel _self;
  final $Res Function(StandardGameRoundViewModel) _then;

/// Create a copy of StandardGameRoundViewModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? roundData = null,Object? gameType = null,Object? rulesFilename = freezed,Object? currentRound = null,Object? isGameEnd = null,Object? canEndCurrentRound = null,Object? scoreState = null,}) {
  return _then(_self.copyWith(
roundData: null == roundData ? _self.roundData : roundData // ignore: cast_nullable_to_non_nullable
as StandardGameRoundData,gameType: null == gameType ? _self.gameType : gameType // ignore: cast_nullable_to_non_nullable
as GameType,rulesFilename: freezed == rulesFilename ? _self.rulesFilename : rulesFilename // ignore: cast_nullable_to_non_nullable
as String?,currentRound: null == currentRound ? _self.currentRound : currentRound // ignore: cast_nullable_to_non_nullable
as int,isGameEnd: null == isGameEnd ? _self.isGameEnd : isGameEnd // ignore: cast_nullable_to_non_nullable
as bool,canEndCurrentRound: null == canEndCurrentRound ? _self.canEndCurrentRound : canEndCurrentRound // ignore: cast_nullable_to_non_nullable
as bool,scoreState: null == scoreState ? _self.scoreState : scoreState // ignore: cast_nullable_to_non_nullable
as ScoreWidgetState,
  ));
}
/// Create a copy of StandardGameRoundViewModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StandardGameRoundDataCopyWith<$Res> get roundData {
  
  return $StandardGameRoundDataCopyWith<$Res>(_self.roundData, (value) {
    return _then(_self.copyWith(roundData: value));
  });
}/// Create a copy of StandardGameRoundViewModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScoreWidgetStateCopyWith<$Res> get scoreState {
  
  return $ScoreWidgetStateCopyWith<$Res>(_self.scoreState, (value) {
    return _then(_self.copyWith(scoreState: value));
  });
}
}


/// Adds pattern-matching-related methods to [StandardGameRoundViewModel].
extension StandardGameRoundViewModelPatterns on StandardGameRoundViewModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StandardGameRoundViewModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StandardGameRoundViewModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StandardGameRoundViewModel value)  $default,){
final _that = this;
switch (_that) {
case _StandardGameRoundViewModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StandardGameRoundViewModel value)?  $default,){
final _that = this;
switch (_that) {
case _StandardGameRoundViewModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StandardGameRoundData roundData,  GameType gameType,  String? rulesFilename,  int currentRound,  bool isGameEnd,  bool canEndCurrentRound,  ScoreWidgetState scoreState)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StandardGameRoundViewModel() when $default != null:
return $default(_that.roundData,_that.gameType,_that.rulesFilename,_that.currentRound,_that.isGameEnd,_that.canEndCurrentRound,_that.scoreState);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StandardGameRoundData roundData,  GameType gameType,  String? rulesFilename,  int currentRound,  bool isGameEnd,  bool canEndCurrentRound,  ScoreWidgetState scoreState)  $default,) {final _that = this;
switch (_that) {
case _StandardGameRoundViewModel():
return $default(_that.roundData,_that.gameType,_that.rulesFilename,_that.currentRound,_that.isGameEnd,_that.canEndCurrentRound,_that.scoreState);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StandardGameRoundData roundData,  GameType gameType,  String? rulesFilename,  int currentRound,  bool isGameEnd,  bool canEndCurrentRound,  ScoreWidgetState scoreState)?  $default,) {final _that = this;
switch (_that) {
case _StandardGameRoundViewModel() when $default != null:
return $default(_that.roundData,_that.gameType,_that.rulesFilename,_that.currentRound,_that.isGameEnd,_that.canEndCurrentRound,_that.scoreState);case _:
  return null;

}
}

}

/// @nodoc


class _StandardGameRoundViewModel extends StandardGameRoundViewModel {
  const _StandardGameRoundViewModel({required this.roundData, required this.gameType, required this.rulesFilename, required this.currentRound, required this.isGameEnd, required this.canEndCurrentRound, required this.scoreState}): super._();
  

@override final  StandardGameRoundData roundData;
@override final  GameType gameType;
@override final  String? rulesFilename;
@override final  int currentRound;
@override final  bool isGameEnd;
@override final  bool canEndCurrentRound;
@override final  ScoreWidgetState scoreState;

/// Create a copy of StandardGameRoundViewModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StandardGameRoundViewModelCopyWith<_StandardGameRoundViewModel> get copyWith => __$StandardGameRoundViewModelCopyWithImpl<_StandardGameRoundViewModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StandardGameRoundViewModel&&(identical(other.roundData, roundData) || other.roundData == roundData)&&(identical(other.gameType, gameType) || other.gameType == gameType)&&(identical(other.rulesFilename, rulesFilename) || other.rulesFilename == rulesFilename)&&(identical(other.currentRound, currentRound) || other.currentRound == currentRound)&&(identical(other.isGameEnd, isGameEnd) || other.isGameEnd == isGameEnd)&&(identical(other.canEndCurrentRound, canEndCurrentRound) || other.canEndCurrentRound == canEndCurrentRound)&&(identical(other.scoreState, scoreState) || other.scoreState == scoreState));
}


@override
int get hashCode => Object.hash(runtimeType,roundData,gameType,rulesFilename,currentRound,isGameEnd,canEndCurrentRound,scoreState);

@override
String toString() {
  return 'StandardGameRoundViewModel(roundData: $roundData, gameType: $gameType, rulesFilename: $rulesFilename, currentRound: $currentRound, isGameEnd: $isGameEnd, canEndCurrentRound: $canEndCurrentRound, scoreState: $scoreState)';
}


}

/// @nodoc
abstract mixin class _$StandardGameRoundViewModelCopyWith<$Res> implements $StandardGameRoundViewModelCopyWith<$Res> {
  factory _$StandardGameRoundViewModelCopyWith(_StandardGameRoundViewModel value, $Res Function(_StandardGameRoundViewModel) _then) = __$StandardGameRoundViewModelCopyWithImpl;
@override @useResult
$Res call({
 StandardGameRoundData roundData, GameType gameType, String? rulesFilename, int currentRound, bool isGameEnd, bool canEndCurrentRound, ScoreWidgetState scoreState
});


@override $StandardGameRoundDataCopyWith<$Res> get roundData;@override $ScoreWidgetStateCopyWith<$Res> get scoreState;

}
/// @nodoc
class __$StandardGameRoundViewModelCopyWithImpl<$Res>
    implements _$StandardGameRoundViewModelCopyWith<$Res> {
  __$StandardGameRoundViewModelCopyWithImpl(this._self, this._then);

  final _StandardGameRoundViewModel _self;
  final $Res Function(_StandardGameRoundViewModel) _then;

/// Create a copy of StandardGameRoundViewModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? roundData = null,Object? gameType = null,Object? rulesFilename = freezed,Object? currentRound = null,Object? isGameEnd = null,Object? canEndCurrentRound = null,Object? scoreState = null,}) {
  return _then(_StandardGameRoundViewModel(
roundData: null == roundData ? _self.roundData : roundData // ignore: cast_nullable_to_non_nullable
as StandardGameRoundData,gameType: null == gameType ? _self.gameType : gameType // ignore: cast_nullable_to_non_nullable
as GameType,rulesFilename: freezed == rulesFilename ? _self.rulesFilename : rulesFilename // ignore: cast_nullable_to_non_nullable
as String?,currentRound: null == currentRound ? _self.currentRound : currentRound // ignore: cast_nullable_to_non_nullable
as int,isGameEnd: null == isGameEnd ? _self.isGameEnd : isGameEnd // ignore: cast_nullable_to_non_nullable
as bool,canEndCurrentRound: null == canEndCurrentRound ? _self.canEndCurrentRound : canEndCurrentRound // ignore: cast_nullable_to_non_nullable
as bool,scoreState: null == scoreState ? _self.scoreState : scoreState // ignore: cast_nullable_to_non_nullable
as ScoreWidgetState,
  ));
}

/// Create a copy of StandardGameRoundViewModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StandardGameRoundDataCopyWith<$Res> get roundData {
  
  return $StandardGameRoundDataCopyWith<$Res>(_self.roundData, (value) {
    return _then(_self.copyWith(roundData: value));
  });
}/// Create a copy of StandardGameRoundViewModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScoreWidgetStateCopyWith<$Res> get scoreState {
  
  return $ScoreWidgetStateCopyWith<$Res>(_self.scoreState, (value) {
    return _then(_self.copyWith(scoreState: value));
  });
}
}

// dart format on
