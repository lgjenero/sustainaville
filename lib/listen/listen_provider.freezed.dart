// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listen_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ListenState {

/// The recogniser is loaded.
 bool get ready;/// The mic is held (the recogniser may still be loading).
 bool get listening;/// The words heard so far in this listen.
 String get partial;/// The microphone was refused: typing only.
 bool get denied;/// The recogniser could not load: no listening this session (typing
/// only), rather than "Didn't catch that" on every hold.
 bool get unavailable;
/// Create a copy of ListenState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListenStateCopyWith<ListenState> get copyWith => _$ListenStateCopyWithImpl<ListenState>(this as ListenState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ListenState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListenState&&(identical(other.ready, _this.ready) || other.ready == _this.ready)&&(identical(other.listening, _this.listening) || other.listening == _this.listening)&&(identical(other.partial, _this.partial) || other.partial == _this.partial)&&(identical(other.denied, _this.denied) || other.denied == _this.denied)&&(identical(other.unavailable, _this.unavailable) || other.unavailable == _this.unavailable));
}


@override
int get hashCode {
  final _this = this as ListenState;
  return Object.hash(runtimeType,_this.ready,_this.listening,_this.partial,_this.denied,_this.unavailable);
}

@override
String toString() {
  final _this = this as ListenState;
  return 'ListenState(ready: ${_this.ready}, listening: ${_this.listening}, partial: ${_this.partial}, denied: ${_this.denied}, unavailable: ${_this.unavailable})';
}


}

/// @nodoc
abstract mixin class $ListenStateCopyWith<$Res>  {
  factory $ListenStateCopyWith(ListenState value, $Res Function(ListenState) _then) = _$ListenStateCopyWithImpl;
@useResult
$Res call({
 bool ready, bool listening, String partial, bool denied, bool unavailable
});




}
/// @nodoc
class _$ListenStateCopyWithImpl<$Res>
    implements $ListenStateCopyWith<$Res> {
  _$ListenStateCopyWithImpl(this._self, this._then);

  final ListenState _self;
  final $Res Function(ListenState) _then;

/// Create a copy of ListenState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ready = null,Object? listening = null,Object? partial = null,Object? denied = null,Object? unavailable = null,}) {
  return _then(ListenState(
ready: null == ready ? _self.ready : ready // ignore: cast_nullable_to_non_nullable
as bool,listening: null == listening ? _self.listening : listening // ignore: cast_nullable_to_non_nullable
as bool,partial: null == partial ? _self.partial : partial // ignore: cast_nullable_to_non_nullable
as String,denied: null == denied ? _self.denied : denied // ignore: cast_nullable_to_non_nullable
as bool,unavailable: null == unavailable ? _self.unavailable : unavailable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ListenState].
extension ListenStatePatterns on ListenState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListenState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListenState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListenState value)  $default,){
final _that = this;
switch (_that) {
case _ListenState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListenState value)?  $default,){
final _that = this;
switch (_that) {
case _ListenState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool ready,  bool listening,  String partial,  bool denied,  bool unavailable)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListenState() when $default != null:
return $default(_that.ready,_that.listening,_that.partial,_that.denied,_that.unavailable);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool ready,  bool listening,  String partial,  bool denied,  bool unavailable)  $default,) {final _that = this;
switch (_that) {
case _ListenState():
return $default(_that.ready,_that.listening,_that.partial,_that.denied,_that.unavailable);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool ready,  bool listening,  String partial,  bool denied,  bool unavailable)?  $default,) {final _that = this;
switch (_that) {
case _ListenState() when $default != null:
return $default(_that.ready,_that.listening,_that.partial,_that.denied,_that.unavailable);case _:
  return null;

}
}

}

/// @nodoc


class _ListenState implements ListenState {
  const _ListenState({this.ready = false, this.listening = false, this.partial = '', this.denied = false, this.unavailable = false});
  

/// The recogniser is loaded.
@override@JsonKey() final  bool ready;
/// The mic is held (the recogniser may still be loading).
@override@JsonKey() final  bool listening;
/// The words heard so far in this listen.
@override@JsonKey() final  String partial;
/// The microphone was refused: typing only.
@override@JsonKey() final  bool denied;
/// The recogniser could not load: no listening this session (typing
/// only), rather than "Didn't catch that" on every hold.
@override@JsonKey() final  bool unavailable;

/// Create a copy of ListenState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListenStateCopyWith<_ListenState> get copyWith => __$ListenStateCopyWithImpl<_ListenState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListenState&&(identical(other.ready, ready) || other.ready == ready)&&(identical(other.listening, listening) || other.listening == listening)&&(identical(other.partial, partial) || other.partial == partial)&&(identical(other.denied, denied) || other.denied == denied)&&(identical(other.unavailable, unavailable) || other.unavailable == unavailable));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ready,listening,partial,denied,unavailable);
}

@override
String toString() {
    return 'ListenState(ready: $ready, listening: $listening, partial: $partial, denied: $denied, unavailable: $unavailable)';
}


}

/// @nodoc
abstract mixin class _$ListenStateCopyWith<$Res> implements $ListenStateCopyWith<$Res> {
  factory _$ListenStateCopyWith(_ListenState value, $Res Function(_ListenState) _then) = __$ListenStateCopyWithImpl;
@override @useResult
$Res call({
 bool ready, bool listening, String partial, bool denied, bool unavailable
});




}
/// @nodoc
class __$ListenStateCopyWithImpl<$Res>
    implements _$ListenStateCopyWith<$Res> {
  __$ListenStateCopyWithImpl(this._self, this._then);

  final _ListenState _self;
  final $Res Function(_ListenState) _then;

/// Create a copy of ListenState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ready = null,Object? listening = null,Object? partial = null,Object? denied = null,Object? unavailable = null,}) {
  return _then(_ListenState(
ready: null == ready ? _self.ready : ready // ignore: cast_nullable_to_non_nullable
as bool,listening: null == listening ? _self.listening : listening // ignore: cast_nullable_to_non_nullable
as bool,partial: null == partial ? _self.partial : partial // ignore: cast_nullable_to_non_nullable
as String,denied: null == denied ? _self.denied : denied // ignore: cast_nullable_to_non_nullable
as bool,unavailable: null == unavailable ? _self.unavailable : unavailable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
