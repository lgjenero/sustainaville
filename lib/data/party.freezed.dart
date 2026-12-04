// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'party.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Party {

 String get id; String get name; String get ideologicalStance; Character get leader; String get officeStyle;@StringListConverter() List<String> get keyPolicies;@StringListConverter() List<String> get supportBase;
/// Create a copy of Party
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PartyCopyWith<Party> get copyWith => _$PartyCopyWithImpl<Party>(this as Party, _$identity);

  /// Serializes this Party to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Party;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Party&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.ideologicalStance, _this.ideologicalStance) || other.ideologicalStance == _this.ideologicalStance)&&(identical(other.leader, _this.leader) || other.leader == _this.leader)&&(identical(other.officeStyle, _this.officeStyle) || other.officeStyle == _this.officeStyle)&&const DeepCollectionEquality().equals(other.keyPolicies, _this.keyPolicies)&&const DeepCollectionEquality().equals(other.supportBase, _this.supportBase));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Party;
  return Object.hash(runtimeType,_this.id,_this.name,_this.ideologicalStance,_this.leader,_this.officeStyle,const DeepCollectionEquality().hash(_this.keyPolicies),const DeepCollectionEquality().hash(_this.supportBase));
}

@override
String toString() {
  final _this = this as Party;
  return 'Party(id: ${_this.id}, name: ${_this.name}, ideologicalStance: ${_this.ideologicalStance}, leader: ${_this.leader}, officeStyle: ${_this.officeStyle}, keyPolicies: ${_this.keyPolicies}, supportBase: ${_this.supportBase})';
}


}

/// @nodoc
abstract mixin class $PartyCopyWith<$Res>  {
  factory $PartyCopyWith(Party value, $Res Function(Party) _then) = _$PartyCopyWithImpl;
@useResult
$Res call({
 String id, String name, String ideologicalStance, Character leader, String officeStyle,@StringListConverter() List<String> keyPolicies,@StringListConverter() List<String> supportBase
});


$CharacterCopyWith<$Res> get leader;

}
/// @nodoc
class _$PartyCopyWithImpl<$Res>
    implements $PartyCopyWith<$Res> {
  _$PartyCopyWithImpl(this._self, this._then);

  final Party _self;
  final $Res Function(Party) _then;

/// Create a copy of Party
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? ideologicalStance = null,Object? leader = null,Object? officeStyle = null,Object? keyPolicies = null,Object? supportBase = null,}) {
  return _then(Party(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,ideologicalStance: null == ideologicalStance ? _self.ideologicalStance : ideologicalStance // ignore: cast_nullable_to_non_nullable
as String,leader: null == leader ? _self.leader : leader // ignore: cast_nullable_to_non_nullable
as Character,officeStyle: null == officeStyle ? _self.officeStyle : officeStyle // ignore: cast_nullable_to_non_nullable
as String,keyPolicies: null == keyPolicies ? _self.keyPolicies : keyPolicies // ignore: cast_nullable_to_non_nullable
as List<String>,supportBase: null == supportBase ? _self.supportBase : supportBase // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of Party
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterCopyWith<$Res> get leader {
  
  return $CharacterCopyWith<$Res>(_self.leader, (value) {
    return _then(_self.copyWith(leader: value));
  });
}
}


/// Adds pattern-matching-related methods to [Party].
extension PartyPatterns on Party {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Party value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Party() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Party value)  $default,){
final _that = this;
switch (_that) {
case _Party():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Party value)?  $default,){
final _that = this;
switch (_that) {
case _Party() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String ideologicalStance,  Character leader,  String officeStyle, @StringListConverter()  List<String> keyPolicies, @StringListConverter()  List<String> supportBase)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Party() when $default != null:
return $default(_that.id,_that.name,_that.ideologicalStance,_that.leader,_that.officeStyle,_that.keyPolicies,_that.supportBase);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String ideologicalStance,  Character leader,  String officeStyle, @StringListConverter()  List<String> keyPolicies, @StringListConverter()  List<String> supportBase)  $default,) {final _that = this;
switch (_that) {
case _Party():
return $default(_that.id,_that.name,_that.ideologicalStance,_that.leader,_that.officeStyle,_that.keyPolicies,_that.supportBase);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String ideologicalStance,  Character leader,  String officeStyle, @StringListConverter()  List<String> keyPolicies, @StringListConverter()  List<String> supportBase)?  $default,) {final _that = this;
switch (_that) {
case _Party() when $default != null:
return $default(_that.id,_that.name,_that.ideologicalStance,_that.leader,_that.officeStyle,_that.keyPolicies,_that.supportBase);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Party implements Party {
  const _Party({required this.id, required this.name, required this.ideologicalStance, required this.leader, required this.officeStyle, @StringListConverter() required  List<String> keyPolicies, @StringListConverter() required  List<String> supportBase}): _keyPolicies = keyPolicies,_supportBase = supportBase;
  factory _Party.fromJson(Map<String, dynamic> json) => _$PartyFromJson(json);

@override final  String id;
@override final  String name;
@override final  String ideologicalStance;
@override final  Character leader;
@override final  String officeStyle;
 final  List<String> _keyPolicies;
@override@StringListConverter() List<String> get keyPolicies {
  if (_keyPolicies is EqualUnmodifiableListView) return _keyPolicies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_keyPolicies);
}

 final  List<String> _supportBase;
@override@StringListConverter() List<String> get supportBase {
  if (_supportBase is EqualUnmodifiableListView) return _supportBase;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_supportBase);
}


/// Create a copy of Party
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PartyCopyWith<_Party> get copyWith => __$PartyCopyWithImpl<_Party>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PartyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Party&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.ideologicalStance, ideologicalStance) || other.ideologicalStance == ideologicalStance)&&(identical(other.leader, leader) || other.leader == leader)&&(identical(other.officeStyle, officeStyle) || other.officeStyle == officeStyle)&&const DeepCollectionEquality().equals(other.keyPolicies, _keyPolicies)&&const DeepCollectionEquality().equals(other.supportBase, _supportBase));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,ideologicalStance,leader,officeStyle,const DeepCollectionEquality().hash(_keyPolicies),const DeepCollectionEquality().hash(_supportBase));
}

