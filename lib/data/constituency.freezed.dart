// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'constituency.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Constituency {

 String get id; String get name;@StringConverter() String get geographicalArea;@StringConverter() String get economy;@StringConverter() String get demography;@StringListConverter() List<String> get keyIssues;
/// Create a copy of Constituency
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConstituencyCopyWith<Constituency> get copyWith => _$ConstituencyCopyWithImpl<Constituency>(this as Constituency, _$identity);

  /// Serializes this Constituency to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Constituency;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Constituency&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.geographicalArea, _this.geographicalArea) || other.geographicalArea == _this.geographicalArea)&&(identical(other.economy, _this.economy) || other.economy == _this.economy)&&(identical(other.demography, _this.demography) || other.demography == _this.demography)&&const DeepCollectionEquality().equals(other.keyIssues, _this.keyIssues));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Constituency;
  return Object.hash(runtimeType,_this.id,_this.name,_this.geographicalArea,_this.economy,_this.demography,const DeepCollectionEquality().hash(_this.keyIssues));
}

@override
String toString() {
  final _this = this as Constituency;
  return 'Constituency(id: ${_this.id}, name: ${_this.name}, geographicalArea: ${_this.geographicalArea}, economy: ${_this.economy}, demography: ${_this.demography}, keyIssues: ${_this.keyIssues})';
}


}

/// @nodoc
abstract mixin class $ConstituencyCopyWith<$Res>  {
  factory $ConstituencyCopyWith(Constituency value, $Res Function(Constituency) _then) = _$ConstituencyCopyWithImpl;
@useResult
$Res call({
 String id, String name,@StringConverter() String geographicalArea,@StringConverter() String economy,@StringConverter() String demography,@StringListConverter() List<String> keyIssues
});




}
/// @nodoc
class _$ConstituencyCopyWithImpl<$Res>
    implements $ConstituencyCopyWith<$Res> {
  _$ConstituencyCopyWithImpl(this._self, this._then);

  final Constituency _self;
  final $Res Function(Constituency) _then;

/// Create a copy of Constituency
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? geographicalArea = null,Object? economy = null,Object? demography = null,Object? keyIssues = null,}) {
  return _then(Constituency(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,geographicalArea: null == geographicalArea ? _self.geographicalArea : geographicalArea // ignore: cast_nullable_to_non_nullable
as String,economy: null == economy ? _self.economy : economy // ignore: cast_nullable_to_non_nullable
as String,demography: null == demography ? _self.demography : demography // ignore: cast_nullable_to_non_nullable
as String,keyIssues: null == keyIssues ? _self.keyIssues : keyIssues // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Constituency].
extension ConstituencyPatterns on Constituency {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Constituency value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Constituency() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Constituency value)  $default,){
final _that = this;
switch (_that) {
case _Constituency():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Constituency value)?  $default,){
final _that = this;
switch (_that) {
case _Constituency() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @StringConverter()  String geographicalArea, @StringConverter()  String economy, @StringConverter()  String demography, @StringListConverter()  List<String> keyIssues)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Constituency() when $default != null:
return $default(_that.id,_that.name,_that.geographicalArea,_that.economy,_that.demography,_that.keyIssues);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @StringConverter()  String geographicalArea, @StringConverter()  String economy, @StringConverter()  String demography, @StringListConverter()  List<String> keyIssues)  $default,) {final _that = this;
switch (_that) {
case _Constituency():
return $default(_that.id,_that.name,_that.geographicalArea,_that.economy,_that.demography,_that.keyIssues);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @StringConverter()  String geographicalArea, @StringConverter()  String economy, @StringConverter()  String demography, @StringListConverter()  List<String> keyIssues)?  $default,) {final _that = this;
switch (_that) {
case _Constituency() when $default != null:
return $default(_that.id,_that.name,_that.geographicalArea,_that.economy,_that.demography,_that.keyIssues);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Constituency implements Constituency {
  const _Constituency({required this.id, required this.name, @StringConverter() required this.geographicalArea, @StringConverter() required this.economy, @StringConverter() required this.demography, @StringListConverter() required  List<String> keyIssues}): _keyIssues = keyIssues;
  factory _Constituency.fromJson(Map<String, dynamic> json) => _$ConstituencyFromJson(json);

@override final  String id;
@override final  String name;
@override@StringConverter() final  String geographicalArea;
@override@StringConverter() final  String economy;
@override@StringConverter() final  String demography;
 final  List<String> _keyIssues;
@override@StringListConverter() List<String> get keyIssues {
  if (_keyIssues is EqualUnmodifiableListView) return _keyIssues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_keyIssues);
}


/// Create a copy of Constituency
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConstituencyCopyWith<_Constituency> get copyWith => __$ConstituencyCopyWithImpl<_Constituency>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConstituencyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Constituency&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.geographicalArea, geographicalArea) || other.geographicalArea == geographicalArea)&&(identical(other.economy, economy) || other.economy == economy)&&(identical(other.demography, demography) || other.demography == demography)&&const DeepCollectionEquality().equals(other.keyIssues, _keyIssues));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,geographicalArea,economy,demography,const DeepCollectionEquality().hash(_keyIssues));
}

@override
String toString() {
    return 'Constituency(id: $id, name: $name, geographicalArea: $geographicalArea, economy: $economy, demography: $demography, keyIssues: $keyIssues)';
}


}

/// @nodoc
abstract mixin class _$ConstituencyCopyWith<$Res> implements $ConstituencyCopyWith<$Res> {
  factory _$ConstituencyCopyWith(_Constituency value, $Res Function(_Constituency) _then) = __$ConstituencyCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@StringConverter() String geographicalArea,@StringConverter() String economy,@StringConverter() String demography,@StringListConverter() List<String> keyIssues
});




}
/// @nodoc
class __$ConstituencyCopyWithImpl<$Res>
    implements _$ConstituencyCopyWith<$Res> {
  __$ConstituencyCopyWithImpl(this._self, this._then);

  final _Constituency _self;
  final $Res Function(_Constituency) _then;

/// Create a copy of Constituency
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? geographicalArea = null,Object? economy = null,Object? demography = null,Object? keyIssues = null,}) {
  return _then(_Constituency(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,geographicalArea: null == geographicalArea ? _self.geographicalArea : geographicalArea // ignore: cast_nullable_to_non_nullable
as String,economy: null == economy ? _self.economy : economy // ignore: cast_nullable_to_non_nullable
as String,demography: null == demography ? _self.demography : demography // ignore: cast_nullable_to_non_nullable
as String,keyIssues: null == keyIssues ? _self._keyIssues : keyIssues // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
