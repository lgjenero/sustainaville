// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'representative.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Representative {

 String get id; String get name; ChararcterDesign get design; String get partyId; String get constituencyId;@StringListConverter() List<String> get lobbyingGroupIds;@StringListConverter() List<String> get supportBase;@StringListConverter() List<String> get ideals; String get goals; String get previousOccupation; String get education; String get personalBackground;@StringListConverter() List<String> get personalityTraits;@StringListConverter() List<String> get strengths;@StringListConverter() List<String> get weaknesses;
/// Create a copy of Representative
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RepresentativeCopyWith<Representative> get copyWith => _$RepresentativeCopyWithImpl<Representative>(this as Representative, _$identity);

  /// Serializes this Representative to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Representative;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Representative&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.design, _this.design) || other.design == _this.design)&&(identical(other.partyId, _this.partyId) || other.partyId == _this.partyId)&&(identical(other.constituencyId, _this.constituencyId) || other.constituencyId == _this.constituencyId)&&const DeepCollectionEquality().equals(other.lobbyingGroupIds, _this.lobbyingGroupIds)&&const DeepCollectionEquality().equals(other.supportBase, _this.supportBase)&&const DeepCollectionEquality().equals(other.ideals, _this.ideals)&&(identical(other.goals, _this.goals) || other.goals == _this.goals)&&(identical(other.previousOccupation, _this.previousOccupation) || other.previousOccupation == _this.previousOccupation)&&(identical(other.education, _this.education) || other.education == _this.education)&&(identical(other.personalBackground, _this.personalBackground) || other.personalBackground == _this.personalBackground)&&const DeepCollectionEquality().equals(other.personalityTraits, _this.personalityTraits)&&const DeepCollectionEquality().equals(other.strengths, _this.strengths)&&const DeepCollectionEquality().equals(other.weaknesses, _this.weaknesses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Representative;
  return Object.hash(runtimeType,_this.id,_this.name,_this.design,_this.partyId,_this.constituencyId,const DeepCollectionEquality().hash(_this.lobbyingGroupIds),const DeepCollectionEquality().hash(_this.supportBase),const DeepCollectionEquality().hash(_this.ideals),_this.goals,_this.previousOccupation,_this.education,_this.personalBackground,const DeepCollectionEquality().hash(_this.personalityTraits),const DeepCollectionEquality().hash(_this.strengths),const DeepCollectionEquality().hash(_this.weaknesses));
}

@override
String toString() {
  final _this = this as Representative;
  return 'Representative(id: ${_this.id}, name: ${_this.name}, design: ${_this.design}, partyId: ${_this.partyId}, constituencyId: ${_this.constituencyId}, lobbyingGroupIds: ${_this.lobbyingGroupIds}, supportBase: ${_this.supportBase}, ideals: ${_this.ideals}, goals: ${_this.goals}, previousOccupation: ${_this.previousOccupation}, education: ${_this.education}, personalBackground: ${_this.personalBackground}, personalityTraits: ${_this.personalityTraits}, strengths: ${_this.strengths}, weaknesses: ${_this.weaknesses})';
}


}

