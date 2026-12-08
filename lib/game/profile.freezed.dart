// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Profile {

 int get schemaVersion; Set<String> get codexUnlocked; Set<String> get endingsReached; int get careersPlayed;/// Characters speak their lines aloud. Off, the voice is never loaded.
 bool get voicesOn;/// The player may hold the mic to talk in meetings. Off, the recogniser
/// is never loaded and the mic is never opened.
 bool get micOn;/// The player refused the microphone: the mic stays hidden, across
/// launches, until the mic is turned on again in settings.
 bool get micDenied;/// Set while the model installs and loads, cleared when it is ready or
/// fails cleanly. Found set at launch, the last load crashed the app:
/// that session plays without the model (and clears it, so the next
/// launch tries once more).
 bool get modelLoadInProgress;/// Systems (`introSystems`) whose chief-of-staff intro card the player
/// has seen: each card shows once, ever; a reminder line after that.
 Set<String> get seenIntros;
/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileCopyWith<Profile> get copyWith => _$ProfileCopyWithImpl<Profile>(this as Profile, _$identity);

  /// Serializes this Profile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Profile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Profile&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion)&&const DeepCollectionEquality().equals(other.codexUnlocked, _this.codexUnlocked)&&const DeepCollectionEquality().equals(other.endingsReached, _this.endingsReached)&&(identical(other.careersPlayed, _this.careersPlayed) || other.careersPlayed == _this.careersPlayed)&&(identical(other.voicesOn, _this.voicesOn) || other.voicesOn == _this.voicesOn)&&(identical(other.micOn, _this.micOn) || other.micOn == _this.micOn)&&(identical(other.micDenied, _this.micDenied) || other.micDenied == _this.micDenied)&&(identical(other.modelLoadInProgress, _this.modelLoadInProgress) || other.modelLoadInProgress == _this.modelLoadInProgress)&&const DeepCollectionEquality().equals(other.seenIntros, _this.seenIntros));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Profile;
  return Object.hash(runtimeType,_this.schemaVersion,const DeepCollectionEquality().hash(_this.codexUnlocked),const DeepCollectionEquality().hash(_this.endingsReached),_this.careersPlayed,_this.voicesOn,_this.micOn,_this.micDenied,_this.modelLoadInProgress,const DeepCollectionEquality().hash(_this.seenIntros));
}

@override
String toString() {
  final _this = this as Profile;
  return 'Profile(schemaVersion: ${_this.schemaVersion}, codexUnlocked: ${_this.codexUnlocked}, endingsReached: ${_this.endingsReached}, careersPlayed: ${_this.careersPlayed}, voicesOn: ${_this.voicesOn}, micOn: ${_this.micOn}, micDenied: ${_this.micDenied}, modelLoadInProgress: ${_this.modelLoadInProgress}, seenIntros: ${_this.seenIntros})';
}


}

