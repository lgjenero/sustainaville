// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserData {

 String get countryCode; int get finishedLevel; List<String> get achievements; bool get introShown; Set<OnboardingTooltip> get onboardingTooltipsShown; String get flag;
/// Create a copy of UserData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserDataCopyWith<UserData> get copyWith => _$UserDataCopyWithImpl<UserData>(this as UserData, _$identity);

  /// Serializes this UserData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserData&&(identical(other.countryCode, _this.countryCode) || other.countryCode == _this.countryCode)&&(identical(other.finishedLevel, _this.finishedLevel) || other.finishedLevel == _this.finishedLevel)&&const DeepCollectionEquality().equals(other.achievements, _this.achievements)&&(identical(other.introShown, _this.introShown) || other.introShown == _this.introShown)&&const DeepCollectionEquality().equals(other.onboardingTooltipsShown, _this.onboardingTooltipsShown)&&(identical(other.flag, _this.flag) || other.flag == _this.flag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserData;
  return Object.hash(runtimeType,_this.countryCode,_this.finishedLevel,const DeepCollectionEquality().hash(_this.achievements),_this.introShown,const DeepCollectionEquality().hash(_this.onboardingTooltipsShown),_this.flag);
}

@override
String toString() {
  final _this = this as UserData;
  return 'UserData(countryCode: ${_this.countryCode}, finishedLevel: ${_this.finishedLevel}, achievements: ${_this.achievements}, introShown: ${_this.introShown}, onboardingTooltipsShown: ${_this.onboardingTooltipsShown}, flag: ${_this.flag})';
}


}

/// @nodoc
abstract mixin class $UserDataCopyWith<$Res>  {
  factory $UserDataCopyWith(UserData value, $Res Function(UserData) _then) = _$UserDataCopyWithImpl;
@useResult
$Res call({
 String countryCode, int finishedLevel, List<String> achievements, bool introShown, Set<OnboardingTooltip> onboardingTooltipsShown, String flag
});




}
/// @nodoc
class _$UserDataCopyWithImpl<$Res>
    implements $UserDataCopyWith<$Res> {
  _$UserDataCopyWithImpl(this._self, this._then);

  final UserData _self;
  final $Res Function(UserData) _then;

/// Create a copy of UserData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? countryCode = null,Object? finishedLevel = null,Object? achievements = null,Object? introShown = null,Object? onboardingTooltipsShown = null,Object? flag = null,}) {
  return _then(UserData(
countryCode: null == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String,finishedLevel: null == finishedLevel ? _self.finishedLevel : finishedLevel // ignore: cast_nullable_to_non_nullable
as int,achievements: null == achievements ? _self.achievements : achievements // ignore: cast_nullable_to_non_nullable
as List<String>,introShown: null == introShown ? _self.introShown : introShown // ignore: cast_nullable_to_non_nullable
as bool,onboardingTooltipsShown: null == onboardingTooltipsShown ? _self.onboardingTooltipsShown : onboardingTooltipsShown // ignore: cast_nullable_to_non_nullable
as Set<OnboardingTooltip>,flag: null == flag ? _self.flag : flag // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UserData].
extension UserDataPatterns on UserData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserData value)  $default,){
final _that = this;
switch (_that) {
case _UserData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserData value)?  $default,){
final _that = this;
switch (_that) {
case _UserData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String countryCode,  int finishedLevel,  List<String> achievements,  bool introShown,  Set<OnboardingTooltip> onboardingTooltipsShown,  String flag)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserData() when $default != null:
return $default(_that.countryCode,_that.finishedLevel,_that.achievements,_that.introShown,_that.onboardingTooltipsShown,_that.flag);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String countryCode,  int finishedLevel,  List<String> achievements,  bool introShown,  Set<OnboardingTooltip> onboardingTooltipsShown,  String flag)  $default,) {final _that = this;
switch (_that) {
case _UserData():
return $default(_that.countryCode,_that.finishedLevel,_that.achievements,_that.introShown,_that.onboardingTooltipsShown,_that.flag);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String countryCode,  int finishedLevel,  List<String> achievements,  bool introShown,  Set<OnboardingTooltip> onboardingTooltipsShown,  String flag)?  $default,) {final _that = this;
switch (_that) {
case _UserData() when $default != null:
return $default(_that.countryCode,_that.finishedLevel,_that.achievements,_that.introShown,_that.onboardingTooltipsShown,_that.flag);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserData implements UserData {
  const _UserData({this.countryCode = 'UN', this.finishedLevel = 0,  List<String> achievements = const [], this.introShown = false,  Set<OnboardingTooltip> onboardingTooltipsShown = const {}, this.flag = 'UN'}): _achievements = achievements,_onboardingTooltipsShown = onboardingTooltipsShown;
  factory _UserData.fromJson(Map<String, dynamic> json) => _$UserDataFromJson(json);

@override@JsonKey() final  String countryCode;
@override@JsonKey() final  int finishedLevel;
 final  List<String> _achievements;
@override@JsonKey() List<String> get achievements {
  if (_achievements is EqualUnmodifiableListView) return _achievements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_achievements);
}

@override@JsonKey() final  bool introShown;
 final  Set<OnboardingTooltip> _onboardingTooltipsShown;
@override@JsonKey() Set<OnboardingTooltip> get onboardingTooltipsShown {
  if (_onboardingTooltipsShown is EqualUnmodifiableSetView) return _onboardingTooltipsShown;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_onboardingTooltipsShown);
}

@override@JsonKey() final  String flag;

/// Create a copy of UserData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserDataCopyWith<_UserData> get copyWith => __$UserDataCopyWithImpl<_UserData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserData&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode)&&(identical(other.finishedLevel, finishedLevel) || other.finishedLevel == finishedLevel)&&const DeepCollectionEquality().equals(other.achievements, _achievements)&&(identical(other.introShown, introShown) || other.introShown == introShown)&&const DeepCollectionEquality().equals(other.onboardingTooltipsShown, _onboardingTooltipsShown)&&(identical(other.flag, flag) || other.flag == flag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,countryCode,finishedLevel,const DeepCollectionEquality().hash(_achievements),introShown,const DeepCollectionEquality().hash(_onboardingTooltipsShown),flag);
}