/// @nodoc
abstract mixin class $RepresentativeCopyWith<$Res>  {
  factory $RepresentativeCopyWith(Representative value, $Res Function(Representative) _then) = _$RepresentativeCopyWithImpl;
@useResult
$Res call({
 String id, String name, ChararcterDesign design, String partyId, String constituencyId,@StringListConverter() List<String> lobbyingGroupIds,@StringListConverter() List<String> supportBase,@StringListConverter() List<String> ideals, String goals, String previousOccupation, String education, String personalBackground,@StringListConverter() List<String> personalityTraits,@StringListConverter() List<String> strengths,@StringListConverter() List<String> weaknesses
});


$ChararcterDesignCopyWith<$Res> get design;

}
/// @nodoc
class _$RepresentativeCopyWithImpl<$Res>
    implements $RepresentativeCopyWith<$Res> {
  _$RepresentativeCopyWithImpl(this._self, this._then);

  final Representative _self;
  final $Res Function(Representative) _then;

/// Create a copy of Representative
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? design = null,Object? partyId = null,Object? constituencyId = null,Object? lobbyingGroupIds = null,Object? supportBase = null,Object? ideals = null,Object? goals = null,Object? previousOccupation = null,Object? education = null,Object? personalBackground = null,Object? personalityTraits = null,Object? strengths = null,Object? weaknesses = null,}) {
  return _then(Representative(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,design: null == design ? _self.design : design // ignore: cast_nullable_to_non_nullable
as ChararcterDesign,partyId: null == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String,constituencyId: null == constituencyId ? _self.constituencyId : constituencyId // ignore: cast_nullable_to_non_nullable
as String,lobbyingGroupIds: null == lobbyingGroupIds ? _self.lobbyingGroupIds : lobbyingGroupIds // ignore: cast_nullable_to_non_nullable
as List<String>,supportBase: null == supportBase ? _self.supportBase : supportBase // ignore: cast_nullable_to_non_nullable
as List<String>,ideals: null == ideals ? _self.ideals : ideals // ignore: cast_nullable_to_non_nullable
as List<String>,goals: null == goals ? _self.goals : goals // ignore: cast_nullable_to_non_nullable
as String,previousOccupation: null == previousOccupation ? _self.previousOccupation : previousOccupation // ignore: cast_nullable_to_non_nullable
as String,education: null == education ? _self.education : education // ignore: cast_nullable_to_non_nullable
as String,personalBackground: null == personalBackground ? _self.personalBackground : personalBackground // ignore: cast_nullable_to_non_nullable
as String,personalityTraits: null == personalityTraits ? _self.personalityTraits : personalityTraits // ignore: cast_nullable_to_non_nullable
as List<String>,strengths: null == strengths ? _self.strengths : strengths // ignore: cast_nullable_to_non_nullable
as List<String>,weaknesses: null == weaknesses ? _self.weaknesses : weaknesses // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of Representative
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChararcterDesignCopyWith<$Res> get design {
  
  return $ChararcterDesignCopyWith<$Res>(_self.design, (value) {
    return _then(_self.copyWith(design: value));
  });
}
}


/// Adds pattern-matching-related methods to [Representative].
extension RepresentativePatterns on Representative {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Representative value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Representative() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Representative value)  $default,){
final _that = this;
switch (_that) {
case _Representative():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Representative value)?  $default,){
final _that = this;
switch (_that) {
case _Representative() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  ChararcterDesign design,  String partyId,  String constituencyId, @StringListConverter()  List<String> lobbyingGroupIds, @StringListConverter()  List<String> supportBase, @StringListConverter()  List<String> ideals,  String goals,  String previousOccupation,  String education,  String personalBackground, @StringListConverter()  List<String> personalityTraits, @StringListConverter()  List<String> strengths, @StringListConverter()  List<String> weaknesses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Representative() when $default != null:
return $default(_that.id,_that.name,_that.design,_that.partyId,_that.constituencyId,_that.lobbyingGroupIds,_that.supportBase,_that.ideals,_that.goals,_that.previousOccupation,_that.education,_that.personalBackground,_that.personalityTraits,_that.strengths,_that.weaknesses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  ChararcterDesign design,  String partyId,  String constituencyId, @StringListConverter()  List<String> lobbyingGroupIds, @StringListConverter()  List<String> supportBase, @StringListConverter()  List<String> ideals,  String goals,  String previousOccupation,  String education,  String personalBackground, @StringListConverter()  List<String> personalityTraits, @StringListConverter()  List<String> strengths, @StringListConverter()  List<String> weaknesses)  $default,) {final _that = this;
switch (_that) {
case _Representative():
return $default(_that.id,_that.name,_that.design,_that.partyId,_that.constituencyId,_that.lobbyingGroupIds,_that.supportBase,_that.ideals,_that.goals,_that.previousOccupation,_that.education,_that.personalBackground,_that.personalityTraits,_that.strengths,_that.weaknesses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  ChararcterDesign design,  String partyId,  String constituencyId, @StringListConverter()  List<String> lobbyingGroupIds, @StringListConverter()  List<String> supportBase, @StringListConverter()  List<String> ideals,  String goals,  String previousOccupation,  String education,  String personalBackground, @StringListConverter()  List<String> personalityTraits, @StringListConverter()  List<String> strengths, @StringListConverter()  List<String> weaknesses)?  $default,) {final _that = this;
switch (_that) {
case _Representative() when $default != null:
return $default(_that.id,_that.name,_that.design,_that.partyId,_that.constituencyId,_that.lobbyingGroupIds,_that.supportBase,_that.ideals,_that.goals,_that.previousOccupation,_that.education,_that.personalBackground,_that.personalityTraits,_that.strengths,_that.weaknesses);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Representative implements Representative {
  const _Representative({required this.id, required this.name, required this.design, required this.partyId, required this.constituencyId, @StringListConverter() required  List<String> lobbyingGroupIds, @StringListConverter() required  List<String> supportBase, @StringListConverter() required  List<String> ideals, required this.goals, required this.previousOccupation, required this.education, required this.personalBackground, @StringListConverter() required  List<String> personalityTraits, @StringListConverter() required  List<String> strengths, @StringListConverter() required  List<String> weaknesses}): _lobbyingGroupIds = lobbyingGroupIds,_supportBase = supportBase,_ideals = ideals,_personalityTraits = personalityTraits,_strengths = strengths,_weaknesses = weaknesses;
  factory _Representative.fromJson(Map<String, dynamic> json) => _$RepresentativeFromJson(json);

@override final  String id;
@override final  String name;
@override final  ChararcterDesign design;
@override final  String partyId;
@override final  String constituencyId;
 final  List<String> _lobbyingGroupIds;
@override@StringListConverter() List<String> get lobbyingGroupIds {
  if (_lobbyingGroupIds is EqualUnmodifiableListView) return _lobbyingGroupIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lobbyingGroupIds);
}

 final  List<String> _supportBase;
@override@StringListConverter() List<String> get supportBase {
  if (_supportBase is EqualUnmodifiableListView) return _supportBase;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_supportBase);
}

 final  List<String> _ideals;
@override@StringListConverter() List<String> get ideals {
  if (_ideals is EqualUnmodifiableListView) return _ideals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ideals);
}

@override final  String goals;
@override final  String previousOccupation;
@override final  String education;
@override final  String personalBackground;
 final  List<String> _personalityTraits;
@override@StringListConverter() List<String> get personalityTraits {
  if (_personalityTraits is EqualUnmodifiableListView) return _personalityTraits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_personalityTraits);
}

 final  List<String> _strengths;
@override@StringListConverter() List<String> get strengths {
  if (_strengths is EqualUnmodifiableListView) return _strengths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_strengths);
}

 final  List<String> _weaknesses;
@override@StringListConverter() List<String> get weaknesses {
  if (_weaknesses is EqualUnmodifiableListView) return _weaknesses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weaknesses);
}