/// @nodoc
abstract mixin class $ProfileCopyWith<$Res>  {
  factory $ProfileCopyWith(Profile value, $Res Function(Profile) _then) = _$ProfileCopyWithImpl;
@useResult
$Res call({
 int schemaVersion, Set<String> codexUnlocked, Set<String> endingsReached, int careersPlayed, bool voicesOn, bool micOn, bool micDenied, bool modelLoadInProgress, Set<String> seenIntros
});




}
/// @nodoc
class _$ProfileCopyWithImpl<$Res>
    implements $ProfileCopyWith<$Res> {
  _$ProfileCopyWithImpl(this._self, this._then);

  final Profile _self;
  final $Res Function(Profile) _then;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? codexUnlocked = null,Object? endingsReached = null,Object? careersPlayed = null,Object? voicesOn = null,Object? micOn = null,Object? micDenied = null,Object? modelLoadInProgress = null,Object? seenIntros = null,}) {
  return _then(Profile(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,codexUnlocked: null == codexUnlocked ? _self.codexUnlocked : codexUnlocked // ignore: cast_nullable_to_non_nullable
as Set<String>,endingsReached: null == endingsReached ? _self.endingsReached : endingsReached // ignore: cast_nullable_to_non_nullable
as Set<String>,careersPlayed: null == careersPlayed ? _self.careersPlayed : careersPlayed // ignore: cast_nullable_to_non_nullable
as int,voicesOn: null == voicesOn ? _self.voicesOn : voicesOn // ignore: cast_nullable_to_non_nullable
as bool,micOn: null == micOn ? _self.micOn : micOn // ignore: cast_nullable_to_non_nullable
as bool,micDenied: null == micDenied ? _self.micDenied : micDenied // ignore: cast_nullable_to_non_nullable
as bool,modelLoadInProgress: null == modelLoadInProgress ? _self.modelLoadInProgress : modelLoadInProgress // ignore: cast_nullable_to_non_nullable
as bool,seenIntros: null == seenIntros ? _self.seenIntros : seenIntros // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Profile].
extension ProfilePatterns on Profile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Profile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Profile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Profile value)  $default,){
final _that = this;
switch (_that) {
case _Profile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Profile value)?  $default,){
final _that = this;
switch (_that) {
case _Profile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int schemaVersion,  Set<String> codexUnlocked,  Set<String> endingsReached,  int careersPlayed,  bool voicesOn,  bool micOn,  bool micDenied,  bool modelLoadInProgress,  Set<String> seenIntros)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Profile() when $default != null:
return $default(_that.schemaVersion,_that.codexUnlocked,_that.endingsReached,_that.careersPlayed,_that.voicesOn,_that.micOn,_that.micDenied,_that.modelLoadInProgress,_that.seenIntros);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int schemaVersion,  Set<String> codexUnlocked,  Set<String> endingsReached,  int careersPlayed,  bool voicesOn,  bool micOn,  bool micDenied,  bool modelLoadInProgress,  Set<String> seenIntros)  $default,) {final _that = this;
switch (_that) {
case _Profile():
return $default(_that.schemaVersion,_that.codexUnlocked,_that.endingsReached,_that.careersPlayed,_that.voicesOn,_that.micOn,_that.micDenied,_that.modelLoadInProgress,_that.seenIntros);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int schemaVersion,  Set<String> codexUnlocked,  Set<String> endingsReached,  int careersPlayed,  bool voicesOn,  bool micOn,  bool micDenied,  bool modelLoadInProgress,  Set<String> seenIntros)?  $default,) {final _that = this;
switch (_that) {
case _Profile() when $default != null:
return $default(_that.schemaVersion,_that.codexUnlocked,_that.endingsReached,_that.careersPlayed,_that.voicesOn,_that.micOn,_that.micDenied,_that.modelLoadInProgress,_that.seenIntros);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Profile implements Profile {
  const _Profile({this.schemaVersion = 1,  Set<String> codexUnlocked = const {},  Set<String> endingsReached = const {}, this.careersPlayed = 0, this.voicesOn = true, this.micOn = true, this.micDenied = false, this.modelLoadInProgress = false,  Set<String> seenIntros = const {}}): _codexUnlocked = codexUnlocked,_endingsReached = endingsReached,_seenIntros = seenIntros;
  factory _Profile.fromJson(Map<String, dynamic> json) => _$ProfileFromJson(json);

@override@JsonKey() final  int schemaVersion;
 final  Set<String> _codexUnlocked;
@override@JsonKey() Set<String> get codexUnlocked {
  if (_codexUnlocked is EqualUnmodifiableSetView) return _codexUnlocked;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_codexUnlocked);
}

 final  Set<String> _endingsReached;
@override@JsonKey() Set<String> get endingsReached {
  if (_endingsReached is EqualUnmodifiableSetView) return _endingsReached;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_endingsReached);
}

@override@JsonKey() final  int careersPlayed;
/// Characters speak their lines aloud. Off, the voice is never loaded.
@override@JsonKey() final  bool voicesOn;
/// The player may hold the mic to talk in meetings. Off, the recogniser
/// is never loaded and the mic is never opened.
@override@JsonKey() final  bool micOn;
/// The player refused the microphone: the mic stays hidden, across
/// launches, until the mic is turned on again in settings.
@override@JsonKey() final  bool micDenied;
/// Set while the model installs and loads, cleared when it is ready or
/// fails cleanly. Found set at launch, the last load crashed the app:
/// that session plays without the model (and clears it, so the next
/// launch tries once more).
@override@JsonKey() final  bool modelLoadInProgress;
/// Systems (`introSystems`) whose chief-of-staff intro card the player
/// has seen: each card shows once, ever; a reminder line after that.
 final  Set<String> _seenIntros;
/// Systems (`introSystems`) whose chief-of-staff intro card the player
/// has seen: each card shows once, ever; a reminder line after that.
@override@JsonKey() Set<String> get seenIntros {
  if (_seenIntros is EqualUnmodifiableSetView) return _seenIntros;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_seenIntros);
}


