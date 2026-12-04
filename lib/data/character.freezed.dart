// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChararcterDesign {

 String get body; String get hair; String get hairColor; String get eyes; String get clothes; String? get faceHair; String? get eyewear; String? get hat;
/// Create a copy of ChararcterDesign
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChararcterDesignCopyWith<ChararcterDesign> get copyWith => _$ChararcterDesignCopyWithImpl<ChararcterDesign>(this as ChararcterDesign, _$identity);

  /// Serializes this ChararcterDesign to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChararcterDesign;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChararcterDesign&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.hair, _this.hair) || other.hair == _this.hair)&&(identical(other.hairColor, _this.hairColor) || other.hairColor == _this.hairColor)&&(identical(other.eyes, _this.eyes) || other.eyes == _this.eyes)&&(identical(other.clothes, _this.clothes) || other.clothes == _this.clothes)&&(identical(other.faceHair, _this.faceHair) || other.faceHair == _this.faceHair)&&(identical(other.eyewear, _this.eyewear) || other.eyewear == _this.eyewear)&&(identical(other.hat, _this.hat) || other.hat == _this.hat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChararcterDesign;
  return Object.hash(runtimeType,_this.body,_this.hair,_this.hairColor,_this.eyes,_this.clothes,_this.faceHair,_this.eyewear,_this.hat);
}

@override
String toString() {
  final _this = this as ChararcterDesign;
  return 'ChararcterDesign(body: ${_this.body}, hair: ${_this.hair}, hairColor: ${_this.hairColor}, eyes: ${_this.eyes}, clothes: ${_this.clothes}, faceHair: ${_this.faceHair}, eyewear: ${_this.eyewear}, hat: ${_this.hat})';
}


}

