// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lobbying_group.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LobbyingGroup {

 String get id; String get name;@StringConverter() String get agenda;@StringConverter() String get areasOfInfluence; Character get leader; String get officeStyle;@StringListConverter() List<String> get supportBase; String get influenceLevel; String get financialStrength;
/// Create a copy of LobbyingGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LobbyingGroupCopyWith<LobbyingGroup> get copyWith => _$LobbyingGroupCopyWithImpl<LobbyingGroup>(this as LobbyingGroup, _$identity);

  /// Serializes this LobbyingGroup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LobbyingGroup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LobbyingGroup&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.agenda, _this.agenda) || other.agenda == _this.agenda)&&(identical(other.areasOfInfluence, _this.areasOfInfluence) || other.areasOfInfluence == _this.areasOfInfluence)&&(identical(other.leader, _this.leader) || other.leader == _this.leader)&&(identical(other.officeStyle, _this.officeStyle) || other.officeStyle == _this.officeStyle)&&const DeepCollectionEquality().equals(other.supportBase, _this.supportBase)&&(identical(other.influenceLevel, _this.influenceLevel) || other.influenceLevel == _this.influenceLevel)&&(identical(other.financialStrength, _this.financialStrength) || other.financialStrength == _this.financialStrength));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LobbyingGroup;
  return Object.hash(runtimeType,_this.id,_this.name,_this.agenda,_this.areasOfInfluence,_this.leader,_this.officeStyle,const DeepCollectionEquality().hash(_this.supportBase),_this.influenceLevel,_this.financialStrength);
}

@override
String toString() {
  final _this = this as LobbyingGroup;
  return 'LobbyingGroup(id: ${_this.id}, name: ${_this.name}, agenda: ${_this.agenda}, areasOfInfluence: ${_this.areasOfInfluence}, leader: ${_this.leader}, officeStyle: ${_this.officeStyle}, supportBase: ${_this.supportBase}, influenceLevel: ${_this.influenceLevel}, financialStrength: ${_this.financialStrength})';
}


}