@override
String toString() {
    return 'Party(id: $id, name: $name, ideologicalStance: $ideologicalStance, leader: $leader, officeStyle: $officeStyle, keyPolicies: $keyPolicies, supportBase: $supportBase)';
}


}

/// @nodoc
abstract mixin class _$PartyCopyWith<$Res> implements $PartyCopyWith<$Res> {
  factory _$PartyCopyWith(_Party value, $Res Function(_Party) _then) = __$PartyCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String ideologicalStance, Character leader, String officeStyle,@StringListConverter() List<String> keyPolicies,@StringListConverter() List<String> supportBase
});


@override $CharacterCopyWith<$Res> get leader;

}
/// @nodoc
class __$PartyCopyWithImpl<$Res>
    implements _$PartyCopyWith<$Res> {
  __$PartyCopyWithImpl(this._self, this._then);

  final _Party _self;
  final $Res Function(_Party) _then;

/// Create a copy of Party
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? ideologicalStance = null,Object? leader = null,Object? officeStyle = null,Object? keyPolicies = null,Object? supportBase = null,}) {
  return _then(_Party(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,ideologicalStance: null == ideologicalStance ? _self.ideologicalStance : ideologicalStance // ignore: cast_nullable_to_non_nullable
as String,leader: null == leader ? _self.leader : leader // ignore: cast_nullable_to_non_nullable
as Character,officeStyle: null == officeStyle ? _self.officeStyle : officeStyle // ignore: cast_nullable_to_non_nullable
as String,keyPolicies: null == keyPolicies ? _self._keyPolicies : keyPolicies // ignore: cast_nullable_to_non_nullable
as List<String>,supportBase: null == supportBase ? _self._supportBase : supportBase // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of Party
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterCopyWith<$Res> get leader {
  
  return $CharacterCopyWith<$Res>(_self.leader, (value) {
    return _then(_self.copyWith(leader: value));
  });
}
}

// dart format on