/// @nodoc
abstract mixin class $ChararcterDesignCopyWith<$Res>  {
  factory $ChararcterDesignCopyWith(ChararcterDesign value, $Res Function(ChararcterDesign) _then) = _$ChararcterDesignCopyWithImpl;
@useResult
$Res call({
 String body, String hair, String hairColor, String eyes, String clothes, String? faceHair, String? eyewear, String? hat
});




}
/// @nodoc
class _$ChararcterDesignCopyWithImpl<$Res>
    implements $ChararcterDesignCopyWith<$Res> {
  _$ChararcterDesignCopyWithImpl(this._self, this._then);

  final ChararcterDesign _self;
  final $Res Function(ChararcterDesign) _then;

/// Create a copy of ChararcterDesign
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? body = null,Object? hair = null,Object? hairColor = null,Object? eyes = null,Object? clothes = null,Object? faceHair = freezed,Object? eyewear = freezed,Object? hat = freezed,}) {
  return _then(ChararcterDesign(
body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,hair: null == hair ? _self.hair : hair // ignore: cast_nullable_to_non_nullable
as String,hairColor: null == hairColor ? _self.hairColor : hairColor // ignore: cast_nullable_to_non_nullable
as String,eyes: null == eyes ? _self.eyes : eyes // ignore: cast_nullable_to_non_nullable
as String,clothes: null == clothes ? _self.clothes : clothes // ignore: cast_nullable_to_non_nullable
as String,faceHair: freezed == faceHair ? _self.faceHair : faceHair // ignore: cast_nullable_to_non_nullable
as String?,eyewear: freezed == eyewear ? _self.eyewear : eyewear // ignore: cast_nullable_to_non_nullable
as String?,hat: freezed == hat ? _self.hat : hat // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChararcterDesign].
extension ChararcterDesignPatterns on ChararcterDesign {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChararcterDesign value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChararcterDesign() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChararcterDesign value)  $default,){
final _that = this;
switch (_that) {
case _ChararcterDesign():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChararcterDesign value)?  $default,){
final _that = this;
switch (_that) {
case _ChararcterDesign() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String body,  String hair,  String hairColor,  String eyes,  String clothes,  String? faceHair,  String? eyewear,  String? hat)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChararcterDesign() when $default != null:
return $default(_that.body,_that.hair,_that.hairColor,_that.eyes,_that.clothes,_that.faceHair,_that.eyewear,_that.hat);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String body,  String hair,  String hairColor,  String eyes,  String clothes,  String? faceHair,  String? eyewear,  String? hat)  $default,) {final _that = this;
switch (_that) {
case _ChararcterDesign():
return $default(_that.body,_that.hair,_that.hairColor,_that.eyes,_that.clothes,_that.faceHair,_that.eyewear,_that.hat);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String body,  String hair,  String hairColor,  String eyes,  String clothes,  String? faceHair,  String? eyewear,  String? hat)?  $default,) {final _that = this;
switch (_that) {
case _ChararcterDesign() when $default != null:
return $default(_that.body,_that.hair,_that.hairColor,_that.eyes,_that.clothes,_that.faceHair,_that.eyewear,_that.hat);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChararcterDesign implements ChararcterDesign {
  const _ChararcterDesign({required this.body, required this.hair, required this.hairColor, required this.eyes, required this.clothes, this.faceHair, this.eyewear, this.hat});
  factory _ChararcterDesign.fromJson(Map<String, dynamic> json) => _$ChararcterDesignFromJson(json);

@override final  String body;
@override final  String hair;
@override final  String hairColor;
@override final  String eyes;
@override final  String clothes;
@override final  String? faceHair;
@override final  String? eyewear;
@override final  String? hat;

/// Create a copy of ChararcterDesign
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChararcterDesignCopyWith<_ChararcterDesign> get copyWith => __$ChararcterDesignCopyWithImpl<_ChararcterDesign>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChararcterDesignToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChararcterDesign&&(identical(other.body, body) || other.body == body)&&(identical(other.hair, hair) || other.hair == hair)&&(identical(other.hairColor, hairColor) || other.hairColor == hairColor)&&(identical(other.eyes, eyes) || other.eyes == eyes)&&(identical(other.clothes, clothes) || other.clothes == clothes)&&(identical(other.faceHair, faceHair) || other.faceHair == faceHair)&&(identical(other.eyewear, eyewear) || other.eyewear == eyewear)&&(identical(other.hat, hat) || other.hat == hat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,body,hair,hairColor,eyes,clothes,faceHair,eyewear,hat);
}

@override
String toString() {
    return 'ChararcterDesign(body: $body, hair: $hair, hairColor: $hairColor, eyes: $eyes, clothes: $clothes, faceHair: $faceHair, eyewear: $eyewear, hat: $hat)';
}


}

/// @nodoc
abstract mixin class _$ChararcterDesignCopyWith<$Res> implements $ChararcterDesignCopyWith<$Res> {
  factory _$ChararcterDesignCopyWith(_ChararcterDesign value, $Res Function(_ChararcterDesign) _then) = __$ChararcterDesignCopyWithImpl;
@override @useResult
$Res call({
 String body, String hair, String hairColor, String eyes, String clothes, String? faceHair, String? eyewear, String? hat
});




}
/// @nodoc
class __$ChararcterDesignCopyWithImpl<$Res>
    implements _$ChararcterDesignCopyWith<$Res> {
  __$ChararcterDesignCopyWithImpl(this._self, this._then);

  final _ChararcterDesign _self;
  final $Res Function(_ChararcterDesign) _then;

/// Create a copy of ChararcterDesign
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? body = null,Object? hair = null,Object? hairColor = null,Object? eyes = null,Object? clothes = null,Object? faceHair = freezed,Object? eyewear = freezed,Object? hat = freezed,}) {
  return _then(_ChararcterDesign(
body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,hair: null == hair ? _self.hair : hair // ignore: cast_nullable_to_non_nullable
as String,hairColor: null == hairColor ? _self.hairColor : hairColor // ignore: cast_nullable_to_non_nullable
as String,eyes: null == eyes ? _self.eyes : eyes // ignore: cast_nullable_to_non_nullable
as String,clothes: null == clothes ? _self.clothes : clothes // ignore: cast_nullable_to_non_nullable
as String,faceHair: freezed == faceHair ? _self.faceHair : faceHair // ignore: cast_nullable_to_non_nullable
as String?,eyewear: freezed == eyewear ? _self.eyewear : eyewear // ignore: cast_nullable_to_non_nullable
as String?,hat: freezed == hat ? _self.hat : hat // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Character {

 String get id; String get name; ChararcterDesign get design;
/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterCopyWith<Character> get copyWith => _$CharacterCopyWithImpl<Character>(this as Character, _$identity);

  /// Serializes this Character to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Character;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Character&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.design, _this.design) || other.design == _this.design));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Character;
  return Object.hash(runtimeType,_this.id,_this.name,_this.design);
}

@override
String toString() {
  final _this = this as Character;
  return 'Character(id: ${_this.id}, name: ${_this.name}, design: ${_this.design})';
}


}

/// @nodoc
abstract mixin class $CharacterCopyWith<$Res>  {
  factory $CharacterCopyWith(Character value, $Res Function(Character) _then) = _$CharacterCopyWithImpl;
@useResult
$Res call({
 String id, String name, ChararcterDesign design
});


$ChararcterDesignCopyWith<$Res> get design;

}
/// @nodoc
class _$CharacterCopyWithImpl<$Res>
    implements $CharacterCopyWith<$Res> {
  _$CharacterCopyWithImpl(this._self, this._then);

  final Character _self;
  final $Res Function(Character) _then;

/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? design = null,}) {
  return _then(Character(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,design: null == design ? _self.design : design // ignore: cast_nullable_to_non_nullable
as ChararcterDesign,
  ));
}
/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChararcterDesignCopyWith<$Res> get design {
  
  return $ChararcterDesignCopyWith<$Res>(_self.design, (value) {
    return _then(_self.copyWith(design: value));
  });
}
}


