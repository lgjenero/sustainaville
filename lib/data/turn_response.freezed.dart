// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'turn_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TurnRepresentativeResponse {

 String get representativeId; num? get support; String get response;
/// Create a copy of TurnRepresentativeResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TurnRepresentativeResponseCopyWith<TurnRepresentativeResponse> get copyWith => _$TurnRepresentativeResponseCopyWithImpl<TurnRepresentativeResponse>(this as TurnRepresentativeResponse, _$identity);

  /// Serializes this TurnRepresentativeResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TurnRepresentativeResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TurnRepresentativeResponse&&(identical(other.representativeId, _this.representativeId) || other.representativeId == _this.representativeId)&&(identical(other.support, _this.support) || other.support == _this.support)&&(identical(other.response, _this.response) || other.response == _this.response));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TurnRepresentativeResponse;
  return Object.hash(runtimeType,_this.representativeId,_this.support,_this.response);
}

@override
String toString() {
  final _this = this as TurnRepresentativeResponse;
  return 'TurnRepresentativeResponse(representativeId: ${_this.representativeId}, support: ${_this.support}, response: ${_this.response})';
}


}

/// @nodoc
abstract mixin class $TurnRepresentativeResponseCopyWith<$Res>  {
  factory $TurnRepresentativeResponseCopyWith(TurnRepresentativeResponse value, $Res Function(TurnRepresentativeResponse) _then) = _$TurnRepresentativeResponseCopyWithImpl;
@useResult
$Res call({
 String representativeId, num? support, String response
});




}
/// @nodoc
class _$TurnRepresentativeResponseCopyWithImpl<$Res>
    implements $TurnRepresentativeResponseCopyWith<$Res> {
  _$TurnRepresentativeResponseCopyWithImpl(this._self, this._then);

  final TurnRepresentativeResponse _self;
  final $Res Function(TurnRepresentativeResponse) _then;

/// Create a copy of TurnRepresentativeResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? representativeId = null,Object? support = freezed,Object? response = null,}) {
  return _then(TurnRepresentativeResponse(
representativeId: null == representativeId ? _self.representativeId : representativeId // ignore: cast_nullable_to_non_nullable
as String,support: freezed == support ? _self.support : support // ignore: cast_nullable_to_non_nullable
as num?,response: null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TurnRepresentativeResponse].
extension TurnRepresentativeResponsePatterns on TurnRepresentativeResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TurnRepresentativeResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TurnRepresentativeResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TurnRepresentativeResponse value)  $default,){
final _that = this;
switch (_that) {
case _TurnRepresentativeResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TurnRepresentativeResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TurnRepresentativeResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String representativeId,  num? support,  String response)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TurnRepresentativeResponse() when $default != null:
return $default(_that.representativeId,_that.support,_that.response);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String representativeId,  num? support,  String response)  $default,) {final _that = this;
switch (_that) {
case _TurnRepresentativeResponse():
return $default(_that.representativeId,_that.support,_that.response);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String representativeId,  num? support,  String response)?  $default,) {final _that = this;
switch (_that) {
case _TurnRepresentativeResponse() when $default != null:
return $default(_that.representativeId,_that.support,_that.response);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TurnRepresentativeResponse implements TurnRepresentativeResponse {
  const _TurnRepresentativeResponse({required this.representativeId, this.support, required this.response});
  factory _TurnRepresentativeResponse.fromJson(Map<String, dynamic> json) => _$TurnRepresentativeResponseFromJson(json);

@override final  String representativeId;
@override final  num? support;
@override final  String response;

/// Create a copy of TurnRepresentativeResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TurnRepresentativeResponseCopyWith<_TurnRepresentativeResponse> get copyWith => __$TurnRepresentativeResponseCopyWithImpl<_TurnRepresentativeResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TurnRepresentativeResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TurnRepresentativeResponse&&(identical(other.representativeId, representativeId) || other.representativeId == representativeId)&&(identical(other.support, support) || other.support == support)&&(identical(other.response, response) || other.response == response));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,representativeId,support,response);
}

@override
String toString() {
    return 'TurnRepresentativeResponse(representativeId: $representativeId, support: $support, response: $response)';
}


}

/// @nodoc
abstract mixin class _$TurnRepresentativeResponseCopyWith<$Res> implements $TurnRepresentativeResponseCopyWith<$Res> {
  factory _$TurnRepresentativeResponseCopyWith(_TurnRepresentativeResponse value, $Res Function(_TurnRepresentativeResponse) _then) = __$TurnRepresentativeResponseCopyWithImpl;
@override @useResult
$Res call({
 String representativeId, num? support, String response
});




}
/// @nodoc
class __$TurnRepresentativeResponseCopyWithImpl<$Res>
    implements _$TurnRepresentativeResponseCopyWith<$Res> {
  __$TurnRepresentativeResponseCopyWithImpl(this._self, this._then);

  final _TurnRepresentativeResponse _self;
  final $Res Function(_TurnRepresentativeResponse) _then;

/// Create a copy of TurnRepresentativeResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? representativeId = null,Object? support = freezed,Object? response = null,}) {
  return _then(_TurnRepresentativeResponse(
representativeId: null == representativeId ? _self.representativeId : representativeId // ignore: cast_nullable_to_non_nullable
as String,support: freezed == support ? _self.support : support // ignore: cast_nullable_to_non_nullable
as num?,response: null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TurnBillResponse {

 String get billId; num? get constituency; num? get publicOpinion; num? get sustainabiliyScore; num? get greenScore;@StringListConverter() List<String> get votedFor;@StringListConverter() List<String> get votedAgainst;
/// Create a copy of TurnBillResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TurnBillResponseCopyWith<TurnBillResponse> get copyWith => _$TurnBillResponseCopyWithImpl<TurnBillResponse>(this as TurnBillResponse, _$identity);

  /// Serializes this TurnBillResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TurnBillResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TurnBillResponse&&(identical(other.billId, _this.billId) || other.billId == _this.billId)&&(identical(other.constituency, _this.constituency) || other.constituency == _this.constituency)&&(identical(other.publicOpinion, _this.publicOpinion) || other.publicOpinion == _this.publicOpinion)&&(identical(other.sustainabiliyScore, _this.sustainabiliyScore) || other.sustainabiliyScore == _this.sustainabiliyScore)&&(identical(other.greenScore, _this.greenScore) || other.greenScore == _this.greenScore)&&const DeepCollectionEquality().equals(other.votedFor, _this.votedFor)&&const DeepCollectionEquality().equals(other.votedAgainst, _this.votedAgainst));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TurnBillResponse;
  return Object.hash(runtimeType,_this.billId,_this.constituency,_this.publicOpinion,_this.sustainabiliyScore,_this.greenScore,const DeepCollectionEquality().hash(_this.votedFor),const DeepCollectionEquality().hash(_this.votedAgainst));
}

@override
String toString() {
  final _this = this as TurnBillResponse;
  return 'TurnBillResponse(billId: ${_this.billId}, constituency: ${_this.constituency}, publicOpinion: ${_this.publicOpinion}, sustainabiliyScore: ${_this.sustainabiliyScore}, greenScore: ${_this.greenScore}, votedFor: ${_this.votedFor}, votedAgainst: ${_this.votedAgainst})';
}


}

/// @nodoc
abstract mixin class $TurnBillResponseCopyWith<$Res>  {
  factory $TurnBillResponseCopyWith(TurnBillResponse value, $Res Function(TurnBillResponse) _then) = _$TurnBillResponseCopyWithImpl;
@useResult
$Res call({
 String billId, num? constituency, num? publicOpinion, num? sustainabiliyScore, num? greenScore,@StringListConverter() List<String> votedFor,@StringListConverter() List<String> votedAgainst
});




}
/// @nodoc
class _$TurnBillResponseCopyWithImpl<$Res>
    implements $TurnBillResponseCopyWith<$Res> {
  _$TurnBillResponseCopyWithImpl(this._self, this._then);

  final TurnBillResponse _self;
  final $Res Function(TurnBillResponse) _then;

/// Create a copy of TurnBillResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? billId = null,Object? constituency = freezed,Object? publicOpinion = freezed,Object? sustainabiliyScore = freezed,Object? greenScore = freezed,Object? votedFor = null,Object? votedAgainst = null,}) {
  return _then(TurnBillResponse(
billId: null == billId ? _self.billId : billId // ignore: cast_nullable_to_non_nullable
as String,constituency: freezed == constituency ? _self.constituency : constituency // ignore: cast_nullable_to_non_nullable
as num?,publicOpinion: freezed == publicOpinion ? _self.publicOpinion : publicOpinion // ignore: cast_nullable_to_non_nullable
as num?,sustainabiliyScore: freezed == sustainabiliyScore ? _self.sustainabiliyScore : sustainabiliyScore // ignore: cast_nullable_to_non_nullable
as num?,greenScore: freezed == greenScore ? _self.greenScore : greenScore // ignore: cast_nullable_to_non_nullable
as num?,votedFor: null == votedFor ? _self.votedFor : votedFor // ignore: cast_nullable_to_non_nullable
as List<String>,votedAgainst: null == votedAgainst ? _self.votedAgainst : votedAgainst // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [TurnBillResponse].
extension TurnBillResponsePatterns on TurnBillResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TurnBillResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TurnBillResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TurnBillResponse value)  $default,){
final _that = this;
switch (_that) {
case _TurnBillResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TurnBillResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TurnBillResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String billId,  num? constituency,  num? publicOpinion,  num? sustainabiliyScore,  num? greenScore, @StringListConverter()  List<String> votedFor, @StringListConverter()  List<String> votedAgainst)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TurnBillResponse() when $default != null:
return $default(_that.billId,_that.constituency,_that.publicOpinion,_that.sustainabiliyScore,_that.greenScore,_that.votedFor,_that.votedAgainst);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String billId,  num? constituency,  num? publicOpinion,  num? sustainabiliyScore,  num? greenScore, @StringListConverter()  List<String> votedFor, @StringListConverter()  List<String> votedAgainst)  $default,) {final _that = this;
switch (_that) {
case _TurnBillResponse():
return $default(_that.billId,_that.constituency,_that.publicOpinion,_that.sustainabiliyScore,_that.greenScore,_that.votedFor,_that.votedAgainst);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String billId,  num? constituency,  num? publicOpinion,  num? sustainabiliyScore,  num? greenScore, @StringListConverter()  List<String> votedFor, @StringListConverter()  List<String> votedAgainst)?  $default,) {final _that = this;
switch (_that) {
case _TurnBillResponse() when $default != null:
return $default(_that.billId,_that.constituency,_that.publicOpinion,_that.sustainabiliyScore,_that.greenScore,_that.votedFor,_that.votedAgainst);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TurnBillResponse implements TurnBillResponse {
  const _TurnBillResponse({required this.billId, this.constituency, this.publicOpinion, this.sustainabiliyScore, this.greenScore, @StringListConverter()  List<String> votedFor = const [], @StringListConverter()  List<String> votedAgainst = const []}): _votedFor = votedFor,_votedAgainst = votedAgainst;
  factory _TurnBillResponse.fromJson(Map<String, dynamic> json) => _$TurnBillResponseFromJson(json);

@override final  String billId;
@override final  num? constituency;
@override final  num? publicOpinion;
@override final  num? sustainabiliyScore;
@override final  num? greenScore;
 final  List<String> _votedFor;
@override@JsonKey()@StringListConverter() List<String> get votedFor {
  if (_votedFor is EqualUnmodifiableListView) return _votedFor;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_votedFor);
}

 final  List<String> _votedAgainst;
@override@JsonKey()@StringListConverter() List<String> get votedAgainst {
  if (_votedAgainst is EqualUnmodifiableListView) return _votedAgainst;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_votedAgainst);
}


/// Create a copy of TurnBillResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TurnBillResponseCopyWith<_TurnBillResponse> get copyWith => __$TurnBillResponseCopyWithImpl<_TurnBillResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TurnBillResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TurnBillResponse&&(identical(other.billId, billId) || other.billId == billId)&&(identical(other.constituency, constituency) || other.constituency == constituency)&&(identical(other.publicOpinion, publicOpinion) || other.publicOpinion == publicOpinion)&&(identical(other.sustainabiliyScore, sustainabiliyScore) || other.sustainabiliyScore == sustainabiliyScore)&&(identical(other.greenScore, greenScore) || other.greenScore == greenScore)&&const DeepCollectionEquality().equals(other.votedFor, _votedFor)&&const DeepCollectionEquality().equals(other.votedAgainst, _votedAgainst));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,billId,constituency,publicOpinion,sustainabiliyScore,greenScore,const DeepCollectionEquality().hash(_votedFor),const DeepCollectionEquality().hash(_votedAgainst));
}

@override
String toString() {
    return 'TurnBillResponse(billId: $billId, constituency: $constituency, publicOpinion: $publicOpinion, sustainabiliyScore: $sustainabiliyScore, greenScore: $greenScore, votedFor: $votedFor, votedAgainst: $votedAgainst)';
}


}

/// @nodoc
abstract mixin class _$TurnBillResponseCopyWith<$Res> implements $TurnBillResponseCopyWith<$Res> {
  factory _$TurnBillResponseCopyWith(_TurnBillResponse value, $Res Function(_TurnBillResponse) _then) = __$TurnBillResponseCopyWithImpl;
@override @useResult
$Res call({
 String billId, num? constituency, num? publicOpinion, num? sustainabiliyScore, num? greenScore,@StringListConverter() List<String> votedFor,@StringListConverter() List<String> votedAgainst
});




}
/// @nodoc
class __$TurnBillResponseCopyWithImpl<$Res>
    implements _$TurnBillResponseCopyWith<$Res> {
  __$TurnBillResponseCopyWithImpl(this._self, this._then);

  final _TurnBillResponse _self;
  final $Res Function(_TurnBillResponse) _then;

/// Create a copy of TurnBillResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? billId = null,Object? constituency = freezed,Object? publicOpinion = freezed,Object? sustainabiliyScore = freezed,Object? greenScore = freezed,Object? votedFor = null,Object? votedAgainst = null,}) {
  return _then(_TurnBillResponse(
billId: null == billId ? _self.billId : billId // ignore: cast_nullable_to_non_nullable
as String,constituency: freezed == constituency ? _self.constituency : constituency // ignore: cast_nullable_to_non_nullable
as num?,publicOpinion: freezed == publicOpinion ? _self.publicOpinion : publicOpinion // ignore: cast_nullable_to_non_nullable
as num?,sustainabiliyScore: freezed == sustainabiliyScore ? _self.sustainabiliyScore : sustainabiliyScore // ignore: cast_nullable_to_non_nullable
as num?,greenScore: freezed == greenScore ? _self.greenScore : greenScore // ignore: cast_nullable_to_non_nullable
as num?,votedFor: null == votedFor ? _self._votedFor : votedFor // ignore: cast_nullable_to_non_nullable
as List<String>,votedAgainst: null == votedAgainst ? _self._votedAgainst : votedAgainst // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$TurnIncidentResponse {

 String get incidentId; String get description; num? get constituency; num? get publicOpinion;
/// Create a copy of TurnIncidentResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TurnIncidentResponseCopyWith<TurnIncidentResponse> get copyWith => _$TurnIncidentResponseCopyWithImpl<TurnIncidentResponse>(this as TurnIncidentResponse, _$identity);

  /// Serializes this TurnIncidentResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TurnIncidentResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TurnIncidentResponse&&(identical(other.incidentId, _this.incidentId) || other.incidentId == _this.incidentId)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.constituency, _this.constituency) || other.constituency == _this.constituency)&&(identical(other.publicOpinion, _this.publicOpinion) || other.publicOpinion == _this.publicOpinion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TurnIncidentResponse;
  return Object.hash(runtimeType,_this.incidentId,_this.description,_this.constituency,_this.publicOpinion);
}

@override
String toString() {
  final _this = this as TurnIncidentResponse;
  return 'TurnIncidentResponse(incidentId: ${_this.incidentId}, description: ${_this.description}, constituency: ${_this.constituency}, publicOpinion: ${_this.publicOpinion})';
}


}

/// @nodoc
abstract mixin class $TurnIncidentResponseCopyWith<$Res>  {
  factory $TurnIncidentResponseCopyWith(TurnIncidentResponse value, $Res Function(TurnIncidentResponse) _then) = _$TurnIncidentResponseCopyWithImpl;
@useResult
$Res call({
 String incidentId, String description, num? constituency, num? publicOpinion
});




}
/// @nodoc
class _$TurnIncidentResponseCopyWithImpl<$Res>
    implements $TurnIncidentResponseCopyWith<$Res> {
  _$TurnIncidentResponseCopyWithImpl(this._self, this._then);

  final TurnIncidentResponse _self;
  final $Res Function(TurnIncidentResponse) _then;

/// Create a copy of TurnIncidentResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? incidentId = null,Object? description = null,Object? constituency = freezed,Object? publicOpinion = freezed,}) {
  return _then(TurnIncidentResponse(
incidentId: null == incidentId ? _self.incidentId : incidentId // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,constituency: freezed == constituency ? _self.constituency : constituency // ignore: cast_nullable_to_non_nullable
as num?,publicOpinion: freezed == publicOpinion ? _self.publicOpinion : publicOpinion // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

}


/// Adds pattern-matching-related methods to [TurnIncidentResponse].
extension TurnIncidentResponsePatterns on TurnIncidentResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TurnIncidentResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TurnIncidentResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TurnIncidentResponse value)  $default,){
final _that = this;
switch (_that) {
case _TurnIncidentResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TurnIncidentResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TurnIncidentResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String incidentId,  String description,  num? constituency,  num? publicOpinion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TurnIncidentResponse() when $default != null:
return $default(_that.incidentId,_that.description,_that.constituency,_that.publicOpinion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String incidentId,  String description,  num? constituency,  num? publicOpinion)  $default,) {final _that = this;
switch (_that) {
case _TurnIncidentResponse():
return $default(_that.incidentId,_that.description,_that.constituency,_that.publicOpinion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String incidentId,  String description,  num? constituency,  num? publicOpinion)?  $default,) {final _that = this;
switch (_that) {
case _TurnIncidentResponse() when $default != null:
return $default(_that.incidentId,_that.description,_that.constituency,_that.publicOpinion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TurnIncidentResponse implements TurnIncidentResponse {
  const _TurnIncidentResponse({required this.incidentId, required this.description, this.constituency, this.publicOpinion});
  factory _TurnIncidentResponse.fromJson(Map<String, dynamic> json) => _$TurnIncidentResponseFromJson(json);

@override final  String incidentId;
@override final  String description;
@override final  num? constituency;
@override final  num? publicOpinion;

/// Create a copy of TurnIncidentResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TurnIncidentResponseCopyWith<_TurnIncidentResponse> get copyWith => __$TurnIncidentResponseCopyWithImpl<_TurnIncidentResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TurnIncidentResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TurnIncidentResponse&&(identical(other.incidentId, incidentId) || other.incidentId == incidentId)&&(identical(other.description, description) || other.description == description)&&(identical(other.constituency, constituency) || other.constituency == constituency)&&(identical(other.publicOpinion, publicOpinion) || other.publicOpinion == publicOpinion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,incidentId,description,constituency,publicOpinion);
}

@override
String toString() {
    return 'TurnIncidentResponse(incidentId: $incidentId, description: $description, constituency: $constituency, publicOpinion: $publicOpinion)';
}


}

/// @nodoc
abstract mixin class _$TurnIncidentResponseCopyWith<$Res> implements $TurnIncidentResponseCopyWith<$Res> {
  factory _$TurnIncidentResponseCopyWith(_TurnIncidentResponse value, $Res Function(_TurnIncidentResponse) _then) = __$TurnIncidentResponseCopyWithImpl;
@override @useResult
$Res call({
 String incidentId, String description, num? constituency, num? publicOpinion
});




}
/// @nodoc
class __$TurnIncidentResponseCopyWithImpl<$Res>
    implements _$TurnIncidentResponseCopyWith<$Res> {
  __$TurnIncidentResponseCopyWithImpl(this._self, this._then);

  final _TurnIncidentResponse _self;
  final $Res Function(_TurnIncidentResponse) _then;

/// Create a copy of TurnIncidentResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? incidentId = null,Object? description = null,Object? constituency = freezed,Object? publicOpinion = freezed,}) {
  return _then(_TurnIncidentResponse(
incidentId: null == incidentId ? _self.incidentId : incidentId // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,constituency: freezed == constituency ? _self.constituency : constituency // ignore: cast_nullable_to_non_nullable
as num?,publicOpinion: freezed == publicOpinion ? _self.publicOpinion : publicOpinion // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}


}


/// @nodoc
mixin _$TurnFundingResponse {

 num? get amount; num? get constituency; num? get publicOpinion;
/// Create a copy of TurnFundingResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TurnFundingResponseCopyWith<TurnFundingResponse> get copyWith => _$TurnFundingResponseCopyWithImpl<TurnFundingResponse>(this as TurnFundingResponse, _$identity);

  /// Serializes this TurnFundingResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TurnFundingResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TurnFundingResponse&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.constituency, _this.constituency) || other.constituency == _this.constituency)&&(identical(other.publicOpinion, _this.publicOpinion) || other.publicOpinion == _this.publicOpinion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TurnFundingResponse;
  return Object.hash(runtimeType,_this.amount,_this.constituency,_this.publicOpinion);
}

@override
String toString() {
  final _this = this as TurnFundingResponse;
  return 'TurnFundingResponse(amount: ${_this.amount}, constituency: ${_this.constituency}, publicOpinion: ${_this.publicOpinion})';
}


}

/// @nodoc
abstract mixin class $TurnFundingResponseCopyWith<$Res>  {
  factory $TurnFundingResponseCopyWith(TurnFundingResponse value, $Res Function(TurnFundingResponse) _then) = _$TurnFundingResponseCopyWithImpl;
@useResult
$Res call({
 num? amount, num? constituency, num? publicOpinion
});




}
/// @nodoc
class _$TurnFundingResponseCopyWithImpl<$Res>
    implements $TurnFundingResponseCopyWith<$Res> {
  _$TurnFundingResponseCopyWithImpl(this._self, this._then);

  final TurnFundingResponse _self;
  final $Res Function(TurnFundingResponse) _then;

/// Create a copy of TurnFundingResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = freezed,Object? constituency = freezed,Object? publicOpinion = freezed,}) {
  return _then(TurnFundingResponse(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num?,constituency: freezed == constituency ? _self.constituency : constituency // ignore: cast_nullable_to_non_nullable
as num?,publicOpinion: freezed == publicOpinion ? _self.publicOpinion : publicOpinion // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

}


/// Adds pattern-matching-related methods to [TurnFundingResponse].
extension TurnFundingResponsePatterns on TurnFundingResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TurnFundingResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TurnFundingResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TurnFundingResponse value)  $default,){
final _that = this;
switch (_that) {
case _TurnFundingResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TurnFundingResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TurnFundingResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( num? amount,  num? constituency,  num? publicOpinion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TurnFundingResponse() when $default != null:
return $default(_that.amount,_that.constituency,_that.publicOpinion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( num? amount,  num? constituency,  num? publicOpinion)  $default,) {final _that = this;
switch (_that) {
case _TurnFundingResponse():
return $default(_that.amount,_that.constituency,_that.publicOpinion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( num? amount,  num? constituency,  num? publicOpinion)?  $default,) {final _that = this;
switch (_that) {
case _TurnFundingResponse() when $default != null:
return $default(_that.amount,_that.constituency,_that.publicOpinion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TurnFundingResponse implements TurnFundingResponse {
  const _TurnFundingResponse({this.amount, this.constituency, this.publicOpinion});
  factory _TurnFundingResponse.fromJson(Map<String, dynamic> json) => _$TurnFundingResponseFromJson(json);

@override final  num? amount;
@override final  num? constituency;
@override final  num? publicOpinion;

/// Create a copy of TurnFundingResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TurnFundingResponseCopyWith<_TurnFundingResponse> get copyWith => __$TurnFundingResponseCopyWithImpl<_TurnFundingResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TurnFundingResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TurnFundingResponse&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.constituency, constituency) || other.constituency == constituency)&&(identical(other.publicOpinion, publicOpinion) || other.publicOpinion == publicOpinion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,amount,constituency,publicOpinion);
}

@override
String toString() {
    return 'TurnFundingResponse(amount: $amount, constituency: $constituency, publicOpinion: $publicOpinion)';
}


}

/// @nodoc
abstract mixin class _$TurnFundingResponseCopyWith<$Res> implements $TurnFundingResponseCopyWith<$Res> {
  factory _$TurnFundingResponseCopyWith(_TurnFundingResponse value, $Res Function(_TurnFundingResponse) _then) = __$TurnFundingResponseCopyWithImpl;
@override @useResult
$Res call({
 num? amount, num? constituency, num? publicOpinion
});




}
/// @nodoc
class __$TurnFundingResponseCopyWithImpl<$Res>
    implements _$TurnFundingResponseCopyWith<$Res> {
  __$TurnFundingResponseCopyWithImpl(this._self, this._then);

  final _TurnFundingResponse _self;
  final $Res Function(_TurnFundingResponse) _then;

/// Create a copy of TurnFundingResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = freezed,Object? constituency = freezed,Object? publicOpinion = freezed,}) {
  return _then(_TurnFundingResponse(
amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num?,constituency: freezed == constituency ? _self.constituency : constituency // ignore: cast_nullable_to_non_nullable
as num?,publicOpinion: freezed == publicOpinion ? _self.publicOpinion : publicOpinion // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}


}


/// @nodoc
mixin _$TurnCampaignResponse {

 String get id; String get name; String get description; String get result; num? get amount; num? get constituency; num? get publicOpinion;
/// Create a copy of TurnCampaignResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TurnCampaignResponseCopyWith<TurnCampaignResponse> get copyWith => _$TurnCampaignResponseCopyWithImpl<TurnCampaignResponse>(this as TurnCampaignResponse, _$identity);

  /// Serializes this TurnCampaignResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TurnCampaignResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TurnCampaignResponse&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.result, _this.result) || other.result == _this.result)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.constituency, _this.constituency) || other.constituency == _this.constituency)&&(identical(other.publicOpinion, _this.publicOpinion) || other.publicOpinion == _this.publicOpinion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TurnCampaignResponse;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.result,_this.amount,_this.constituency,_this.publicOpinion);
}

@override
String toString() {
  final _this = this as TurnCampaignResponse;
  return 'TurnCampaignResponse(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, result: ${_this.result}, amount: ${_this.amount}, constituency: ${_this.constituency}, publicOpinion: ${_this.publicOpinion})';
}


}

/// @nodoc
abstract mixin class $TurnCampaignResponseCopyWith<$Res>  {
  factory $TurnCampaignResponseCopyWith(TurnCampaignResponse value, $Res Function(TurnCampaignResponse) _then) = _$TurnCampaignResponseCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String result, num? amount, num? constituency, num? publicOpinion
});




}
/// @nodoc
class _$TurnCampaignResponseCopyWithImpl<$Res>
    implements $TurnCampaignResponseCopyWith<$Res> {
  _$TurnCampaignResponseCopyWithImpl(this._self, this._then);

  final TurnCampaignResponse _self;
  final $Res Function(TurnCampaignResponse) _then;

/// Create a copy of TurnCampaignResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? result = null,Object? amount = freezed,Object? constituency = freezed,Object? publicOpinion = freezed,}) {
  return _then(TurnCampaignResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num?,constituency: freezed == constituency ? _self.constituency : constituency // ignore: cast_nullable_to_non_nullable
as num?,publicOpinion: freezed == publicOpinion ? _self.publicOpinion : publicOpinion // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

}


/// Adds pattern-matching-related methods to [TurnCampaignResponse].
extension TurnCampaignResponsePatterns on TurnCampaignResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TurnCampaignResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TurnCampaignResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TurnCampaignResponse value)  $default,){
final _that = this;
switch (_that) {
case _TurnCampaignResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TurnCampaignResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TurnCampaignResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String result,  num? amount,  num? constituency,  num? publicOpinion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TurnCampaignResponse() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.result,_that.amount,_that.constituency,_that.publicOpinion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String result,  num? amount,  num? constituency,  num? publicOpinion)  $default,) {final _that = this;
switch (_that) {
case _TurnCampaignResponse():
return $default(_that.id,_that.name,_that.description,_that.result,_that.amount,_that.constituency,_that.publicOpinion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String result,  num? amount,  num? constituency,  num? publicOpinion)?  $default,) {final _that = this;
switch (_that) {
case _TurnCampaignResponse() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.result,_that.amount,_that.constituency,_that.publicOpinion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TurnCampaignResponse implements TurnCampaignResponse {
  const _TurnCampaignResponse({required this.id, required this.name, required this.description, required this.result, this.amount, this.constituency, this.publicOpinion});
  factory _TurnCampaignResponse.fromJson(Map<String, dynamic> json) => _$TurnCampaignResponseFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override final  String result;
@override final  num? amount;
@override final  num? constituency;
@override final  num? publicOpinion;

/// Create a copy of TurnCampaignResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TurnCampaignResponseCopyWith<_TurnCampaignResponse> get copyWith => __$TurnCampaignResponseCopyWithImpl<_TurnCampaignResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TurnCampaignResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TurnCampaignResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.result, result) || other.result == result)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.constituency, constituency) || other.constituency == constituency)&&(identical(other.publicOpinion, publicOpinion) || other.publicOpinion == publicOpinion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,result,amount,constituency,publicOpinion);
}

@override
String toString() {
    return 'TurnCampaignResponse(id: $id, name: $name, description: $description, result: $result, amount: $amount, constituency: $constituency, publicOpinion: $publicOpinion)';
}


}

/// @nodoc
abstract mixin class _$TurnCampaignResponseCopyWith<$Res> implements $TurnCampaignResponseCopyWith<$Res> {
  factory _$TurnCampaignResponseCopyWith(_TurnCampaignResponse value, $Res Function(_TurnCampaignResponse) _then) = __$TurnCampaignResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String result, num? amount, num? constituency, num? publicOpinion
});




}
/// @nodoc
class __$TurnCampaignResponseCopyWithImpl<$Res>
    implements _$TurnCampaignResponseCopyWith<$Res> {
  __$TurnCampaignResponseCopyWithImpl(this._self, this._then);

  final _TurnCampaignResponse _self;
  final $Res Function(_TurnCampaignResponse) _then;

/// Create a copy of TurnCampaignResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? result = null,Object? amount = freezed,Object? constituency = freezed,Object? publicOpinion = freezed,}) {
  return _then(_TurnCampaignResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as num?,constituency: freezed == constituency ? _self.constituency : constituency // ignore: cast_nullable_to_non_nullable
as num?,publicOpinion: freezed == publicOpinion ? _self.publicOpinion : publicOpinion // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}


}


/// @nodoc
mixin _$TurnFeedbackResponse {

 String? get partyId; String? get lobbyingGroupId; String get response;
/// Create a copy of TurnFeedbackResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TurnFeedbackResponseCopyWith<TurnFeedbackResponse> get copyWith => _$TurnFeedbackResponseCopyWithImpl<TurnFeedbackResponse>(this as TurnFeedbackResponse, _$identity);

  /// Serializes this TurnFeedbackResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TurnFeedbackResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TurnFeedbackResponse&&(identical(other.partyId, _this.partyId) || other.partyId == _this.partyId)&&(identical(other.lobbyingGroupId, _this.lobbyingGroupId) || other.lobbyingGroupId == _this.lobbyingGroupId)&&(identical(other.response, _this.response) || other.response == _this.response));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TurnFeedbackResponse;
  return Object.hash(runtimeType,_this.partyId,_this.lobbyingGroupId,_this.response);
}

@override
String toString() {
  final _this = this as TurnFeedbackResponse;
  return 'TurnFeedbackResponse(partyId: ${_this.partyId}, lobbyingGroupId: ${_this.lobbyingGroupId}, response: ${_this.response})';
}


}

/// @nodoc
abstract mixin class $TurnFeedbackResponseCopyWith<$Res>  {
  factory $TurnFeedbackResponseCopyWith(TurnFeedbackResponse value, $Res Function(TurnFeedbackResponse) _then) = _$TurnFeedbackResponseCopyWithImpl;
@useResult
$Res call({
 String? partyId, String? lobbyingGroupId, String response
});




}
/// @nodoc
class _$TurnFeedbackResponseCopyWithImpl<$Res>
    implements $TurnFeedbackResponseCopyWith<$Res> {
  _$TurnFeedbackResponseCopyWithImpl(this._self, this._then);

  final TurnFeedbackResponse _self;
  final $Res Function(TurnFeedbackResponse) _then;

/// Create a copy of TurnFeedbackResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? partyId = freezed,Object? lobbyingGroupId = freezed,Object? response = null,}) {
  return _then(TurnFeedbackResponse(
partyId: freezed == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String?,lobbyingGroupId: freezed == lobbyingGroupId ? _self.lobbyingGroupId : lobbyingGroupId // ignore: cast_nullable_to_non_nullable
as String?,response: null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TurnFeedbackResponse].
extension TurnFeedbackResponsePatterns on TurnFeedbackResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TurnFeedbackResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TurnFeedbackResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TurnFeedbackResponse value)  $default,){
final _that = this;
switch (_that) {
case _TurnFeedbackResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TurnFeedbackResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TurnFeedbackResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? partyId,  String? lobbyingGroupId,  String response)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TurnFeedbackResponse() when $default != null:
return $default(_that.partyId,_that.lobbyingGroupId,_that.response);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? partyId,  String? lobbyingGroupId,  String response)  $default,) {final _that = this;
switch (_that) {
case _TurnFeedbackResponse():
return $default(_that.partyId,_that.lobbyingGroupId,_that.response);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? partyId,  String? lobbyingGroupId,  String response)?  $default,) {final _that = this;
switch (_that) {
case _TurnFeedbackResponse() when $default != null:
return $default(_that.partyId,_that.lobbyingGroupId,_that.response);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TurnFeedbackResponse implements TurnFeedbackResponse {
  const _TurnFeedbackResponse({this.partyId, this.lobbyingGroupId, required this.response});
  factory _TurnFeedbackResponse.fromJson(Map<String, dynamic> json) => _$TurnFeedbackResponseFromJson(json);

@override final  String? partyId;
@override final  String? lobbyingGroupId;
@override final  String response;

/// Create a copy of TurnFeedbackResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TurnFeedbackResponseCopyWith<_TurnFeedbackResponse> get copyWith => __$TurnFeedbackResponseCopyWithImpl<_TurnFeedbackResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TurnFeedbackResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TurnFeedbackResponse&&(identical(other.partyId, partyId) || other.partyId == partyId)&&(identical(other.lobbyingGroupId, lobbyingGroupId) || other.lobbyingGroupId == lobbyingGroupId)&&(identical(other.response, response) || other.response == response));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,partyId,lobbyingGroupId,response);
}

@override
String toString() {
    return 'TurnFeedbackResponse(partyId: $partyId, lobbyingGroupId: $lobbyingGroupId, response: $response)';
}


}

/// @nodoc
abstract mixin class _$TurnFeedbackResponseCopyWith<$Res> implements $TurnFeedbackResponseCopyWith<$Res> {
  factory _$TurnFeedbackResponseCopyWith(_TurnFeedbackResponse value, $Res Function(_TurnFeedbackResponse) _then) = __$TurnFeedbackResponseCopyWithImpl;
@override @useResult
$Res call({
 String? partyId, String? lobbyingGroupId, String response
});




}
/// @nodoc
class __$TurnFeedbackResponseCopyWithImpl<$Res>
    implements _$TurnFeedbackResponseCopyWith<$Res> {
  __$TurnFeedbackResponseCopyWithImpl(this._self, this._then);

  final _TurnFeedbackResponse _self;
  final $Res Function(_TurnFeedbackResponse) _then;

/// Create a copy of TurnFeedbackResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? partyId = freezed,Object? lobbyingGroupId = freezed,Object? response = null,}) {
  return _then(_TurnFeedbackResponse(
partyId: freezed == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String?,lobbyingGroupId: freezed == lobbyingGroupId ? _self.lobbyingGroupId : lobbyingGroupId // ignore: cast_nullable_to_non_nullable
as String?,response: null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TurnBillAmendmentResponse {

 String? get billId;@StringListConverter() List<String> get amendments;
/// Create a copy of TurnBillAmendmentResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TurnBillAmendmentResponseCopyWith<TurnBillAmendmentResponse> get copyWith => _$TurnBillAmendmentResponseCopyWithImpl<TurnBillAmendmentResponse>(this as TurnBillAmendmentResponse, _$identity);

  /// Serializes this TurnBillAmendmentResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TurnBillAmendmentResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TurnBillAmendmentResponse&&(identical(other.billId, _this.billId) || other.billId == _this.billId)&&const DeepCollectionEquality().equals(other.amendments, _this.amendments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TurnBillAmendmentResponse;
  return Object.hash(runtimeType,_this.billId,const DeepCollectionEquality().hash(_this.amendments));
}

@override
String toString() {
  final _this = this as TurnBillAmendmentResponse;
  return 'TurnBillAmendmentResponse(billId: ${_this.billId}, amendments: ${_this.amendments})';
}


}

/// @nodoc
abstract mixin class $TurnBillAmendmentResponseCopyWith<$Res>  {
  factory $TurnBillAmendmentResponseCopyWith(TurnBillAmendmentResponse value, $Res Function(TurnBillAmendmentResponse) _then) = _$TurnBillAmendmentResponseCopyWithImpl;
@useResult
$Res call({
 String? billId,@StringListConverter() List<String> amendments
});




}
/// @nodoc
class _$TurnBillAmendmentResponseCopyWithImpl<$Res>
    implements $TurnBillAmendmentResponseCopyWith<$Res> {
  _$TurnBillAmendmentResponseCopyWithImpl(this._self, this._then);

  final TurnBillAmendmentResponse _self;
  final $Res Function(TurnBillAmendmentResponse) _then;

/// Create a copy of TurnBillAmendmentResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? billId = freezed,Object? amendments = null,}) {
  return _then(TurnBillAmendmentResponse(
billId: freezed == billId ? _self.billId : billId // ignore: cast_nullable_to_non_nullable
as String?,amendments: null == amendments ? _self.amendments : amendments // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [TurnBillAmendmentResponse].
extension TurnBillAmendmentResponsePatterns on TurnBillAmendmentResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TurnBillAmendmentResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TurnBillAmendmentResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TurnBillAmendmentResponse value)  $default,){
final _that = this;
switch (_that) {
case _TurnBillAmendmentResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TurnBillAmendmentResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TurnBillAmendmentResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? billId, @StringListConverter()  List<String> amendments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TurnBillAmendmentResponse() when $default != null:
return $default(_that.billId,_that.amendments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? billId, @StringListConverter()  List<String> amendments)  $default,) {final _that = this;
switch (_that) {
case _TurnBillAmendmentResponse():
return $default(_that.billId,_that.amendments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? billId, @StringListConverter()  List<String> amendments)?  $default,) {final _that = this;
switch (_that) {
case _TurnBillAmendmentResponse() when $default != null:
return $default(_that.billId,_that.amendments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TurnBillAmendmentResponse implements TurnBillAmendmentResponse {
  const _TurnBillAmendmentResponse({this.billId, @StringListConverter()  List<String> amendments = const []}): _amendments = amendments;
  factory _TurnBillAmendmentResponse.fromJson(Map<String, dynamic> json) => _$TurnBillAmendmentResponseFromJson(json);

@override final  String? billId;
 final  List<String> _amendments;
@override@JsonKey()@StringListConverter() List<String> get amendments {
  if (_amendments is EqualUnmodifiableListView) return _amendments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_amendments);
}


/// Create a copy of TurnBillAmendmentResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TurnBillAmendmentResponseCopyWith<_TurnBillAmendmentResponse> get copyWith => __$TurnBillAmendmentResponseCopyWithImpl<_TurnBillAmendmentResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TurnBillAmendmentResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TurnBillAmendmentResponse&&(identical(other.billId, billId) || other.billId == billId)&&const DeepCollectionEquality().equals(other.amendments, _amendments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,billId,const DeepCollectionEquality().hash(_amendments));
}

@override
String toString() {
    return 'TurnBillAmendmentResponse(billId: $billId, amendments: $amendments)';
}


}

/// @nodoc
abstract mixin class _$TurnBillAmendmentResponseCopyWith<$Res> implements $TurnBillAmendmentResponseCopyWith<$Res> {
  factory _$TurnBillAmendmentResponseCopyWith(_TurnBillAmendmentResponse value, $Res Function(_TurnBillAmendmentResponse) _then) = __$TurnBillAmendmentResponseCopyWithImpl;
@override @useResult
$Res call({
 String? billId,@StringListConverter() List<String> amendments
});




}
/// @nodoc
class __$TurnBillAmendmentResponseCopyWithImpl<$Res>
    implements _$TurnBillAmendmentResponseCopyWith<$Res> {
  __$TurnBillAmendmentResponseCopyWithImpl(this._self, this._then);

  final _TurnBillAmendmentResponse _self;
  final $Res Function(_TurnBillAmendmentResponse) _then;

/// Create a copy of TurnBillAmendmentResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? billId = freezed,Object? amendments = null,}) {
  return _then(_TurnBillAmendmentResponse(
billId: freezed == billId ? _self.billId : billId // ignore: cast_nullable_to_non_nullable
as String?,amendments: null == amendments ? _self._amendments : amendments // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$TurnResponse {

 List<TurnRepresentativeResponse> get representatives; TurnBillResponse? get bill; TurnFundingResponse? get funding; TurnCampaignResponse? get campaign; TurnFeedbackResponse? get feedback; TurnIncidentResponse? get incident; List<TurnBillAmendmentResponse> get billAmendments;
/// Create a copy of TurnResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TurnResponseCopyWith<TurnResponse> get copyWith => _$TurnResponseCopyWithImpl<TurnResponse>(this as TurnResponse, _$identity);

  /// Serializes this TurnResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TurnResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TurnResponse&&const DeepCollectionEquality().equals(other.representatives, _this.representatives)&&(identical(other.bill, _this.bill) || other.bill == _this.bill)&&(identical(other.funding, _this.funding) || other.funding == _this.funding)&&(identical(other.campaign, _this.campaign) || other.campaign == _this.campaign)&&(identical(other.feedback, _this.feedback) || other.feedback == _this.feedback)&&(identical(other.incident, _this.incident) || other.incident == _this.incident)&&const DeepCollectionEquality().equals(other.billAmendments, _this.billAmendments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TurnResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.representatives),_this.bill,_this.funding,_this.campaign,_this.feedback,_this.incident,const DeepCollectionEquality().hash(_this.billAmendments));
}

@override
String toString() {
  final _this = this as TurnResponse;
  return 'TurnResponse(representatives: ${_this.representatives}, bill: ${_this.bill}, funding: ${_this.funding}, campaign: ${_this.campaign}, feedback: ${_this.feedback}, incident: ${_this.incident}, billAmendments: ${_this.billAmendments})';
}


}

/// @nodoc
abstract mixin class $TurnResponseCopyWith<$Res>  {
  factory $TurnResponseCopyWith(TurnResponse value, $Res Function(TurnResponse) _then) = _$TurnResponseCopyWithImpl;
@useResult
$Res call({
 List<TurnRepresentativeResponse> representatives, TurnBillResponse? bill, TurnFundingResponse? funding, TurnCampaignResponse? campaign, TurnFeedbackResponse? feedback, TurnIncidentResponse? incident, List<TurnBillAmendmentResponse> billAmendments
});


$TurnBillResponseCopyWith<$Res>? get bill;$TurnFundingResponseCopyWith<$Res>? get funding;$TurnCampaignResponseCopyWith<$Res>? get campaign;$TurnFeedbackResponseCopyWith<$Res>? get feedback;$TurnIncidentResponseCopyWith<$Res>? get incident;

}
/// @nodoc
class _$TurnResponseCopyWithImpl<$Res>
    implements $TurnResponseCopyWith<$Res> {
  _$TurnResponseCopyWithImpl(this._self, this._then);

  final TurnResponse _self;
  final $Res Function(TurnResponse) _then;

/// Create a copy of TurnResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? representatives = null,Object? bill = freezed,Object? funding = freezed,Object? campaign = freezed,Object? feedback = freezed,Object? incident = freezed,Object? billAmendments = null,}) {
  return _then(TurnResponse(
representatives: null == representatives ? _self.representatives : representatives // ignore: cast_nullable_to_non_nullable
as List<TurnRepresentativeResponse>,bill: freezed == bill ? _self.bill : bill // ignore: cast_nullable_to_non_nullable
as TurnBillResponse?,funding: freezed == funding ? _self.funding : funding // ignore: cast_nullable_to_non_nullable
as TurnFundingResponse?,campaign: freezed == campaign ? _self.campaign : campaign // ignore: cast_nullable_to_non_nullable
as TurnCampaignResponse?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as TurnFeedbackResponse?,incident: freezed == incident ? _self.incident : incident // ignore: cast_nullable_to_non_nullable
as TurnIncidentResponse?,billAmendments: null == billAmendments ? _self.billAmendments : billAmendments // ignore: cast_nullable_to_non_nullable
as List<TurnBillAmendmentResponse>,
  ));
}
/// Create a copy of TurnResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TurnBillResponseCopyWith<$Res>? get bill {
    if (_self.bill == null) {
    return null;
  }

  return $TurnBillResponseCopyWith<$Res>(_self.bill!, (value) {
    return _then(_self.copyWith(bill: value));
  });
}/// Create a copy of TurnResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TurnFundingResponseCopyWith<$Res>? get funding {
    if (_self.funding == null) {
    return null;
  }

  return $TurnFundingResponseCopyWith<$Res>(_self.funding!, (value) {
    return _then(_self.copyWith(funding: value));
  });
}/// Create a copy of TurnResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TurnCampaignResponseCopyWith<$Res>? get campaign {
    if (_self.campaign == null) {
    return null;
  }

  return $TurnCampaignResponseCopyWith<$Res>(_self.campaign!, (value) {
    return _then(_self.copyWith(campaign: value));
  });
}/// Create a copy of TurnResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TurnFeedbackResponseCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $TurnFeedbackResponseCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}/// Create a copy of TurnResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TurnIncidentResponseCopyWith<$Res>? get incident {
    if (_self.incident == null) {
    return null;
  }

  return $TurnIncidentResponseCopyWith<$Res>(_self.incident!, (value) {
    return _then(_self.copyWith(incident: value));
  });
}
}


/// Adds pattern-matching-related methods to [TurnResponse].
extension TurnResponsePatterns on TurnResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TurnResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TurnResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TurnResponse value)  $default,){
final _that = this;
switch (_that) {
case _TurnResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TurnResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TurnResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TurnRepresentativeResponse> representatives,  TurnBillResponse? bill,  TurnFundingResponse? funding,  TurnCampaignResponse? campaign,  TurnFeedbackResponse? feedback,  TurnIncidentResponse? incident,  List<TurnBillAmendmentResponse> billAmendments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TurnResponse() when $default != null:
return $default(_that.representatives,_that.bill,_that.funding,_that.campaign,_that.feedback,_that.incident,_that.billAmendments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TurnRepresentativeResponse> representatives,  TurnBillResponse? bill,  TurnFundingResponse? funding,  TurnCampaignResponse? campaign,  TurnFeedbackResponse? feedback,  TurnIncidentResponse? incident,  List<TurnBillAmendmentResponse> billAmendments)  $default,) {final _that = this;
switch (_that) {
case _TurnResponse():
return $default(_that.representatives,_that.bill,_that.funding,_that.campaign,_that.feedback,_that.incident,_that.billAmendments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TurnRepresentativeResponse> representatives,  TurnBillResponse? bill,  TurnFundingResponse? funding,  TurnCampaignResponse? campaign,  TurnFeedbackResponse? feedback,  TurnIncidentResponse? incident,  List<TurnBillAmendmentResponse> billAmendments)?  $default,) {final _that = this;
switch (_that) {
case _TurnResponse() when $default != null:
return $default(_that.representatives,_that.bill,_that.funding,_that.campaign,_that.feedback,_that.incident,_that.billAmendments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TurnResponse implements TurnResponse {
  const _TurnResponse({ List<TurnRepresentativeResponse> representatives = const [], this.bill, this.funding, this.campaign, this.feedback, this.incident,  List<TurnBillAmendmentResponse> billAmendments = const []}): _representatives = representatives,_billAmendments = billAmendments;
  factory _TurnResponse.fromJson(Map<String, dynamic> json) => _$TurnResponseFromJson(json);

 final  List<TurnRepresentativeResponse> _representatives;
@override@JsonKey() List<TurnRepresentativeResponse> get representatives {
  if (_representatives is EqualUnmodifiableListView) return _representatives;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_representatives);
}

@override final  TurnBillResponse? bill;
@override final  TurnFundingResponse? funding;
@override final  TurnCampaignResponse? campaign;
@override final  TurnFeedbackResponse? feedback;
@override final  TurnIncidentResponse? incident;
 final  List<TurnBillAmendmentResponse> _billAmendments;
@override@JsonKey() List<TurnBillAmendmentResponse> get billAmendments {
  if (_billAmendments is EqualUnmodifiableListView) return _billAmendments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_billAmendments);
}


/// Create a copy of TurnResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TurnResponseCopyWith<_TurnResponse> get copyWith => __$TurnResponseCopyWithImpl<_TurnResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TurnResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TurnResponse&&const DeepCollectionEquality().equals(other.representatives, _representatives)&&(identical(other.bill, bill) || other.bill == bill)&&(identical(other.funding, funding) || other.funding == funding)&&(identical(other.campaign, campaign) || other.campaign == campaign)&&(identical(other.feedback, feedback) || other.feedback == feedback)&&(identical(other.incident, incident) || other.incident == incident)&&const DeepCollectionEquality().equals(other.billAmendments, _billAmendments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_representatives),bill,funding,campaign,feedback,incident,const DeepCollectionEquality().hash(_billAmendments));
}

@override
String toString() {
    return 'TurnResponse(representatives: $representatives, bill: $bill, funding: $funding, campaign: $campaign, feedback: $feedback, incident: $incident, billAmendments: $billAmendments)';
}


}

/// @nodoc
abstract mixin class _$TurnResponseCopyWith<$Res> implements $TurnResponseCopyWith<$Res> {
  factory _$TurnResponseCopyWith(_TurnResponse value, $Res Function(_TurnResponse) _then) = __$TurnResponseCopyWithImpl;
@override @useResult
$Res call({
 List<TurnRepresentativeResponse> representatives, TurnBillResponse? bill, TurnFundingResponse? funding, TurnCampaignResponse? campaign, TurnFeedbackResponse? feedback, TurnIncidentResponse? incident, List<TurnBillAmendmentResponse> billAmendments
});


@override $TurnBillResponseCopyWith<$Res>? get bill;@override $TurnFundingResponseCopyWith<$Res>? get funding;@override $TurnCampaignResponseCopyWith<$Res>? get campaign;@override $TurnFeedbackResponseCopyWith<$Res>? get feedback;@override $TurnIncidentResponseCopyWith<$Res>? get incident;

}
/// @nodoc
class __$TurnResponseCopyWithImpl<$Res>
    implements _$TurnResponseCopyWith<$Res> {
  __$TurnResponseCopyWithImpl(this._self, this._then);

  final _TurnResponse _self;
  final $Res Function(_TurnResponse) _then;

/// Create a copy of TurnResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? representatives = null,Object? bill = freezed,Object? funding = freezed,Object? campaign = freezed,Object? feedback = freezed,Object? incident = freezed,Object? billAmendments = null,}) {
  return _then(_TurnResponse(
representatives: null == representatives ? _self._representatives : representatives // ignore: cast_nullable_to_non_nullable
as List<TurnRepresentativeResponse>,bill: freezed == bill ? _self.bill : bill // ignore: cast_nullable_to_non_nullable
as TurnBillResponse?,funding: freezed == funding ? _self.funding : funding // ignore: cast_nullable_to_non_nullable
as TurnFundingResponse?,campaign: freezed == campaign ? _self.campaign : campaign // ignore: cast_nullable_to_non_nullable
as TurnCampaignResponse?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as TurnFeedbackResponse?,incident: freezed == incident ? _self.incident : incident // ignore: cast_nullable_to_non_nullable
as TurnIncidentResponse?,billAmendments: null == billAmendments ? _self._billAmendments : billAmendments // ignore: cast_nullable_to_non_nullable
as List<TurnBillAmendmentResponse>,
  ));
}

/// Create a copy of TurnResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TurnBillResponseCopyWith<$Res>? get bill {
    if (_self.bill == null) {
    return null;
  }

  return $TurnBillResponseCopyWith<$Res>(_self.bill!, (value) {
    return _then(_self.copyWith(bill: value));
  });
}/// Create a copy of TurnResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TurnFundingResponseCopyWith<$Res>? get funding {
    if (_self.funding == null) {
    return null;
  }

  return $TurnFundingResponseCopyWith<$Res>(_self.funding!, (value) {
    return _then(_self.copyWith(funding: value));
  });
}/// Create a copy of TurnResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TurnCampaignResponseCopyWith<$Res>? get campaign {
    if (_self.campaign == null) {
    return null;
  }

  return $TurnCampaignResponseCopyWith<$Res>(_self.campaign!, (value) {
    return _then(_self.copyWith(campaign: value));
  });
}/// Create a copy of TurnResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TurnFeedbackResponseCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $TurnFeedbackResponseCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}/// Create a copy of TurnResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TurnIncidentResponseCopyWith<$Res>? get incident {
    if (_self.incident == null) {
    return null;
  }

  return $TurnIncidentResponseCopyWith<$Res>(_self.incident!, (value) {
    return _then(_self.copyWith(incident: value));
  });
}
}

// dart format on