/// Create a copy of Representative
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RepresentativeCopyWith<_Representative> get copyWith => __$RepresentativeCopyWithImpl<_Representative>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RepresentativeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Representative&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.design, design) || other.design == design)&&(identical(other.partyId, partyId) || other.partyId == partyId)&&(identical(other.constituencyId, constituencyId) || other.constituencyId == constituencyId)&&const DeepCollectionEquality().equals(other.lobbyingGroupIds, _lobbyingGroupIds)&&const DeepCollectionEquality().equals(other.supportBase, _supportBase)&&const DeepCollectionEquality().equals(other.ideals, _ideals)&&(identical(other.goals, goals) || other.goals == goals)&&(identical(other.previousOccupation, previousOccupation) || other.previousOccupation == previousOccupation)&&(identical(other.education, education) || other.education == education)&&(identical(other.personalBackground, personalBackground) || other.personalBackground == personalBackground)&&const DeepCollectionEquality().equals(other.personalityTraits, _personalityTraits)&&const DeepCollectionEquality().equals(other.strengths, _strengths)&&const DeepCollectionEquality().equals(other.weaknesses, _weaknesses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,design,partyId,constituencyId,const DeepCollectionEquality().hash(_lobbyingGroupIds),const DeepCollectionEquality().hash(_supportBase),const DeepCollectionEquality().hash(_ideals),goals,previousOccupation,education,personalBackground,const DeepCollectionEquality().hash(_personalityTraits),const DeepCollectionEquality().hash(_strengths),const DeepCollectionEquality().hash(_weaknesses));
}