@override
String toString() {
    return 'UserData(countryCode: $countryCode, finishedLevel: $finishedLevel, achievements: $achievements, introShown: $introShown, onboardingTooltipsShown: $onboardingTooltipsShown, flag: $flag)';
}


}

/// @nodoc
abstract mixin class _$UserDataCopyWith<$Res> implements $UserDataCopyWith<$Res> {
  factory _$UserDataCopyWith(_UserData value, $Res Function(_UserData) _then) = __$UserDataCopyWithImpl;
@override @useResult
$Res call({
 String countryCode, int finishedLevel, List<String> achievements, bool introShown, Set<OnboardingTooltip> onboardingTooltipsShown, String flag
});




}
/// @nodoc
class __$UserDataCopyWithImpl<$Res>
    implements _$UserDataCopyWith<$Res> {
  __$UserDataCopyWithImpl(this._self, this._then);

  final _UserData _self;
  final $Res Function(_UserData) _then;

/// Create a copy of UserData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? countryCode = null,Object? finishedLevel = null,Object? achievements = null,Object? introShown = null,Object? onboardingTooltipsShown = null,Object? flag = null,}) {
  return _then(_UserData(
countryCode: null == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String,finishedLevel: null == finishedLevel ? _self.finishedLevel : finishedLevel // ignore: cast_nullable_to_non_nullable
as int,achievements: null == achievements ? _self._achievements : achievements // ignore: cast_nullable_to_non_nullable
as List<String>,introShown: null == introShown ? _self.introShown : introShown // ignore: cast_nullable_to_non_nullable
as bool,onboardingTooltipsShown: null == onboardingTooltipsShown ? _self._onboardingTooltipsShown : onboardingTooltipsShown // ignore: cast_nullable_to_non_nullable
as Set<OnboardingTooltip>,flag: null == flag ? _self.flag : flag // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