/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileCopyWith<_Profile> get copyWith => __$ProfileCopyWithImpl<_Profile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Profile&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&const DeepCollectionEquality().equals(other.codexUnlocked, _codexUnlocked)&&const DeepCollectionEquality().equals(other.endingsReached, _endingsReached)&&(identical(other.careersPlayed, careersPlayed) || other.careersPlayed == careersPlayed)&&(identical(other.voicesOn, voicesOn) || other.voicesOn == voicesOn)&&(identical(other.micOn, micOn) || other.micOn == micOn)&&(identical(other.micDenied, micDenied) || other.micDenied == micDenied)&&(identical(other.modelLoadInProgress, modelLoadInProgress) || other.modelLoadInProgress == modelLoadInProgress)&&const DeepCollectionEquality().equals(other.seenIntros, _seenIntros));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schemaVersion,const DeepCollectionEquality().hash(_codexUnlocked),const DeepCollectionEquality().hash(_endingsReached),careersPlayed,voicesOn,micOn,micDenied,modelLoadInProgress,const DeepCollectionEquality().hash(_seenIntros));
}

@override
String toString() {
    return 'Profile(schemaVersion: $schemaVersion, codexUnlocked: $codexUnlocked, endingsReached: $endingsReached, careersPlayed: $careersPlayed, voicesOn: $voicesOn, micOn: $micOn, micDenied: $micDenied, modelLoadInProgress: $modelLoadInProgress, seenIntros: $seenIntros)';
}


}

/// @nodoc
abstract mixin class _$ProfileCopyWith<$Res> implements $ProfileCopyWith<$Res> {
  factory _$ProfileCopyWith(_Profile value, $Res Function(_Profile) _then) = __$ProfileCopyWithImpl;
@override @useResult
$Res call({
 int schemaVersion, Set<String> codexUnlocked, Set<String> endingsReached, int careersPlayed, bool voicesOn, bool micOn, bool micDenied, bool modelLoadInProgress, Set<String> seenIntros
});




}
/// @nodoc
class __$ProfileCopyWithImpl<$Res>
    implements _$ProfileCopyWith<$Res> {
  __$ProfileCopyWithImpl(this._self, this._then);

  final _Profile _self;
  final $Res Function(_Profile) _then;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? codexUnlocked = null,Object? endingsReached = null,Object? careersPlayed = null,Object? voicesOn = null,Object? micOn = null,Object? micDenied = null,Object? modelLoadInProgress = null,Object? seenIntros = null,}) {
  return _then(_Profile(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,codexUnlocked: null == codexUnlocked ? _self._codexUnlocked : codexUnlocked // ignore: cast_nullable_to_non_nullable
as Set<String>,endingsReached: null == endingsReached ? _self._endingsReached : endingsReached // ignore: cast_nullable_to_non_nullable
as Set<String>,careersPlayed: null == careersPlayed ? _self.careersPlayed : careersPlayed // ignore: cast_nullable_to_non_nullable
as int,voicesOn: null == voicesOn ? _self.voicesOn : voicesOn // ignore: cast_nullable_to_non_nullable
as bool,micOn: null == micOn ? _self.micOn : micOn // ignore: cast_nullable_to_non_nullable
as bool,micDenied: null == micDenied ? _self.micDenied : micDenied // ignore: cast_nullable_to_non_nullable
as bool,modelLoadInProgress: null == modelLoadInProgress ? _self.modelLoadInProgress : modelLoadInProgress // ignore: cast_nullable_to_non_nullable
as bool,seenIntros: null == seenIntros ? _self._seenIntros : seenIntros // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

// dart format on