@override
String toString() {
    return 'Representative(id: $id, name: $name, design: $design, partyId: $partyId, constituencyId: $constituencyId, lobbyingGroupIds: $lobbyingGroupIds, supportBase: $supportBase, ideals: $ideals, goals: $goals, previousOccupation: $previousOccupation, education: $education, personalBackground: $personalBackground, personalityTraits: $personalityTraits, strengths: $strengths, weaknesses: $weaknesses)';
}


}

/// @nodoc
abstract mixin class _$RepresentativeCopyWith<$Res> implements $RepresentativeCopyWith<$Res> {
  factory _$RepresentativeCopyWith(_Representative value, $Res Function(_Representative) _then) = __$RepresentativeCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, ChararcterDesign design, String partyId, String constituencyId,@StringListConverter() List<String> lobbyingGroupIds,@StringListConverter() List<String> supportBase,@StringListConverter() List<String> ideals, String goals, String previousOccupation, String education, String personalBackground,@StringListConverter() List<String> personalityTraits,@StringListConverter() List<String> strengths,@StringListConverter() List<String> weaknesses
});


@override $ChararcterDesignCopyWith<$Res> get design;

}
/// @nodoc
class __$RepresentativeCopyWithImpl<$Res>
    implements _$RepresentativeCopyWith<$Res> {
  __$RepresentativeCopyWithImpl(this._self, this._then);

  final _Representative _self;
  final $Res Function(_Representative) _then;

/// Create a copy of Representative
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? design = null,Object? partyId = null,Object? constituencyId = null,Object? lobbyingGroupIds = null,Object? supportBase = null,Object? ideals = null,Object? goals = null,Object? previousOccupation = null,Object? education = null,Object? personalBackground = null,Object? personalityTraits = null,Object? strengths = null,Object? weaknesses = null,}) {
  return _then(_Representative(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,design: null == design ? _self.design : design // ignore: cast_nullable_to_non_nullable
as ChararcterDesign,partyId: null == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String,constituencyId: null == constituencyId ? _self.constituencyId : constituencyId // ignore: cast_nullable_to_non_nullable
as String,lobbyingGroupIds: null == lobbyingGroupIds ? _self._lobbyingGroupIds : lobbyingGroupIds // ignore: cast_nullable_to_non_nullable
as List<String>,supportBase: null == supportBase ? _self._supportBase : supportBase // ignore: cast_nullable_to_non_nullable
as List<String>,ideals: null == ideals ? _self._ideals : ideals // ignore: cast_nullable_to_non_nullable
as List<String>,goals: null == goals ? _self.goals : goals // ignore: cast_nullable_to_non_nullable
as String,previousOccupation: null == previousOccupation ? _self.previousOccupation : previousOccupation // ignore: cast_nullable_to_non_nullable
as String,education: null == education ? _self.education : education // ignore: cast_nullable_to_non_nullable
as String,personalBackground: null == personalBackground ? _self.personalBackground : personalBackground // ignore: cast_nullable_to_non_nullable
as String,personalityTraits: null == personalityTraits ? _self._personalityTraits : personalityTraits // ignore: cast_nullable_to_non_nullable
as List<String>,strengths: null == strengths ? _self._strengths : strengths // ignore: cast_nullable_to_non_nullable
as List<String>,weaknesses: null == weaknesses ? _self._weaknesses : weaknesses // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of Representative
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChararcterDesignCopyWith<$Res> get design {
  
  return $ChararcterDesignCopyWith<$Res>(_self.design, (value) {
    return _then(_self.copyWith(design: value));
  });
}
}

// dart format on
