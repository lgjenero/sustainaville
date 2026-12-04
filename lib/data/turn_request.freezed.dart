// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'turn_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TurnChatRequest {

 String get representativeId; String get message;
/// Create a copy of TurnChatRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TurnChatRequestCopyWith<TurnChatRequest> get copyWith => _$TurnChatRequestCopyWithImpl<TurnChatRequest>(this as TurnChatRequest, _$identity);

  /// Serializes this TurnChatRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TurnChatRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TurnChatRequest&&(identical(other.representativeId, _this.representativeId) || other.representativeId == _this.representativeId)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TurnChatRequest;
  return Object.hash(runtimeType,_this.representativeId,_this.message);
}

@override
String toString() {
  final _this = this as TurnChatRequest;
  return 'TurnChatRequest(representativeId: ${_this.representativeId}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $TurnChatRequestCopyWith<$Res>  {
  factory $TurnChatRequestCopyWith(TurnChatRequest value, $Res Function(TurnChatRequest) _then) = _$TurnChatRequestCopyWithImpl;
@useResult
$Res call({
 String representativeId, String message
});




}
/// @nodoc
class _$TurnChatRequestCopyWithImpl<$Res>
    implements $TurnChatRequestCopyWith<$Res> {
  _$TurnChatRequestCopyWithImpl(this._self, this._then);

  final TurnChatRequest _self;
  final $Res Function(TurnChatRequest) _then;

/// Create a copy of TurnChatRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? representativeId = null,Object? message = null,}) {
  return _then(TurnChatRequest(
representativeId: null == representativeId ? _self.representativeId : representativeId // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TurnChatRequest].
extension TurnChatRequestPatterns on TurnChatRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TurnChatRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TurnChatRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TurnChatRequest value)  $default,){
final _that = this;
switch (_that) {
case _TurnChatRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TurnChatRequest value)?  $default,){
final _that = this;
switch (_that) {
case _TurnChatRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String representativeId,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TurnChatRequest() when $default != null:
return $default(_that.representativeId,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String representativeId,  String message)  $default,) {final _that = this;
switch (_that) {
case _TurnChatRequest():
return $default(_that.representativeId,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String representativeId,  String message)?  $default,) {final _that = this;
switch (_that) {
case _TurnChatRequest() when $default != null:
return $default(_that.representativeId,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TurnChatRequest implements TurnChatRequest {
  const _TurnChatRequest({required this.representativeId, required this.message});
  factory _TurnChatRequest.fromJson(Map<String, dynamic> json) => _$TurnChatRequestFromJson(json);

@override final  String representativeId;
@override final  String message;

/// Create a copy of TurnChatRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TurnChatRequestCopyWith<_TurnChatRequest> get copyWith => __$TurnChatRequestCopyWithImpl<_TurnChatRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TurnChatRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TurnChatRequest&&(identical(other.representativeId, representativeId) || other.representativeId == representativeId)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,representativeId,message);
}

@override
String toString() {
    return 'TurnChatRequest(representativeId: $representativeId, message: $message)';
}


}

/// @nodoc
abstract mixin class _$TurnChatRequestCopyWith<$Res> implements $TurnChatRequestCopyWith<$Res> {
  factory _$TurnChatRequestCopyWith(_TurnChatRequest value, $Res Function(_TurnChatRequest) _then) = __$TurnChatRequestCopyWithImpl;
@override @useResult
$Res call({
 String representativeId, String message
});




}
/// @nodoc
class __$TurnChatRequestCopyWithImpl<$Res>
    implements _$TurnChatRequestCopyWith<$Res> {
  __$TurnChatRequestCopyWithImpl(this._self, this._then);

  final _TurnChatRequest _self;
  final $Res Function(_TurnChatRequest) _then;

/// Create a copy of TurnChatRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? representativeId = null,Object? message = null,}) {
  return _then(_TurnChatRequest(
representativeId: null == representativeId ? _self.representativeId : representativeId // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TurnIncidentRequest {

 String get representativeId; IncidentType get type;
/// Create a copy of TurnIncidentRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TurnIncidentRequestCopyWith<TurnIncidentRequest> get copyWith => _$TurnIncidentRequestCopyWithImpl<TurnIncidentRequest>(this as TurnIncidentRequest, _$identity);

  /// Serializes this TurnIncidentRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TurnIncidentRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TurnIncidentRequest&&(identical(other.representativeId, _this.representativeId) || other.representativeId == _this.representativeId)&&(identical(other.type, _this.type) || other.type == _this.type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TurnIncidentRequest;
  return Object.hash(runtimeType,_this.representativeId,_this.type);
}

@override
String toString() {
  final _this = this as TurnIncidentRequest;
  return 'TurnIncidentRequest(representativeId: ${_this.representativeId}, type: ${_this.type})';
}


}

/// @nodoc
abstract mixin class $TurnIncidentRequestCopyWith<$Res>  {
  factory $TurnIncidentRequestCopyWith(TurnIncidentRequest value, $Res Function(TurnIncidentRequest) _then) = _$TurnIncidentRequestCopyWithImpl;
@useResult
$Res call({
 String representativeId, IncidentType type
});




}
/// @nodoc
class _$TurnIncidentRequestCopyWithImpl<$Res>
    implements $TurnIncidentRequestCopyWith<$Res> {
  _$TurnIncidentRequestCopyWithImpl(this._self, this._then);

  final TurnIncidentRequest _self;
  final $Res Function(TurnIncidentRequest) _then;

/// Create a copy of TurnIncidentRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? representativeId = null,Object? type = null,}) {
  return _then(TurnIncidentRequest(
representativeId: null == representativeId ? _self.representativeId : representativeId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as IncidentType,
  ));
}

}


/// Adds pattern-matching-related methods to [TurnIncidentRequest].
extension TurnIncidentRequestPatterns on TurnIncidentRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TurnIncidentRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TurnIncidentRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TurnIncidentRequest value)  $default,){
final _that = this;
switch (_that) {
case _TurnIncidentRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TurnIncidentRequest value)?  $default,){
final _that = this;
switch (_that) {
case _TurnIncidentRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String representativeId,  IncidentType type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TurnIncidentRequest() when $default != null:
return $default(_that.representativeId,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String representativeId,  IncidentType type)  $default,) {final _that = this;
switch (_that) {
case _TurnIncidentRequest():
return $default(_that.representativeId,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String representativeId,  IncidentType type)?  $default,) {final _that = this;
switch (_that) {
case _TurnIncidentRequest() when $default != null:
return $default(_that.representativeId,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TurnIncidentRequest implements TurnIncidentRequest {
  const _TurnIncidentRequest({required this.representativeId, required this.type});
  factory _TurnIncidentRequest.fromJson(Map<String, dynamic> json) => _$TurnIncidentRequestFromJson(json);

@override final  String representativeId;
@override final  IncidentType type;

/// Create a copy of TurnIncidentRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TurnIncidentRequestCopyWith<_TurnIncidentRequest> get copyWith => __$TurnIncidentRequestCopyWithImpl<_TurnIncidentRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TurnIncidentRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TurnIncidentRequest&&(identical(other.representativeId, representativeId) || other.representativeId == representativeId)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,representativeId,type);
}

@override
String toString() {
    return 'TurnIncidentRequest(representativeId: $representativeId, type: $type)';
}


}

/// @nodoc
abstract mixin class _$TurnIncidentRequestCopyWith<$Res> implements $TurnIncidentRequestCopyWith<$Res> {
  factory _$TurnIncidentRequestCopyWith(_TurnIncidentRequest value, $Res Function(_TurnIncidentRequest) _then) = __$TurnIncidentRequestCopyWithImpl;
@override @useResult
$Res call({
 String representativeId, IncidentType type
});




}
/// @nodoc
class __$TurnIncidentRequestCopyWithImpl<$Res>
    implements _$TurnIncidentRequestCopyWith<$Res> {
  __$TurnIncidentRequestCopyWithImpl(this._self, this._then);

  final _TurnIncidentRequest _self;
  final $Res Function(_TurnIncidentRequest) _then;

/// Create a copy of TurnIncidentRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? representativeId = null,Object? type = null,}) {
  return _then(_TurnIncidentRequest(
representativeId: null == representativeId ? _self.representativeId : representativeId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as IncidentType,
  ));
}


}


/// @nodoc
mixin _$TurnRequest {

 TurnChatRequest? get turnChatRequest;
/// Create a copy of TurnRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TurnRequestCopyWith<TurnRequest> get copyWith => _$TurnRequestCopyWithImpl<TurnRequest>(this as TurnRequest, _$identity);

  /// Serializes this TurnRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TurnRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TurnRequest&&(identical(other.turnChatRequest, _this.turnChatRequest) || other.turnChatRequest == _this.turnChatRequest));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TurnRequest;
  return Object.hash(runtimeType,_this.turnChatRequest);
}

@override
String toString() {
  final _this = this as TurnRequest;
  return 'TurnRequest(turnChatRequest: ${_this.turnChatRequest})';
}


}

/// @nodoc
abstract mixin class $TurnRequestCopyWith<$Res>  {
  factory $TurnRequestCopyWith(TurnRequest value, $Res Function(TurnRequest) _then) = _$TurnRequestCopyWithImpl;
@useResult
$Res call({
 TurnChatRequest? turnChatRequest
});


$TurnChatRequestCopyWith<$Res>? get turnChatRequest;

}
/// @nodoc
class _$TurnRequestCopyWithImpl<$Res>
    implements $TurnRequestCopyWith<$Res> {
  _$TurnRequestCopyWithImpl(this._self, this._then);

  final TurnRequest _self;
  final $Res Function(TurnRequest) _then;

/// Create a copy of TurnRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? turnChatRequest = freezed,}) {
  return _then(TurnRequest(
turnChatRequest: freezed == turnChatRequest ? _self.turnChatRequest : turnChatRequest // ignore: cast_nullable_to_non_nullable
as TurnChatRequest?,
  ));
}
/// Create a copy of TurnRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TurnChatRequestCopyWith<$Res>? get turnChatRequest {
    if (_self.turnChatRequest == null) {
    return null;
  }

  return $TurnChatRequestCopyWith<$Res>(_self.turnChatRequest!, (value) {
    return _then(_self.copyWith(turnChatRequest: value));
  });
}
}


/// Adds pattern-matching-related methods to [TurnRequest].
extension TurnRequestPatterns on TurnRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TurnRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TurnRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TurnRequest value)  $default,){
final _that = this;
switch (_that) {
case _TurnRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TurnRequest value)?  $default,){
final _that = this;
switch (_that) {
case _TurnRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TurnChatRequest? turnChatRequest)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TurnRequest() when $default != null:
return $default(_that.turnChatRequest);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TurnChatRequest? turnChatRequest)  $default,) {final _that = this;
switch (_that) {
case _TurnRequest():
return $default(_that.turnChatRequest);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TurnChatRequest? turnChatRequest)?  $default,) {final _that = this;
switch (_that) {
case _TurnRequest() when $default != null:
return $default(_that.turnChatRequest);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TurnRequest implements TurnRequest {
  const _TurnRequest({this.turnChatRequest});
  factory _TurnRequest.fromJson(Map<String, dynamic> json) => _$TurnRequestFromJson(json);

@override final  TurnChatRequest? turnChatRequest;

/// Create a copy of TurnRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TurnRequestCopyWith<_TurnRequest> get copyWith => __$TurnRequestCopyWithImpl<_TurnRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TurnRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TurnRequest&&(identical(other.turnChatRequest, turnChatRequest) || other.turnChatRequest == turnChatRequest));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,turnChatRequest);
}

@override
String toString() {
    return 'TurnRequest(turnChatRequest: $turnChatRequest)';
}


}

/// @nodoc
abstract mixin class _$TurnRequestCopyWith<$Res> implements $TurnRequestCopyWith<$Res> {
  factory _$TurnRequestCopyWith(_TurnRequest value, $Res Function(_TurnRequest) _then) = __$TurnRequestCopyWithImpl;
@override @useResult
$Res call({
 TurnChatRequest? turnChatRequest
});


@override $TurnChatRequestCopyWith<$Res>? get turnChatRequest;

}
/// @nodoc
class __$TurnRequestCopyWithImpl<$Res>
    implements _$TurnRequestCopyWith<$Res> {
  __$TurnRequestCopyWithImpl(this._self, this._then);

  final _TurnRequest _self;
  final $Res Function(_TurnRequest) _then;

/// Create a copy of TurnRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? turnChatRequest = freezed,}) {
  return _then(_TurnRequest(
turnChatRequest: freezed == turnChatRequest ? _self.turnChatRequest : turnChatRequest // ignore: cast_nullable_to_non_nullable
as TurnChatRequest?,
  ));
}

/// Create a copy of TurnRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TurnChatRequestCopyWith<$Res>? get turnChatRequest {
    if (_self.turnChatRequest == null) {
    return null;
  }

  return $TurnChatRequestCopyWith<$Res>(_self.turnChatRequest!, (value) {
    return _then(_self.copyWith(turnChatRequest: value));
  });
}
}

// dart format on