/// @nodoc
abstract mixin class $LobbyingGroupCopyWith<$Res>  {
  factory $LobbyingGroupCopyWith(LobbyingGroup value, $Res Function(LobbyingGroup) _then) = _$LobbyingGroupCopyWithImpl;
@useResult
$Res call({
 String id, String name,@StringConverter() String agenda,@StringConverter() String areasOfInfluence, Character leader, String officeStyle,@StringListConverter() List<String> supportBase, String influenceLevel, String financialStrength
});


$CharacterCopyWith<$Res> get leader;

}
/// @nodoc
class _$LobbyingGroupCopyWithImpl<$Res>
    implements $LobbyingGroupCopyWith<$Res> {
  _$LobbyingGroupCopyWithImpl(this._self, this._then);

  final LobbyingGroup _self;
  final $Res Function(LobbyingGroup) _then;

/// Create a copy of LobbyingGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? agenda = null,Object? areasOfInfluence = null,Object? leader = null,Object? officeStyle = null,Object? supportBase = null,Object? influenceLevel = null,Object? financialStrength = null,}) {
  return _then(LobbyingGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,agenda: null == agenda ? _self.agenda : agenda // ignore: cast_nullable_to_non_nullable
as String,areasOfInfluence: null == areasOfInfluence ? _self.areasOfInfluence : areasOfInfluence // ignore: cast_nullable_to_non_nullable
as String,leader: null == leader ? _self.leader : leader // ignore: cast_nullable_to_non_nullable
as Character,officeStyle: null == officeStyle ? _self.officeStyle : officeStyle // ignore: cast_nullable_to_non_nullable
as String,supportBase: null == supportBase ? _self.supportBase : supportBase // ignore: cast_nullable_to_non_nullable
as List<String>,influenceLevel: null == influenceLevel ? _self.influenceLevel : influenceLevel // ignore: cast_nullable_to_non_nullable
as String,financialStrength: null == financialStrength ? _self.financialStrength : financialStrength // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of LobbyingGroup
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CharacterCopyWith<$Res> get leader {
  
  return $CharacterCopyWith<$Res>(_self.leader, (value) {
    return _then(_self.copyWith(leader: value));
  });
}
}


/// Adds pattern-matching-related methods to [LobbyingGroup].
extension LobbyingGroupPatterns on LobbyingGroup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LobbyingGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LobbyingGroup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LobbyingGroup value)  $default,){
final _that = this;
switch (_that) {
case _LobbyingGroup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LobbyingGroup value)?  $default,){
final _that = this;
switch (_that) {
case _LobbyingGroup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @StringConverter()  String agenda, @StringConverter()  String areasOfInfluence,  Character leader,  String officeStyle, @StringListConverter()  List<String> supportBase,  String influenceLevel,  String financialStrength)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LobbyingGroup() when $default != null:
return $default(_that.id,_that.name,_that.agenda,_that.areasOfInfluence,_that.leader,_that.officeStyle,_that.supportBase,_that.influenceLevel,_that.financialStrength);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @StringConverter()  String agenda, @StringConverter()  String areasOfInfluence,  Character leader,  String officeStyle, @StringListConverter()  List<String> supportBase,  String influenceLevel,  String financialStrength)  $default,) {final _that = this;
switch (_that) {
case _LobbyingGroup():
return $default(_that.id,_that.name,_that.agenda,_that.areasOfInfluence,_that.leader,_that.officeStyle,_that.supportBase,_that.influenceLevel,_that.financialStrength);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @StringConverter()  String agenda, @StringConverter()  String areasOfInfluence,  Character leader,  String officeStyle, @StringListConverter()  List<String> supportBase,  String influenceLevel,  String financialStrength)?  $default,) {final _that = this;
switch (_that) {
case _LobbyingGroup() when $default != null:
return $default(_that.id,_that.name,_that.agenda,_that.areasOfInfluence,_that.leader,_that.officeStyle,_that.supportBase,_that.influenceLevel,_that.financialStrength);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LobbyingGroup implements LobbyingGroup {
  const _LobbyingGroup({required this.id, required this.name, @StringConverter() required this.agenda, @StringConverter() required this.areasOfInfluence, required this.leader, required this.officeStyle, @StringListConverter() required  List<String> supportBase, required this.influenceLevel, required this.financialStrength}): _supportBase = supportBase;
  factory _LobbyingGroup.fromJson(Map<String, dynamic> json) => _$LobbyingGroupFromJson(json);

@override final  String id;
@override final  String name;
@override@StringConverter() final  String agenda;
@override@StringConverter() final  String areasOfInfluence;
@override final  Character leader;
@override final  String officeStyle;
 final  List<String> _supportBase;
@override@StringListConverter() List<String> get supportBase {
  if (_supportBase is EqualUnmodifiableListView) return _supportBase;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_supportBase);
}

@override final  String influenceLevel;
@override final  String financialStrength;

/// Create a copy of LobbyingGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LobbyingGroupCopyWith<_LobbyingGroup> get copyWith => __$LobbyingGroupCopyWithImpl<_LobbyingGroup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LobbyingGroupToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LobbyingGroup&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.agenda, agenda) || other.agenda == agenda)&&(identical(other.areasOfInfluence, areasOfInfluence) || other.areasOfInfluence == areasOfInfluence)&&(identical(other.leader, leader) || other.leader == leader)&&(identical(other.officeStyle, officeStyle) || other.officeStyle == officeStyle)&&const DeepCollectionEquality().equals(other.supportBase, _supportBase)&&(identical(other.influenceLevel, influenceLevel) || other.influenceLevel == influenceLevel)&&(identical(other.financialStrength, financialStrength) || other.financialStrength == financialStrength));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,agenda,areasOfInfluence,leader,officeStyle,const DeepCollectionEquality().hash(_supportBase),influenceLevel,financialStrength);
}

@override
String toString() {
    return 'LobbyingGroup(id: $id, name: $name, agenda: $agenda, areasOfInfluence: $areasOfInfluence, leader: $leader, officeStyle: $officeStyle, supportBase: $supportBase, influenceLevel: $influenceLevel, financialStrength: $financialStrength)';
}


}

/// @nodoc
abstract mixin class _$LobbyingGroupCopyWith<$Res> implements $LobbyingGroupCopyWith<$Res> {
  factory _$LobbyingGroupCopyWith(_LobbyingGroup value, $Res Function(_LobbyingGroup) _then) = __$LobbyingGroupCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@StringConverter() String agenda,@StringConverter() String areasOfInfluence, Character leader, String officeStyle,@StringListConverter() List<String> supportBase, String influenceLevel, String financialStrength
});


@override $CharacterCopyWith<$Res> get leader;

}
/// @nodoc
class __$LobbyingGroupCopyWithImpl<$Res>
    implements _$LobbyingGroupCopyWith<$Res> {
  __$LobbyingGroupCopyWithImpl(this._self, this._then);

  final _LobbyingGroup _self;
  final $Res Function(_LobbyingGroup) _then;

/// Create a copy of LobbyingGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? agenda = null,Object? areasOfInfluence = null,Object? leader = null,Object? officeStyle = null,Object? supportBase = null,Object? influenceLevel = null,Object? financialStrength = null,}) {
  return _then(_LobbyingGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,agenda: null == agenda ? _self.agenda : agenda // ignore: cast_nullable_to_non_nullable
as String,areasOfInfluence: null == areasOfInfluence ? _self.areasOfInfluence : areasOfInfluence // ignore: cast_nullable_to_non_nullable
as String,leader: null == leader ? _self.leader : leader // ignore: cast_nullable_to_non_nullable
as Character,officeStyle: null == officeStyle ? _self.officeStyle : officeStyle // ignore: cast_nullable_to_non_nullable
as String,supportBase: null == supportBase ? _self._supportBase : supportBase // ignore: cast_nullable_to_non_nullable
as List<String>,influenceLevel: null == influenceLevel ? _self.influenceLevel : influenceLevel // ignore: cast_nullable_to_non_nullable
as String,financialStrength: null == financialStrength ? _self.financialStrength : financialStrength // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of LobbyingGroup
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