/// Adds pattern-matching-related methods to [Character].
extension CharacterPatterns on Character {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Character value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Character() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Character value)  $default,){
final _that = this;
switch (_that) {
case _Character():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Character value)?  $default,){
final _that = this;
switch (_that) {
case _Character() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  ChararcterDesign design)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Character() when $default != null:
return $default(_that.id,_that.name,_that.design);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  ChararcterDesign design)  $default,) {final _that = this;
switch (_that) {
case _Character():
return $default(_that.id,_that.name,_that.design);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  ChararcterDesign design)?  $default,) {final _that = this;
switch (_that) {
case _Character() when $default != null:
return $default(_that.id,_that.name,_that.design);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Character implements Character {
  const _Character({required this.id, required this.name, required this.design});
  factory _Character.fromJson(Map<String, dynamic> json) => _$CharacterFromJson(json);

@override final  String id;
@override final  String name;
@override final  ChararcterDesign design;

/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharacterCopyWith<_Character> get copyWith => __$CharacterCopyWithImpl<_Character>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CharacterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Character&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.design, design) || other.design == design));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,design);
}

@override
String toString() {
    return 'Character(id: $id, name: $name, design: $design)';
}


}

/// @nodoc
abstract mixin class _$CharacterCopyWith<$Res> implements $CharacterCopyWith<$Res> {
  factory _$CharacterCopyWith(_Character value, $Res Function(_Character) _then) = __$CharacterCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, ChararcterDesign design
});


@override $ChararcterDesignCopyWith<$Res> get design;

}
/// @nodoc
class __$CharacterCopyWithImpl<$Res>
    implements _$CharacterCopyWith<$Res> {
  __$CharacterCopyWithImpl(this._self, this._then);

  final _Character _self;
  final $Res Function(_Character) _then;

/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? design = null,}) {
  return _then(_Character(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,design: null == design ? _self.design : design // ignore: cast_nullable_to_non_nullable
as ChararcterDesign,
  ));
}

/// Create a copy of Character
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
