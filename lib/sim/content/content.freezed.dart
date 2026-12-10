// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'content.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SiteDef {

 SiteKind get kind; int get size; String get noun;
/// Create a copy of SiteDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SiteDefCopyWith<SiteDef> get copyWith => _$SiteDefCopyWithImpl<SiteDef>(this as SiteDef, _$identity);

  /// Serializes this SiteDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SiteDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SiteDef&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.noun, _this.noun) || other.noun == _this.noun));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SiteDef;
  return Object.hash(runtimeType,_this.kind,_this.size,_this.noun);
}

@override
String toString() {
  final _this = this as SiteDef;
  return 'SiteDef(kind: ${_this.kind}, size: ${_this.size}, noun: ${_this.noun})';
}


}

/// @nodoc
abstract mixin class $SiteDefCopyWith<$Res>  {
  factory $SiteDefCopyWith(SiteDef value, $Res Function(SiteDef) _then) = _$SiteDefCopyWithImpl;
@useResult
$Res call({
 SiteKind kind, int size, String noun
});




}
/// @nodoc
class _$SiteDefCopyWithImpl<$Res>
    implements $SiteDefCopyWith<$Res> {
  _$SiteDefCopyWithImpl(this._self, this._then);

  final SiteDef _self;
  final $Res Function(SiteDef) _then;

/// Create a copy of SiteDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? size = null,Object? noun = null,}) {
  return _then(SiteDef(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as SiteKind,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,noun: null == noun ? _self.noun : noun // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SiteDef].
extension SiteDefPatterns on SiteDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SiteDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SiteDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SiteDef value)  $default,){
final _that = this;
switch (_that) {
case _SiteDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SiteDef value)?  $default,){
final _that = this;
switch (_that) {
case _SiteDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SiteKind kind,  int size,  String noun)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SiteDef() when $default != null:
return $default(_that.kind,_that.size,_that.noun);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SiteKind kind,  int size,  String noun)  $default,) {final _that = this;
switch (_that) {
case _SiteDef():
return $default(_that.kind,_that.size,_that.noun);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SiteKind kind,  int size,  String noun)?  $default,) {final _that = this;
switch (_that) {
case _SiteDef() when $default != null:
return $default(_that.kind,_that.size,_that.noun);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SiteDef implements SiteDef {
  const _SiteDef({required this.kind, required this.size, required this.noun});
  factory _SiteDef.fromJson(Map<String, dynamic> json) => _$SiteDefFromJson(json);

@override final  SiteKind kind;
@override final  int size;
@override final  String noun;

/// Create a copy of SiteDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SiteDefCopyWith<_SiteDef> get copyWith => __$SiteDefCopyWithImpl<_SiteDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SiteDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SiteDef&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.size, size) || other.size == size)&&(identical(other.noun, noun) || other.noun == noun));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,size,noun);
}

@override
String toString() {
    return 'SiteDef(kind: $kind, size: $size, noun: $noun)';
}


}

/// @nodoc
abstract mixin class _$SiteDefCopyWith<$Res> implements $SiteDefCopyWith<$Res> {
  factory _$SiteDefCopyWith(_SiteDef value, $Res Function(_SiteDef) _then) = __$SiteDefCopyWithImpl;
@override @useResult
$Res call({
 SiteKind kind, int size, String noun
});




}
/// @nodoc
class __$SiteDefCopyWithImpl<$Res>
    implements _$SiteDefCopyWith<$Res> {
  __$SiteDefCopyWithImpl(this._self, this._then);

  final _SiteDef _self;
  final $Res Function(_SiteDef) _then;

/// Create a copy of SiteDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? size = null,Object? noun = null,}) {
  return _then(_SiteDef(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as SiteKind,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,noun: null == noun ? _self.noun : noun // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PlaceDef {

 String get id; int get tier; String get name; String get blurb; int get voters; int get clout; int get burden;/// How well off the place is; fixed.
 Wealth get wealth;
/// Create a copy of PlaceDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceDefCopyWith<PlaceDef> get copyWith => _$PlaceDefCopyWithImpl<PlaceDef>(this as PlaceDef, _$identity);

  /// Serializes this PlaceDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlaceDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.blurb, _this.blurb) || other.blurb == _this.blurb)&&(identical(other.voters, _this.voters) || other.voters == _this.voters)&&(identical(other.clout, _this.clout) || other.clout == _this.clout)&&(identical(other.burden, _this.burden) || other.burden == _this.burden)&&(identical(other.wealth, _this.wealth) || other.wealth == _this.wealth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlaceDef;
  return Object.hash(runtimeType,_this.id,_this.tier,_this.name,_this.blurb,_this.voters,_this.clout,_this.burden,_this.wealth);
}

@override
String toString() {
  final _this = this as PlaceDef;
  return 'PlaceDef(id: ${_this.id}, tier: ${_this.tier}, name: ${_this.name}, blurb: ${_this.blurb}, voters: ${_this.voters}, clout: ${_this.clout}, burden: ${_this.burden}, wealth: ${_this.wealth})';
}


}

/// @nodoc
abstract mixin class $PlaceDefCopyWith<$Res>  {
  factory $PlaceDefCopyWith(PlaceDef value, $Res Function(PlaceDef) _then) = _$PlaceDefCopyWithImpl;
@useResult
$Res call({
 String id, int tier, String name, String blurb, int voters, int clout, int burden, Wealth wealth
});




}
/// @nodoc
class _$PlaceDefCopyWithImpl<$Res>
    implements $PlaceDefCopyWith<$Res> {
  _$PlaceDefCopyWithImpl(this._self, this._then);

  final PlaceDef _self;
  final $Res Function(PlaceDef) _then;

/// Create a copy of PlaceDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tier = null,Object? name = null,Object? blurb = null,Object? voters = null,Object? clout = null,Object? burden = null,Object? wealth = null,}) {
  return _then(PlaceDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,blurb: null == blurb ? _self.blurb : blurb // ignore: cast_nullable_to_non_nullable
as String,voters: null == voters ? _self.voters : voters // ignore: cast_nullable_to_non_nullable
as int,clout: null == clout ? _self.clout : clout // ignore: cast_nullable_to_non_nullable
as int,burden: null == burden ? _self.burden : burden // ignore: cast_nullable_to_non_nullable
as int,wealth: null == wealth ? _self.wealth : wealth // ignore: cast_nullable_to_non_nullable
as Wealth,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaceDef].
extension PlaceDefPatterns on PlaceDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaceDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaceDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaceDef value)  $default,){
final _that = this;
switch (_that) {
case _PlaceDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaceDef value)?  $default,){
final _that = this;
switch (_that) {
case _PlaceDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int tier,  String name,  String blurb,  int voters,  int clout,  int burden,  Wealth wealth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaceDef() when $default != null:
return $default(_that.id,_that.tier,_that.name,_that.blurb,_that.voters,_that.clout,_that.burden,_that.wealth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int tier,  String name,  String blurb,  int voters,  int clout,  int burden,  Wealth wealth)  $default,) {final _that = this;
switch (_that) {
case _PlaceDef():
return $default(_that.id,_that.tier,_that.name,_that.blurb,_that.voters,_that.clout,_that.burden,_that.wealth);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int tier,  String name,  String blurb,  int voters,  int clout,  int burden,  Wealth wealth)?  $default,) {final _that = this;
switch (_that) {
case _PlaceDef() when $default != null:
return $default(_that.id,_that.tier,_that.name,_that.blurb,_that.voters,_that.clout,_that.burden,_that.wealth);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlaceDef implements PlaceDef {
  const _PlaceDef({required this.id, required this.tier, required this.name, required this.blurb, required this.voters, required this.clout, required this.burden, this.wealth = Wealth.middling});
  factory _PlaceDef.fromJson(Map<String, dynamic> json) => _$PlaceDefFromJson(json);

@override final  String id;
@override final  int tier;
@override final  String name;
@override final  String blurb;
@override final  int voters;
@override final  int clout;
@override final  int burden;
/// How well off the place is; fixed.
@override@JsonKey() final  Wealth wealth;

/// Create a copy of PlaceDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaceDefCopyWith<_PlaceDef> get copyWith => __$PlaceDefCopyWithImpl<_PlaceDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaceDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaceDef&&(identical(other.id, id) || other.id == id)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.name, name) || other.name == name)&&(identical(other.blurb, blurb) || other.blurb == blurb)&&(identical(other.voters, voters) || other.voters == voters)&&(identical(other.clout, clout) || other.clout == clout)&&(identical(other.burden, burden) || other.burden == burden)&&(identical(other.wealth, wealth) || other.wealth == wealth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,tier,name,blurb,voters,clout,burden,wealth);
}

@override
String toString() {
    return 'PlaceDef(id: $id, tier: $tier, name: $name, blurb: $blurb, voters: $voters, clout: $clout, burden: $burden, wealth: $wealth)';
}


}

/// @nodoc
abstract mixin class _$PlaceDefCopyWith<$Res> implements $PlaceDefCopyWith<$Res> {
  factory _$PlaceDefCopyWith(_PlaceDef value, $Res Function(_PlaceDef) _then) = __$PlaceDefCopyWithImpl;
@override @useResult
$Res call({
 String id, int tier, String name, String blurb, int voters, int clout, int burden, Wealth wealth
});




}
/// @nodoc
class __$PlaceDefCopyWithImpl<$Res>
    implements _$PlaceDefCopyWith<$Res> {
  __$PlaceDefCopyWithImpl(this._self, this._then);

  final _PlaceDef _self;
  final $Res Function(_PlaceDef) _then;

/// Create a copy of PlaceDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tier = null,Object? name = null,Object? blurb = null,Object? voters = null,Object? clout = null,Object? burden = null,Object? wealth = null,}) {
  return _then(_PlaceDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,blurb: null == blurb ? _self.blurb : blurb // ignore: cast_nullable_to_non_nullable
as String,voters: null == voters ? _self.voters : voters // ignore: cast_nullable_to_non_nullable
as int,clout: null == clout ? _self.clout : clout // ignore: cast_nullable_to_non_nullable
as int,burden: null == burden ? _self.burden : burden // ignore: cast_nullable_to_non_nullable
as int,wealth: null == wealth ? _self.wealth : wealth // ignore: cast_nullable_to_non_nullable
as Wealth,
  ));
}


}


/// @nodoc
mixin _$FunderDef {

 String get id; String get title; int get raises; Map<Stat, double> get effects; Map<String, int> get tags; Map<Wealth, int> get mood; int get opinion; bool get cutsDonors; String? get rebateOf;
/// Create a copy of FunderDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FunderDefCopyWith<FunderDef> get copyWith => _$FunderDefCopyWithImpl<FunderDef>(this as FunderDef, _$identity);

  /// Serializes this FunderDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FunderDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FunderDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.raises, _this.raises) || other.raises == _this.raises)&&const DeepCollectionEquality().equals(other.effects, _this.effects)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.mood, _this.mood)&&(identical(other.opinion, _this.opinion) || other.opinion == _this.opinion)&&(identical(other.cutsDonors, _this.cutsDonors) || other.cutsDonors == _this.cutsDonors)&&(identical(other.rebateOf, _this.rebateOf) || other.rebateOf == _this.rebateOf));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FunderDef;
  return Object.hash(runtimeType,_this.id,_this.title,_this.raises,const DeepCollectionEquality().hash(_this.effects),const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.mood),_this.opinion,_this.cutsDonors,_this.rebateOf);
}

@override
String toString() {
  final _this = this as FunderDef;
  return 'FunderDef(id: ${_this.id}, title: ${_this.title}, raises: ${_this.raises}, effects: ${_this.effects}, tags: ${_this.tags}, mood: ${_this.mood}, opinion: ${_this.opinion}, cutsDonors: ${_this.cutsDonors}, rebateOf: ${_this.rebateOf})';
}


}

/// @nodoc
abstract mixin class $FunderDefCopyWith<$Res>  {
  factory $FunderDefCopyWith(FunderDef value, $Res Function(FunderDef) _then) = _$FunderDefCopyWithImpl;
@useResult
$Res call({
 String id, String title, int raises, Map<Stat, double> effects, Map<String, int> tags, Map<Wealth, int> mood, int opinion, bool cutsDonors, String? rebateOf
});




}
/// @nodoc
class _$FunderDefCopyWithImpl<$Res>
    implements $FunderDefCopyWith<$Res> {
  _$FunderDefCopyWithImpl(this._self, this._then);

  final FunderDef _self;
  final $Res Function(FunderDef) _then;

/// Create a copy of FunderDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? raises = null,Object? effects = null,Object? tags = null,Object? mood = null,Object? opinion = null,Object? cutsDonors = null,Object? rebateOf = freezed,}) {
  return _then(FunderDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,raises: null == raises ? _self.raises : raises // ignore: cast_nullable_to_non_nullable
as int,effects: null == effects ? _self.effects : effects // ignore: cast_nullable_to_non_nullable
as Map<Stat, double>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as Map<String, int>,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as Map<Wealth, int>,opinion: null == opinion ? _self.opinion : opinion // ignore: cast_nullable_to_non_nullable
as int,cutsDonors: null == cutsDonors ? _self.cutsDonors : cutsDonors // ignore: cast_nullable_to_non_nullable
as bool,rebateOf: freezed == rebateOf ? _self.rebateOf : rebateOf // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FunderDef].
extension FunderDefPatterns on FunderDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FunderDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FunderDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FunderDef value)  $default,){
final _that = this;
switch (_that) {
case _FunderDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FunderDef value)?  $default,){
final _that = this;
switch (_that) {
case _FunderDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  int raises,  Map<Stat, double> effects,  Map<String, int> tags,  Map<Wealth, int> mood,  int opinion,  bool cutsDonors,  String? rebateOf)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FunderDef() when $default != null:
return $default(_that.id,_that.title,_that.raises,_that.effects,_that.tags,_that.mood,_that.opinion,_that.cutsDonors,_that.rebateOf);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  int raises,  Map<Stat, double> effects,  Map<String, int> tags,  Map<Wealth, int> mood,  int opinion,  bool cutsDonors,  String? rebateOf)  $default,) {final _that = this;
switch (_that) {
case _FunderDef():
return $default(_that.id,_that.title,_that.raises,_that.effects,_that.tags,_that.mood,_that.opinion,_that.cutsDonors,_that.rebateOf);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  int raises,  Map<Stat, double> effects,  Map<String, int> tags,  Map<Wealth, int> mood,  int opinion,  bool cutsDonors,  String? rebateOf)?  $default,) {final _that = this;
switch (_that) {
case _FunderDef() when $default != null:
return $default(_that.id,_that.title,_that.raises,_that.effects,_that.tags,_that.mood,_that.opinion,_that.cutsDonors,_that.rebateOf);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FunderDef implements FunderDef {
  const _FunderDef({required this.id, required this.title, required this.raises,  Map<Stat, double> effects = const {},  Map<String, int> tags = const {},  Map<Wealth, int> mood = const {}, this.opinion = 0, this.cutsDonors = false, this.rebateOf}): _effects = effects,_tags = tags,_mood = mood;
  factory _FunderDef.fromJson(Map<String, dynamic> json) => _$FunderDefFromJson(json);

@override final  String id;
@override final  String title;
@override final  int raises;
 final  Map<Stat, double> _effects;
@override@JsonKey() Map<Stat, double> get effects {
  if (_effects is EqualUnmodifiableMapView) return _effects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_effects);
}

 final  Map<String, int> _tags;
@override@JsonKey() Map<String, int> get tags {
  if (_tags is EqualUnmodifiableMapView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tags);
}

 final  Map<Wealth, int> _mood;
@override@JsonKey() Map<Wealth, int> get mood {
  if (_mood is EqualUnmodifiableMapView) return _mood;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_mood);
}

@override@JsonKey() final  int opinion;
@override@JsonKey() final  bool cutsDonors;
@override final  String? rebateOf;

/// Create a copy of FunderDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FunderDefCopyWith<_FunderDef> get copyWith => __$FunderDefCopyWithImpl<_FunderDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FunderDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FunderDef&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.raises, raises) || other.raises == raises)&&const DeepCollectionEquality().equals(other.effects, _effects)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.mood, _mood)&&(identical(other.opinion, opinion) || other.opinion == opinion)&&(identical(other.cutsDonors, cutsDonors) || other.cutsDonors == cutsDonors)&&(identical(other.rebateOf, rebateOf) || other.rebateOf == rebateOf));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,raises,const DeepCollectionEquality().hash(_effects),const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_mood),opinion,cutsDonors,rebateOf);
}

@override
String toString() {
    return 'FunderDef(id: $id, title: $title, raises: $raises, effects: $effects, tags: $tags, mood: $mood, opinion: $opinion, cutsDonors: $cutsDonors, rebateOf: $rebateOf)';
}


}

/// @nodoc
abstract mixin class _$FunderDefCopyWith<$Res> implements $FunderDefCopyWith<$Res> {
  factory _$FunderDefCopyWith(_FunderDef value, $Res Function(_FunderDef) _then) = __$FunderDefCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, int raises, Map<Stat, double> effects, Map<String, int> tags, Map<Wealth, int> mood, int opinion, bool cutsDonors, String? rebateOf
});




}
/// @nodoc
class __$FunderDefCopyWithImpl<$Res>
    implements _$FunderDefCopyWith<$Res> {
  __$FunderDefCopyWithImpl(this._self, this._then);

  final _FunderDef _self;
  final $Res Function(_FunderDef) _then;

/// Create a copy of FunderDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? raises = null,Object? effects = null,Object? tags = null,Object? mood = null,Object? opinion = null,Object? cutsDonors = null,Object? rebateOf = freezed,}) {
  return _then(_FunderDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,raises: null == raises ? _self.raises : raises // ignore: cast_nullable_to_non_nullable
as int,effects: null == effects ? _self._effects : effects // ignore: cast_nullable_to_non_nullable
as Map<Stat, double>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as Map<String, int>,mood: null == mood ? _self._mood : mood // ignore: cast_nullable_to_non_nullable
as Map<Wealth, int>,opinion: null == opinion ? _self.opinion : opinion // ignore: cast_nullable_to_non_nullable
as int,cutsDonors: null == cutsDonors ? _self.cutsDonors : cutsDonors // ignore: cast_nullable_to_non_nullable
as bool,rebateOf: freezed == rebateOf ? _self.rebateOf : rebateOf // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PriceDef {

 String get kind; String? get tag; String? get riderClauseId; int? get amount; int? get threshold;
/// Create a copy of PriceDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PriceDefCopyWith<PriceDef> get copyWith => _$PriceDefCopyWithImpl<PriceDef>(this as PriceDef, _$identity);

  /// Serializes this PriceDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PriceDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PriceDef&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.tag, _this.tag) || other.tag == _this.tag)&&(identical(other.riderClauseId, _this.riderClauseId) || other.riderClauseId == _this.riderClauseId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.threshold, _this.threshold) || other.threshold == _this.threshold));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PriceDef;
  return Object.hash(runtimeType,_this.kind,_this.tag,_this.riderClauseId,_this.amount,_this.threshold);
}

@override
String toString() {
  final _this = this as PriceDef;
  return 'PriceDef(kind: ${_this.kind}, tag: ${_this.tag}, riderClauseId: ${_this.riderClauseId}, amount: ${_this.amount}, threshold: ${_this.threshold})';
}


}

/// @nodoc
abstract mixin class $PriceDefCopyWith<$Res>  {
  factory $PriceDefCopyWith(PriceDef value, $Res Function(PriceDef) _then) = _$PriceDefCopyWithImpl;
@useResult
$Res call({
 String kind, String? tag, String? riderClauseId, int? amount, int? threshold
});




}
/// @nodoc
class _$PriceDefCopyWithImpl<$Res>
    implements $PriceDefCopyWith<$Res> {
  _$PriceDefCopyWithImpl(this._self, this._then);

  final PriceDef _self;
  final $Res Function(PriceDef) _then;

/// Create a copy of PriceDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? tag = freezed,Object? riderClauseId = freezed,Object? amount = freezed,Object? threshold = freezed,}) {
  return _then(PriceDef(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,tag: freezed == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String?,riderClauseId: freezed == riderClauseId ? _self.riderClauseId : riderClauseId // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,threshold: freezed == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PriceDef].
extension PriceDefPatterns on PriceDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PriceDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PriceDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PriceDef value)  $default,){
final _that = this;
switch (_that) {
case _PriceDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PriceDef value)?  $default,){
final _that = this;
switch (_that) {
case _PriceDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  String? tag,  String? riderClauseId,  int? amount,  int? threshold)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PriceDef() when $default != null:
return $default(_that.kind,_that.tag,_that.riderClauseId,_that.amount,_that.threshold);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  String? tag,  String? riderClauseId,  int? amount,  int? threshold)  $default,) {final _that = this;
switch (_that) {
case _PriceDef():
return $default(_that.kind,_that.tag,_that.riderClauseId,_that.amount,_that.threshold);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  String? tag,  String? riderClauseId,  int? amount,  int? threshold)?  $default,) {final _that = this;
switch (_that) {
case _PriceDef() when $default != null:
return $default(_that.kind,_that.tag,_that.riderClauseId,_that.amount,_that.threshold);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PriceDef implements PriceDef {
  const _PriceDef({required this.kind, this.tag, this.riderClauseId, this.amount, this.threshold});
  factory _PriceDef.fromJson(Map<String, dynamic> json) => _$PriceDefFromJson(json);

@override final  String kind;
@override final  String? tag;
@override final  String? riderClauseId;
@override final  int? amount;
@override final  int? threshold;

/// Create a copy of PriceDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PriceDefCopyWith<_PriceDef> get copyWith => __$PriceDefCopyWithImpl<_PriceDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PriceDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PriceDef&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.tag, tag) || other.tag == tag)&&(identical(other.riderClauseId, riderClauseId) || other.riderClauseId == riderClauseId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.threshold, threshold) || other.threshold == threshold));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,tag,riderClauseId,amount,threshold);
}

@override
String toString() {
    return 'PriceDef(kind: $kind, tag: $tag, riderClauseId: $riderClauseId, amount: $amount, threshold: $threshold)';
}


}

/// @nodoc
abstract mixin class _$PriceDefCopyWith<$Res> implements $PriceDefCopyWith<$Res> {
  factory _$PriceDefCopyWith(_PriceDef value, $Res Function(_PriceDef) _then) = __$PriceDefCopyWithImpl;
@override @useResult
$Res call({
 String kind, String? tag, String? riderClauseId, int? amount, int? threshold
});




}
/// @nodoc
class __$PriceDefCopyWithImpl<$Res>
    implements _$PriceDefCopyWith<$Res> {
  __$PriceDefCopyWithImpl(this._self, this._then);

  final _PriceDef _self;
  final $Res Function(_PriceDef) _then;

/// Create a copy of PriceDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? tag = freezed,Object? riderClauseId = freezed,Object? amount = freezed,Object? threshold = freezed,}) {
  return _then(_PriceDef(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,tag: freezed == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String?,riderClauseId: freezed == riderClauseId ? _self.riderClauseId : riderClauseId // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,threshold: freezed == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$NameEntry {

 String get name; String get voice;
/// Create a copy of NameEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NameEntryCopyWith<NameEntry> get copyWith => _$NameEntryCopyWithImpl<NameEntry>(this as NameEntry, _$identity);

  /// Serializes this NameEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NameEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NameEntry&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.voice, _this.voice) || other.voice == _this.voice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NameEntry;
  return Object.hash(runtimeType,_this.name,_this.voice);
}

@override
String toString() {
  final _this = this as NameEntry;
  return 'NameEntry(name: ${_this.name}, voice: ${_this.voice})';
}


}

/// @nodoc
abstract mixin class $NameEntryCopyWith<$Res>  {
  factory $NameEntryCopyWith(NameEntry value, $Res Function(NameEntry) _then) = _$NameEntryCopyWithImpl;
@useResult
$Res call({
 String name, String voice
});




}
/// @nodoc
class _$NameEntryCopyWithImpl<$Res>
    implements $NameEntryCopyWith<$Res> {
  _$NameEntryCopyWithImpl(this._self, this._then);

  final NameEntry _self;
  final $Res Function(NameEntry) _then;

/// Create a copy of NameEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? voice = null,}) {
  return _then(NameEntry(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,voice: null == voice ? _self.voice : voice // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NameEntry].
extension NameEntryPatterns on NameEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NameEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NameEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NameEntry value)  $default,){
final _that = this;
switch (_that) {
case _NameEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NameEntry value)?  $default,){
final _that = this;
switch (_that) {
case _NameEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String voice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NameEntry() when $default != null:
return $default(_that.name,_that.voice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String voice)  $default,) {final _that = this;
switch (_that) {
case _NameEntry():
return $default(_that.name,_that.voice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String voice)?  $default,) {final _that = this;
switch (_that) {
case _NameEntry() when $default != null:
return $default(_that.name,_that.voice);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NameEntry implements NameEntry {
  const _NameEntry({required this.name, required this.voice});
  factory _NameEntry.fromJson(Map<String, dynamic> json) => _$NameEntryFromJson(json);

@override final  String name;
@override final  String voice;

/// Create a copy of NameEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NameEntryCopyWith<_NameEntry> get copyWith => __$NameEntryCopyWithImpl<_NameEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NameEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NameEntry&&(identical(other.name, name) || other.name == name)&&(identical(other.voice, voice) || other.voice == voice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,voice);
}

@override
String toString() {
    return 'NameEntry(name: $name, voice: $voice)';
}


}

/// @nodoc
abstract mixin class _$NameEntryCopyWith<$Res> implements $NameEntryCopyWith<$Res> {
  factory _$NameEntryCopyWith(_NameEntry value, $Res Function(_NameEntry) _then) = __$NameEntryCopyWithImpl;
@override @useResult
$Res call({
 String name, String voice
});




}
/// @nodoc
class __$NameEntryCopyWithImpl<$Res>
    implements _$NameEntryCopyWith<$Res> {
  __$NameEntryCopyWithImpl(this._self, this._then);

  final _NameEntry _self;
  final $Res Function(_NameEntry) _then;

/// Create a copy of NameEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? voice = null,}) {
  return _then(_NameEntry(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,voice: null == voice ? _self.voice : voice // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$VoiceCast {

 List<String> get f; List<String> get m;
/// Create a copy of VoiceCast
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VoiceCastCopyWith<VoiceCast> get copyWith => _$VoiceCastCopyWithImpl<VoiceCast>(this as VoiceCast, _$identity);

  /// Serializes this VoiceCast to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VoiceCast;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VoiceCast&&const DeepCollectionEquality().equals(other.f, _this.f)&&const DeepCollectionEquality().equals(other.m, _this.m));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VoiceCast;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.f),const DeepCollectionEquality().hash(_this.m));
}

@override
String toString() {
  final _this = this as VoiceCast;
  return 'VoiceCast(f: ${_this.f}, m: ${_this.m})';
}


}

/// @nodoc
abstract mixin class $VoiceCastCopyWith<$Res>  {
  factory $VoiceCastCopyWith(VoiceCast value, $Res Function(VoiceCast) _then) = _$VoiceCastCopyWithImpl;
@useResult
$Res call({
 List<String> f, List<String> m
});




}
/// @nodoc
class _$VoiceCastCopyWithImpl<$Res>
    implements $VoiceCastCopyWith<$Res> {
  _$VoiceCastCopyWithImpl(this._self, this._then);

  final VoiceCast _self;
  final $Res Function(VoiceCast) _then;

/// Create a copy of VoiceCast
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? f = null,Object? m = null,}) {
  return _then(VoiceCast(
f: null == f ? _self.f : f // ignore: cast_nullable_to_non_nullable
as List<String>,m: null == m ? _self.m : m // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [VoiceCast].
extension VoiceCastPatterns on VoiceCast {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VoiceCast value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VoiceCast() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VoiceCast value)  $default,){
final _that = this;
switch (_that) {
case _VoiceCast():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VoiceCast value)?  $default,){
final _that = this;
switch (_that) {
case _VoiceCast() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> f,  List<String> m)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VoiceCast() when $default != null:
return $default(_that.f,_that.m);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> f,  List<String> m)  $default,) {final _that = this;
switch (_that) {
case _VoiceCast():
return $default(_that.f,_that.m);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> f,  List<String> m)?  $default,) {final _that = this;
switch (_that) {
case _VoiceCast() when $default != null:
return $default(_that.f,_that.m);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VoiceCast implements VoiceCast {
  const _VoiceCast({ List<String> f = const [],  List<String> m = const []}): _f = f,_m = m;
  factory _VoiceCast.fromJson(Map<String, dynamic> json) => _$VoiceCastFromJson(json);

 final  List<String> _f;
@override@JsonKey() List<String> get f {
  if (_f is EqualUnmodifiableListView) return _f;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_f);
}

 final  List<String> _m;
@override@JsonKey() List<String> get m {
  if (_m is EqualUnmodifiableListView) return _m;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_m);
}


/// Create a copy of VoiceCast
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VoiceCastCopyWith<_VoiceCast> get copyWith => __$VoiceCastCopyWithImpl<_VoiceCast>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VoiceCastToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VoiceCast&&const DeepCollectionEquality().equals(other.f, _f)&&const DeepCollectionEquality().equals(other.m, _m));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_f),const DeepCollectionEquality().hash(_m));
}

@override
String toString() {
    return 'VoiceCast(f: $f, m: $m)';
}


}

/// @nodoc
abstract mixin class _$VoiceCastCopyWith<$Res> implements $VoiceCastCopyWith<$Res> {
  factory _$VoiceCastCopyWith(_VoiceCast value, $Res Function(_VoiceCast) _then) = __$VoiceCastCopyWithImpl;
@override @useResult
$Res call({
 List<String> f, List<String> m
});




}
/// @nodoc
class __$VoiceCastCopyWithImpl<$Res>
    implements _$VoiceCastCopyWith<$Res> {
  __$VoiceCastCopyWithImpl(this._self, this._then);

  final _VoiceCast _self;
  final $Res Function(_VoiceCast) _then;

/// Create a copy of VoiceCast
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? f = null,Object? m = null,}) {
  return _then(_VoiceCast(
f: null == f ? _self._f : f // ignore: cast_nullable_to_non_nullable
as List<String>,m: null == m ? _self._m : m // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$Archetype {

 String get id; String get title; String get role;/// The tiers (1 town, 2 region, 3 nation) whose pools hold this.
 List<int> get tiers; Map<String, int> get agenda; List<PriceDef> get prices; List<String> get fears; bool get incorruptible; int get patience; List<NameEntry> get namePool; List<String> get bioPool;/// How they talk, for the reply model: a short note such as "blunt,
/// warm, calls people 'love'". Absent means the title stands in.
 String? get voiceStyle;/// Chance (0..1) a character drawn from this carries a secret.
 double get secretChance;/// Party preference for a tier-3 seat; null means a random party.
 String? get partyId;/// Ids of the places that suit this bio; the generator seats them
/// there first.
 List<String> get places;
/// Create a copy of Archetype
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArchetypeCopyWith<Archetype> get copyWith => _$ArchetypeCopyWithImpl<Archetype>(this as Archetype, _$identity);

  /// Serializes this Archetype to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Archetype;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Archetype&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.role, _this.role) || other.role == _this.role)&&const DeepCollectionEquality().equals(other.tiers, _this.tiers)&&const DeepCollectionEquality().equals(other.agenda, _this.agenda)&&const DeepCollectionEquality().equals(other.prices, _this.prices)&&const DeepCollectionEquality().equals(other.fears, _this.fears)&&(identical(other.incorruptible, _this.incorruptible) || other.incorruptible == _this.incorruptible)&&(identical(other.patience, _this.patience) || other.patience == _this.patience)&&const DeepCollectionEquality().equals(other.namePool, _this.namePool)&&const DeepCollectionEquality().equals(other.bioPool, _this.bioPool)&&(identical(other.voiceStyle, _this.voiceStyle) || other.voiceStyle == _this.voiceStyle)&&(identical(other.secretChance, _this.secretChance) || other.secretChance == _this.secretChance)&&(identical(other.partyId, _this.partyId) || other.partyId == _this.partyId)&&const DeepCollectionEquality().equals(other.places, _this.places));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Archetype;
  return Object.hash(runtimeType,_this.id,_this.title,_this.role,const DeepCollectionEquality().hash(_this.tiers),const DeepCollectionEquality().hash(_this.agenda),const DeepCollectionEquality().hash(_this.prices),const DeepCollectionEquality().hash(_this.fears),_this.incorruptible,_this.patience,const DeepCollectionEquality().hash(_this.namePool),const DeepCollectionEquality().hash(_this.bioPool),_this.voiceStyle,_this.secretChance,_this.partyId,const DeepCollectionEquality().hash(_this.places));
}

@override
String toString() {
  final _this = this as Archetype;
  return 'Archetype(id: ${_this.id}, title: ${_this.title}, role: ${_this.role}, tiers: ${_this.tiers}, agenda: ${_this.agenda}, prices: ${_this.prices}, fears: ${_this.fears}, incorruptible: ${_this.incorruptible}, patience: ${_this.patience}, namePool: ${_this.namePool}, bioPool: ${_this.bioPool}, voiceStyle: ${_this.voiceStyle}, secretChance: ${_this.secretChance}, partyId: ${_this.partyId}, places: ${_this.places})';
}


}

/// @nodoc
abstract mixin class $ArchetypeCopyWith<$Res>  {
  factory $ArchetypeCopyWith(Archetype value, $Res Function(Archetype) _then) = _$ArchetypeCopyWithImpl;
@useResult
$Res call({
 String id, String title, String role, List<int> tiers, Map<String, int> agenda, List<PriceDef> prices, List<String> fears, bool incorruptible, int patience, List<NameEntry> namePool, List<String> bioPool, String? voiceStyle, double secretChance, String? partyId, List<String> places
});




}
/// @nodoc
class _$ArchetypeCopyWithImpl<$Res>
    implements $ArchetypeCopyWith<$Res> {
  _$ArchetypeCopyWithImpl(this._self, this._then);

  final Archetype _self;
  final $Res Function(Archetype) _then;

/// Create a copy of Archetype
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? role = null,Object? tiers = null,Object? agenda = null,Object? prices = null,Object? fears = null,Object? incorruptible = null,Object? patience = null,Object? namePool = null,Object? bioPool = null,Object? voiceStyle = freezed,Object? secretChance = null,Object? partyId = freezed,Object? places = null,}) {
  return _then(Archetype(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,agenda: null == agenda ? _self.agenda : agenda // ignore: cast_nullable_to_non_nullable
as Map<String, int>,prices: null == prices ? _self.prices : prices // ignore: cast_nullable_to_non_nullable
as List<PriceDef>,fears: null == fears ? _self.fears : fears // ignore: cast_nullable_to_non_nullable
as List<String>,incorruptible: null == incorruptible ? _self.incorruptible : incorruptible // ignore: cast_nullable_to_non_nullable
as bool,patience: null == patience ? _self.patience : patience // ignore: cast_nullable_to_non_nullable
as int,namePool: null == namePool ? _self.namePool : namePool // ignore: cast_nullable_to_non_nullable
as List<NameEntry>,bioPool: null == bioPool ? _self.bioPool : bioPool // ignore: cast_nullable_to_non_nullable
as List<String>,voiceStyle: freezed == voiceStyle ? _self.voiceStyle : voiceStyle // ignore: cast_nullable_to_non_nullable
as String?,secretChance: null == secretChance ? _self.secretChance : secretChance // ignore: cast_nullable_to_non_nullable
as double,partyId: freezed == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String?,places: null == places ? _self.places : places // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Archetype].
extension ArchetypePatterns on Archetype {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Archetype value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Archetype() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Archetype value)  $default,){
final _that = this;
switch (_that) {
case _Archetype():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Archetype value)?  $default,){
final _that = this;
switch (_that) {
case _Archetype() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String role,  List<int> tiers,  Map<String, int> agenda,  List<PriceDef> prices,  List<String> fears,  bool incorruptible,  int patience,  List<NameEntry> namePool,  List<String> bioPool,  String? voiceStyle,  double secretChance,  String? partyId,  List<String> places)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Archetype() when $default != null:
return $default(_that.id,_that.title,_that.role,_that.tiers,_that.agenda,_that.prices,_that.fears,_that.incorruptible,_that.patience,_that.namePool,_that.bioPool,_that.voiceStyle,_that.secretChance,_that.partyId,_that.places);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String role,  List<int> tiers,  Map<String, int> agenda,  List<PriceDef> prices,  List<String> fears,  bool incorruptible,  int patience,  List<NameEntry> namePool,  List<String> bioPool,  String? voiceStyle,  double secretChance,  String? partyId,  List<String> places)  $default,) {final _that = this;
switch (_that) {
case _Archetype():
return $default(_that.id,_that.title,_that.role,_that.tiers,_that.agenda,_that.prices,_that.fears,_that.incorruptible,_that.patience,_that.namePool,_that.bioPool,_that.voiceStyle,_that.secretChance,_that.partyId,_that.places);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String role,  List<int> tiers,  Map<String, int> agenda,  List<PriceDef> prices,  List<String> fears,  bool incorruptible,  int patience,  List<NameEntry> namePool,  List<String> bioPool,  String? voiceStyle,  double secretChance,  String? partyId,  List<String> places)?  $default,) {final _that = this;
switch (_that) {
case _Archetype() when $default != null:
return $default(_that.id,_that.title,_that.role,_that.tiers,_that.agenda,_that.prices,_that.fears,_that.incorruptible,_that.patience,_that.namePool,_that.bioPool,_that.voiceStyle,_that.secretChance,_that.partyId,_that.places);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Archetype implements Archetype {
  const _Archetype({required this.id, required this.title, required this.role,  List<int> tiers = const [1],  Map<String, int> agenda = const {},  List<PriceDef> prices = const [],  List<String> fears = const [], this.incorruptible = false, this.patience = 3,  List<NameEntry> namePool = const [],  List<String> bioPool = const [], this.voiceStyle, this.secretChance = 0.5, this.partyId,  List<String> places = const []}): _tiers = tiers,_agenda = agenda,_prices = prices,_fears = fears,_namePool = namePool,_bioPool = bioPool,_places = places;
  factory _Archetype.fromJson(Map<String, dynamic> json) => _$ArchetypeFromJson(json);

@override final  String id;
@override final  String title;
@override final  String role;
/// The tiers (1 town, 2 region, 3 nation) whose pools hold this.
 final  List<int> _tiers;
/// The tiers (1 town, 2 region, 3 nation) whose pools hold this.
@override@JsonKey() List<int> get tiers {
  if (_tiers is EqualUnmodifiableListView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiers);
}

 final  Map<String, int> _agenda;
@override@JsonKey() Map<String, int> get agenda {
  if (_agenda is EqualUnmodifiableMapView) return _agenda;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_agenda);
}

 final  List<PriceDef> _prices;
@override@JsonKey() List<PriceDef> get prices {
  if (_prices is EqualUnmodifiableListView) return _prices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_prices);
}

 final  List<String> _fears;
@override@JsonKey() List<String> get fears {
  if (_fears is EqualUnmodifiableListView) return _fears;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fears);
}

@override@JsonKey() final  bool incorruptible;
@override@JsonKey() final  int patience;
 final  List<NameEntry> _namePool;
@override@JsonKey() List<NameEntry> get namePool {
  if (_namePool is EqualUnmodifiableListView) return _namePool;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_namePool);
}

 final  List<String> _bioPool;
@override@JsonKey() List<String> get bioPool {
  if (_bioPool is EqualUnmodifiableListView) return _bioPool;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bioPool);
}

/// How they talk, for the reply model: a short note such as "blunt,
/// warm, calls people 'love'". Absent means the title stands in.
@override final  String? voiceStyle;
/// Chance (0..1) a character drawn from this carries a secret.
@override@JsonKey() final  double secretChance;
/// Party preference for a tier-3 seat; null means a random party.
@override final  String? partyId;
/// Ids of the places that suit this bio; the generator seats them
/// there first.
 final  List<String> _places;
/// Ids of the places that suit this bio; the generator seats them
/// there first.
@override@JsonKey() List<String> get places {
  if (_places is EqualUnmodifiableListView) return _places;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_places);
}


/// Create a copy of Archetype
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArchetypeCopyWith<_Archetype> get copyWith => __$ArchetypeCopyWithImpl<_Archetype>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArchetypeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Archetype&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.role, role) || other.role == role)&&const DeepCollectionEquality().equals(other.tiers, _tiers)&&const DeepCollectionEquality().equals(other.agenda, _agenda)&&const DeepCollectionEquality().equals(other.prices, _prices)&&const DeepCollectionEquality().equals(other.fears, _fears)&&(identical(other.incorruptible, incorruptible) || other.incorruptible == incorruptible)&&(identical(other.patience, patience) || other.patience == patience)&&const DeepCollectionEquality().equals(other.namePool, _namePool)&&const DeepCollectionEquality().equals(other.bioPool, _bioPool)&&(identical(other.voiceStyle, voiceStyle) || other.voiceStyle == voiceStyle)&&(identical(other.secretChance, secretChance) || other.secretChance == secretChance)&&(identical(other.partyId, partyId) || other.partyId == partyId)&&const DeepCollectionEquality().equals(other.places, _places));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,role,const DeepCollectionEquality().hash(_tiers),const DeepCollectionEquality().hash(_agenda),const DeepCollectionEquality().hash(_prices),const DeepCollectionEquality().hash(_fears),incorruptible,patience,const DeepCollectionEquality().hash(_namePool),const DeepCollectionEquality().hash(_bioPool),voiceStyle,secretChance,partyId,const DeepCollectionEquality().hash(_places));
}

@override
String toString() {
    return 'Archetype(id: $id, title: $title, role: $role, tiers: $tiers, agenda: $agenda, prices: $prices, fears: $fears, incorruptible: $incorruptible, patience: $patience, namePool: $namePool, bioPool: $bioPool, voiceStyle: $voiceStyle, secretChance: $secretChance, partyId: $partyId, places: $places)';
}


}

/// @nodoc
abstract mixin class _$ArchetypeCopyWith<$Res> implements $ArchetypeCopyWith<$Res> {
  factory _$ArchetypeCopyWith(_Archetype value, $Res Function(_Archetype) _then) = __$ArchetypeCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String role, List<int> tiers, Map<String, int> agenda, List<PriceDef> prices, List<String> fears, bool incorruptible, int patience, List<NameEntry> namePool, List<String> bioPool, String? voiceStyle, double secretChance, String? partyId, List<String> places
});




}
/// @nodoc
class __$ArchetypeCopyWithImpl<$Res>
    implements _$ArchetypeCopyWith<$Res> {
  __$ArchetypeCopyWithImpl(this._self, this._then);

  final _Archetype _self;
  final $Res Function(_Archetype) _then;

/// Create a copy of Archetype
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? role = null,Object? tiers = null,Object? agenda = null,Object? prices = null,Object? fears = null,Object? incorruptible = null,Object? patience = null,Object? namePool = null,Object? bioPool = null,Object? voiceStyle = freezed,Object? secretChance = null,Object? partyId = freezed,Object? places = null,}) {
  return _then(_Archetype(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,tiers: null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,agenda: null == agenda ? _self._agenda : agenda // ignore: cast_nullable_to_non_nullable
as Map<String, int>,prices: null == prices ? _self._prices : prices // ignore: cast_nullable_to_non_nullable
as List<PriceDef>,fears: null == fears ? _self._fears : fears // ignore: cast_nullable_to_non_nullable
as List<String>,incorruptible: null == incorruptible ? _self.incorruptible : incorruptible // ignore: cast_nullable_to_non_nullable
as bool,patience: null == patience ? _self.patience : patience // ignore: cast_nullable_to_non_nullable
as int,namePool: null == namePool ? _self._namePool : namePool // ignore: cast_nullable_to_non_nullable
as List<NameEntry>,bioPool: null == bioPool ? _self._bioPool : bioPool // ignore: cast_nullable_to_non_nullable
as List<String>,voiceStyle: freezed == voiceStyle ? _self.voiceStyle : voiceStyle // ignore: cast_nullable_to_non_nullable
as String?,secretChance: null == secretChance ? _self.secretChance : secretChance // ignore: cast_nullable_to_non_nullable
as double,partyId: freezed == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String?,places: null == places ? _self._places : places // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$ClauseDef {

 String get id; String get title; String get text; List<int> get tiers; Map<Stat, double> get effects; Map<String, int> get tags; int get budgetCost; bool get isRider; String? get crisisTag;/// Set when the clause builds something somewhere (a site).
 SiteDef? get site;
/// Create a copy of ClauseDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClauseDefCopyWith<ClauseDef> get copyWith => _$ClauseDefCopyWithImpl<ClauseDef>(this as ClauseDef, _$identity);

  /// Serializes this ClauseDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ClauseDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClauseDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.text, _this.text) || other.text == _this.text)&&const DeepCollectionEquality().equals(other.tiers, _this.tiers)&&const DeepCollectionEquality().equals(other.effects, _this.effects)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.budgetCost, _this.budgetCost) || other.budgetCost == _this.budgetCost)&&(identical(other.isRider, _this.isRider) || other.isRider == _this.isRider)&&(identical(other.crisisTag, _this.crisisTag) || other.crisisTag == _this.crisisTag)&&(identical(other.site, _this.site) || other.site == _this.site));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ClauseDef;
  return Object.hash(runtimeType,_this.id,_this.title,_this.text,const DeepCollectionEquality().hash(_this.tiers),const DeepCollectionEquality().hash(_this.effects),const DeepCollectionEquality().hash(_this.tags),_this.budgetCost,_this.isRider,_this.crisisTag,_this.site);
}

@override
String toString() {
  final _this = this as ClauseDef;
  return 'ClauseDef(id: ${_this.id}, title: ${_this.title}, text: ${_this.text}, tiers: ${_this.tiers}, effects: ${_this.effects}, tags: ${_this.tags}, budgetCost: ${_this.budgetCost}, isRider: ${_this.isRider}, crisisTag: ${_this.crisisTag}, site: ${_this.site})';
}


}

/// @nodoc
abstract mixin class $ClauseDefCopyWith<$Res>  {
  factory $ClauseDefCopyWith(ClauseDef value, $Res Function(ClauseDef) _then) = _$ClauseDefCopyWithImpl;
@useResult
$Res call({
 String id, String title, String text, List<int> tiers, Map<Stat, double> effects, Map<String, int> tags, int budgetCost, bool isRider, String? crisisTag, SiteDef? site
});


$SiteDefCopyWith<$Res>? get site;

}
/// @nodoc
class _$ClauseDefCopyWithImpl<$Res>
    implements $ClauseDefCopyWith<$Res> {
  _$ClauseDefCopyWithImpl(this._self, this._then);

  final ClauseDef _self;
  final $Res Function(ClauseDef) _then;

/// Create a copy of ClauseDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? text = null,Object? tiers = null,Object? effects = null,Object? tags = null,Object? budgetCost = null,Object? isRider = null,Object? crisisTag = freezed,Object? site = freezed,}) {
  return _then(ClauseDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,effects: null == effects ? _self.effects : effects // ignore: cast_nullable_to_non_nullable
as Map<Stat, double>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as Map<String, int>,budgetCost: null == budgetCost ? _self.budgetCost : budgetCost // ignore: cast_nullable_to_non_nullable
as int,isRider: null == isRider ? _self.isRider : isRider // ignore: cast_nullable_to_non_nullable
as bool,crisisTag: freezed == crisisTag ? _self.crisisTag : crisisTag // ignore: cast_nullable_to_non_nullable
as String?,site: freezed == site ? _self.site : site // ignore: cast_nullable_to_non_nullable
as SiteDef?,
  ));
}
/// Create a copy of ClauseDef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SiteDefCopyWith<$Res>? get site {
    if (_self.site == null) {
    return null;
  }

  return $SiteDefCopyWith<$Res>(_self.site!, (value) {
    return _then(_self.copyWith(site: value));
  });
}
}


/// Adds pattern-matching-related methods to [ClauseDef].
extension ClauseDefPatterns on ClauseDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClauseDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClauseDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClauseDef value)  $default,){
final _that = this;
switch (_that) {
case _ClauseDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClauseDef value)?  $default,){
final _that = this;
switch (_that) {
case _ClauseDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String text,  List<int> tiers,  Map<Stat, double> effects,  Map<String, int> tags,  int budgetCost,  bool isRider,  String? crisisTag,  SiteDef? site)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClauseDef() when $default != null:
return $default(_that.id,_that.title,_that.text,_that.tiers,_that.effects,_that.tags,_that.budgetCost,_that.isRider,_that.crisisTag,_that.site);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String text,  List<int> tiers,  Map<Stat, double> effects,  Map<String, int> tags,  int budgetCost,  bool isRider,  String? crisisTag,  SiteDef? site)  $default,) {final _that = this;
switch (_that) {
case _ClauseDef():
return $default(_that.id,_that.title,_that.text,_that.tiers,_that.effects,_that.tags,_that.budgetCost,_that.isRider,_that.crisisTag,_that.site);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String text,  List<int> tiers,  Map<Stat, double> effects,  Map<String, int> tags,  int budgetCost,  bool isRider,  String? crisisTag,  SiteDef? site)?  $default,) {final _that = this;
switch (_that) {
case _ClauseDef() when $default != null:
return $default(_that.id,_that.title,_that.text,_that.tiers,_that.effects,_that.tags,_that.budgetCost,_that.isRider,_that.crisisTag,_that.site);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClauseDef implements ClauseDef {
  const _ClauseDef({required this.id, required this.title, required this.text,  List<int> tiers = const [1],  Map<Stat, double> effects = const {},  Map<String, int> tags = const {}, this.budgetCost = 0, this.isRider = false, this.crisisTag, this.site}): _tiers = tiers,_effects = effects,_tags = tags;
  factory _ClauseDef.fromJson(Map<String, dynamic> json) => _$ClauseDefFromJson(json);

@override final  String id;
@override final  String title;
@override final  String text;
 final  List<int> _tiers;
@override@JsonKey() List<int> get tiers {
  if (_tiers is EqualUnmodifiableListView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiers);
}

 final  Map<Stat, double> _effects;
@override@JsonKey() Map<Stat, double> get effects {
  if (_effects is EqualUnmodifiableMapView) return _effects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_effects);
}

 final  Map<String, int> _tags;
@override@JsonKey() Map<String, int> get tags {
  if (_tags is EqualUnmodifiableMapView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tags);
}

@override@JsonKey() final  int budgetCost;
@override@JsonKey() final  bool isRider;
@override final  String? crisisTag;
/// Set when the clause builds something somewhere (a site).
@override final  SiteDef? site;

/// Create a copy of ClauseDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClauseDefCopyWith<_ClauseDef> get copyWith => __$ClauseDefCopyWithImpl<_ClauseDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClauseDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClauseDef&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other.tiers, _tiers)&&const DeepCollectionEquality().equals(other.effects, _effects)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.budgetCost, budgetCost) || other.budgetCost == budgetCost)&&(identical(other.isRider, isRider) || other.isRider == isRider)&&(identical(other.crisisTag, crisisTag) || other.crisisTag == crisisTag)&&(identical(other.site, site) || other.site == site));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,text,const DeepCollectionEquality().hash(_tiers),const DeepCollectionEquality().hash(_effects),const DeepCollectionEquality().hash(_tags),budgetCost,isRider,crisisTag,site);
}

@override
String toString() {
    return 'ClauseDef(id: $id, title: $title, text: $text, tiers: $tiers, effects: $effects, tags: $tags, budgetCost: $budgetCost, isRider: $isRider, crisisTag: $crisisTag, site: $site)';
}


}

/// @nodoc
abstract mixin class _$ClauseDefCopyWith<$Res> implements $ClauseDefCopyWith<$Res> {
  factory _$ClauseDefCopyWith(_ClauseDef value, $Res Function(_ClauseDef) _then) = __$ClauseDefCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String text, List<int> tiers, Map<Stat, double> effects, Map<String, int> tags, int budgetCost, bool isRider, String? crisisTag, SiteDef? site
});


@override $SiteDefCopyWith<$Res>? get site;

}
/// @nodoc
class __$ClauseDefCopyWithImpl<$Res>
    implements _$ClauseDefCopyWith<$Res> {
  __$ClauseDefCopyWithImpl(this._self, this._then);

  final _ClauseDef _self;
  final $Res Function(_ClauseDef) _then;

/// Create a copy of ClauseDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? text = null,Object? tiers = null,Object? effects = null,Object? tags = null,Object? budgetCost = null,Object? isRider = null,Object? crisisTag = freezed,Object? site = freezed,}) {
  return _then(_ClauseDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,tiers: null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,effects: null == effects ? _self._effects : effects // ignore: cast_nullable_to_non_nullable
as Map<Stat, double>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as Map<String, int>,budgetCost: null == budgetCost ? _self.budgetCost : budgetCost // ignore: cast_nullable_to_non_nullable
as int,isRider: null == isRider ? _self.isRider : isRider // ignore: cast_nullable_to_non_nullable
as bool,crisisTag: freezed == crisisTag ? _self.crisisTag : crisisTag // ignore: cast_nullable_to_non_nullable
as String?,site: freezed == site ? _self.site : site // ignore: cast_nullable_to_non_nullable
as SiteDef?,
  ));
}

/// Create a copy of ClauseDef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SiteDefCopyWith<$Res>? get site {
    if (_self.site == null) {
    return null;
  }

  return $SiteDefCopyWith<$Res>(_self.site!, (value) {
    return _then(_self.copyWith(site: value));
  });
}
}


/// @nodoc
mixin _$BillTemplate {

 String get id; String get title; String get sponsor; List<int> get tiers; List<String> get clausePool; int get minClauses; int get maxClauses; int get publicSupport; String? get requiresEventTag;/// Tier 3 only: the party line, yes | no | free.
 String? get whip;
/// Create a copy of BillTemplate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BillTemplateCopyWith<BillTemplate> get copyWith => _$BillTemplateCopyWithImpl<BillTemplate>(this as BillTemplate, _$identity);

  /// Serializes this BillTemplate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BillTemplate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BillTemplate&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.sponsor, _this.sponsor) || other.sponsor == _this.sponsor)&&const DeepCollectionEquality().equals(other.tiers, _this.tiers)&&const DeepCollectionEquality().equals(other.clausePool, _this.clausePool)&&(identical(other.minClauses, _this.minClauses) || other.minClauses == _this.minClauses)&&(identical(other.maxClauses, _this.maxClauses) || other.maxClauses == _this.maxClauses)&&(identical(other.publicSupport, _this.publicSupport) || other.publicSupport == _this.publicSupport)&&(identical(other.requiresEventTag, _this.requiresEventTag) || other.requiresEventTag == _this.requiresEventTag)&&(identical(other.whip, _this.whip) || other.whip == _this.whip));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BillTemplate;
  return Object.hash(runtimeType,_this.id,_this.title,_this.sponsor,const DeepCollectionEquality().hash(_this.tiers),const DeepCollectionEquality().hash(_this.clausePool),_this.minClauses,_this.maxClauses,_this.publicSupport,_this.requiresEventTag,_this.whip);
}

@override
String toString() {
  final _this = this as BillTemplate;
  return 'BillTemplate(id: ${_this.id}, title: ${_this.title}, sponsor: ${_this.sponsor}, tiers: ${_this.tiers}, clausePool: ${_this.clausePool}, minClauses: ${_this.minClauses}, maxClauses: ${_this.maxClauses}, publicSupport: ${_this.publicSupport}, requiresEventTag: ${_this.requiresEventTag}, whip: ${_this.whip})';
}


}

/// @nodoc
abstract mixin class $BillTemplateCopyWith<$Res>  {
  factory $BillTemplateCopyWith(BillTemplate value, $Res Function(BillTemplate) _then) = _$BillTemplateCopyWithImpl;
@useResult
$Res call({
 String id, String title, String sponsor, List<int> tiers, List<String> clausePool, int minClauses, int maxClauses, int publicSupport, String? requiresEventTag, String? whip
});




}
/// @nodoc
class _$BillTemplateCopyWithImpl<$Res>
    implements $BillTemplateCopyWith<$Res> {
  _$BillTemplateCopyWithImpl(this._self, this._then);

  final BillTemplate _self;
  final $Res Function(BillTemplate) _then;

/// Create a copy of BillTemplate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? sponsor = null,Object? tiers = null,Object? clausePool = null,Object? minClauses = null,Object? maxClauses = null,Object? publicSupport = null,Object? requiresEventTag = freezed,Object? whip = freezed,}) {
  return _then(BillTemplate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sponsor: null == sponsor ? _self.sponsor : sponsor // ignore: cast_nullable_to_non_nullable
as String,tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,clausePool: null == clausePool ? _self.clausePool : clausePool // ignore: cast_nullable_to_non_nullable
as List<String>,minClauses: null == minClauses ? _self.minClauses : minClauses // ignore: cast_nullable_to_non_nullable
as int,maxClauses: null == maxClauses ? _self.maxClauses : maxClauses // ignore: cast_nullable_to_non_nullable
as int,publicSupport: null == publicSupport ? _self.publicSupport : publicSupport // ignore: cast_nullable_to_non_nullable
as int,requiresEventTag: freezed == requiresEventTag ? _self.requiresEventTag : requiresEventTag // ignore: cast_nullable_to_non_nullable
as String?,whip: freezed == whip ? _self.whip : whip // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BillTemplate].
extension BillTemplatePatterns on BillTemplate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BillTemplate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BillTemplate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BillTemplate value)  $default,){
final _that = this;
switch (_that) {
case _BillTemplate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BillTemplate value)?  $default,){
final _that = this;
switch (_that) {
case _BillTemplate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String sponsor,  List<int> tiers,  List<String> clausePool,  int minClauses,  int maxClauses,  int publicSupport,  String? requiresEventTag,  String? whip)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BillTemplate() when $default != null:
return $default(_that.id,_that.title,_that.sponsor,_that.tiers,_that.clausePool,_that.minClauses,_that.maxClauses,_that.publicSupport,_that.requiresEventTag,_that.whip);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String sponsor,  List<int> tiers,  List<String> clausePool,  int minClauses,  int maxClauses,  int publicSupport,  String? requiresEventTag,  String? whip)  $default,) {final _that = this;
switch (_that) {
case _BillTemplate():
return $default(_that.id,_that.title,_that.sponsor,_that.tiers,_that.clausePool,_that.minClauses,_that.maxClauses,_that.publicSupport,_that.requiresEventTag,_that.whip);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String sponsor,  List<int> tiers,  List<String> clausePool,  int minClauses,  int maxClauses,  int publicSupport,  String? requiresEventTag,  String? whip)?  $default,) {final _that = this;
switch (_that) {
case _BillTemplate() when $default != null:
return $default(_that.id,_that.title,_that.sponsor,_that.tiers,_that.clausePool,_that.minClauses,_that.maxClauses,_that.publicSupport,_that.requiresEventTag,_that.whip);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BillTemplate implements BillTemplate {
  const _BillTemplate({required this.id, required this.title, required this.sponsor,  List<int> tiers = const [1], required  List<String> clausePool, this.minClauses = 1, this.maxClauses = 5, this.publicSupport = 50, this.requiresEventTag, this.whip}): _tiers = tiers,_clausePool = clausePool;
  factory _BillTemplate.fromJson(Map<String, dynamic> json) => _$BillTemplateFromJson(json);

@override final  String id;
@override final  String title;
@override final  String sponsor;
 final  List<int> _tiers;
@override@JsonKey() List<int> get tiers {
  if (_tiers is EqualUnmodifiableListView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiers);
}

 final  List<String> _clausePool;
@override List<String> get clausePool {
  if (_clausePool is EqualUnmodifiableListView) return _clausePool;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clausePool);
}

@override@JsonKey() final  int minClauses;
@override@JsonKey() final  int maxClauses;
@override@JsonKey() final  int publicSupport;
@override final  String? requiresEventTag;
/// Tier 3 only: the party line, yes | no | free.
@override final  String? whip;

/// Create a copy of BillTemplate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BillTemplateCopyWith<_BillTemplate> get copyWith => __$BillTemplateCopyWithImpl<_BillTemplate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BillTemplateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BillTemplate&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.sponsor, sponsor) || other.sponsor == sponsor)&&const DeepCollectionEquality().equals(other.tiers, _tiers)&&const DeepCollectionEquality().equals(other.clausePool, _clausePool)&&(identical(other.minClauses, minClauses) || other.minClauses == minClauses)&&(identical(other.maxClauses, maxClauses) || other.maxClauses == maxClauses)&&(identical(other.publicSupport, publicSupport) || other.publicSupport == publicSupport)&&(identical(other.requiresEventTag, requiresEventTag) || other.requiresEventTag == requiresEventTag)&&(identical(other.whip, whip) || other.whip == whip));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,sponsor,const DeepCollectionEquality().hash(_tiers),const DeepCollectionEquality().hash(_clausePool),minClauses,maxClauses,publicSupport,requiresEventTag,whip);
}

@override
String toString() {
    return 'BillTemplate(id: $id, title: $title, sponsor: $sponsor, tiers: $tiers, clausePool: $clausePool, minClauses: $minClauses, maxClauses: $maxClauses, publicSupport: $publicSupport, requiresEventTag: $requiresEventTag, whip: $whip)';
}


}

/// @nodoc
abstract mixin class _$BillTemplateCopyWith<$Res> implements $BillTemplateCopyWith<$Res> {
  factory _$BillTemplateCopyWith(_BillTemplate value, $Res Function(_BillTemplate) _then) = __$BillTemplateCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String sponsor, List<int> tiers, List<String> clausePool, int minClauses, int maxClauses, int publicSupport, String? requiresEventTag, String? whip
});




}
/// @nodoc
class __$BillTemplateCopyWithImpl<$Res>
    implements _$BillTemplateCopyWith<$Res> {
  __$BillTemplateCopyWithImpl(this._self, this._then);

  final _BillTemplate _self;
  final $Res Function(_BillTemplate) _then;

/// Create a copy of BillTemplate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? sponsor = null,Object? tiers = null,Object? clausePool = null,Object? minClauses = null,Object? maxClauses = null,Object? publicSupport = null,Object? requiresEventTag = freezed,Object? whip = freezed,}) {
  return _then(_BillTemplate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sponsor: null == sponsor ? _self.sponsor : sponsor // ignore: cast_nullable_to_non_nullable
as String,tiers: null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,clausePool: null == clausePool ? _self._clausePool : clausePool // ignore: cast_nullable_to_non_nullable
as List<String>,minClauses: null == minClauses ? _self.minClauses : minClauses // ignore: cast_nullable_to_non_nullable
as int,maxClauses: null == maxClauses ? _self.maxClauses : maxClauses // ignore: cast_nullable_to_non_nullable
as int,publicSupport: null == publicSupport ? _self.publicSupport : publicSupport // ignore: cast_nullable_to_non_nullable
as int,requiresEventTag: freezed == requiresEventTag ? _self.requiresEventTag : requiresEventTag // ignore: cast_nullable_to_non_nullable
as String?,whip: freezed == whip ? _self.whip : whip // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$EventDef {

 String get id; String get title; String get text; List<int> get tiers; double get baseWeight; Map<Stat, double> get weightIfBelow; Map<Stat, double> get weightIfAbove; Map<Stat, double> get statEffects; int get opinionDelta; String? get crisisTag; String? get spawnsBillTemplateId;
/// Create a copy of EventDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventDefCopyWith<EventDef> get copyWith => _$EventDefCopyWithImpl<EventDef>(this as EventDef, _$identity);

  /// Serializes this EventDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EventDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.text, _this.text) || other.text == _this.text)&&const DeepCollectionEquality().equals(other.tiers, _this.tiers)&&(identical(other.baseWeight, _this.baseWeight) || other.baseWeight == _this.baseWeight)&&const DeepCollectionEquality().equals(other.weightIfBelow, _this.weightIfBelow)&&const DeepCollectionEquality().equals(other.weightIfAbove, _this.weightIfAbove)&&const DeepCollectionEquality().equals(other.statEffects, _this.statEffects)&&(identical(other.opinionDelta, _this.opinionDelta) || other.opinionDelta == _this.opinionDelta)&&(identical(other.crisisTag, _this.crisisTag) || other.crisisTag == _this.crisisTag)&&(identical(other.spawnsBillTemplateId, _this.spawnsBillTemplateId) || other.spawnsBillTemplateId == _this.spawnsBillTemplateId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EventDef;
  return Object.hash(runtimeType,_this.id,_this.title,_this.text,const DeepCollectionEquality().hash(_this.tiers),_this.baseWeight,const DeepCollectionEquality().hash(_this.weightIfBelow),const DeepCollectionEquality().hash(_this.weightIfAbove),const DeepCollectionEquality().hash(_this.statEffects),_this.opinionDelta,_this.crisisTag,_this.spawnsBillTemplateId);
}

@override
String toString() {
  final _this = this as EventDef;
  return 'EventDef(id: ${_this.id}, title: ${_this.title}, text: ${_this.text}, tiers: ${_this.tiers}, baseWeight: ${_this.baseWeight}, weightIfBelow: ${_this.weightIfBelow}, weightIfAbove: ${_this.weightIfAbove}, statEffects: ${_this.statEffects}, opinionDelta: ${_this.opinionDelta}, crisisTag: ${_this.crisisTag}, spawnsBillTemplateId: ${_this.spawnsBillTemplateId})';
}


}

/// @nodoc
abstract mixin class $EventDefCopyWith<$Res>  {
  factory $EventDefCopyWith(EventDef value, $Res Function(EventDef) _then) = _$EventDefCopyWithImpl;
@useResult
$Res call({
 String id, String title, String text, List<int> tiers, double baseWeight, Map<Stat, double> weightIfBelow, Map<Stat, double> weightIfAbove, Map<Stat, double> statEffects, int opinionDelta, String? crisisTag, String? spawnsBillTemplateId
});




}
/// @nodoc
class _$EventDefCopyWithImpl<$Res>
    implements $EventDefCopyWith<$Res> {
  _$EventDefCopyWithImpl(this._self, this._then);

  final EventDef _self;
  final $Res Function(EventDef) _then;

/// Create a copy of EventDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? text = null,Object? tiers = null,Object? baseWeight = null,Object? weightIfBelow = null,Object? weightIfAbove = null,Object? statEffects = null,Object? opinionDelta = null,Object? crisisTag = freezed,Object? spawnsBillTemplateId = freezed,}) {
  return _then(EventDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,baseWeight: null == baseWeight ? _self.baseWeight : baseWeight // ignore: cast_nullable_to_non_nullable
as double,weightIfBelow: null == weightIfBelow ? _self.weightIfBelow : weightIfBelow // ignore: cast_nullable_to_non_nullable
as Map<Stat, double>,weightIfAbove: null == weightIfAbove ? _self.weightIfAbove : weightIfAbove // ignore: cast_nullable_to_non_nullable
as Map<Stat, double>,statEffects: null == statEffects ? _self.statEffects : statEffects // ignore: cast_nullable_to_non_nullable
as Map<Stat, double>,opinionDelta: null == opinionDelta ? _self.opinionDelta : opinionDelta // ignore: cast_nullable_to_non_nullable
as int,crisisTag: freezed == crisisTag ? _self.crisisTag : crisisTag // ignore: cast_nullable_to_non_nullable
as String?,spawnsBillTemplateId: freezed == spawnsBillTemplateId ? _self.spawnsBillTemplateId : spawnsBillTemplateId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EventDef].
extension EventDefPatterns on EventDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventDef value)  $default,){
final _that = this;
switch (_that) {
case _EventDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventDef value)?  $default,){
final _that = this;
switch (_that) {
case _EventDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String text,  List<int> tiers,  double baseWeight,  Map<Stat, double> weightIfBelow,  Map<Stat, double> weightIfAbove,  Map<Stat, double> statEffects,  int opinionDelta,  String? crisisTag,  String? spawnsBillTemplateId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventDef() when $default != null:
return $default(_that.id,_that.title,_that.text,_that.tiers,_that.baseWeight,_that.weightIfBelow,_that.weightIfAbove,_that.statEffects,_that.opinionDelta,_that.crisisTag,_that.spawnsBillTemplateId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String text,  List<int> tiers,  double baseWeight,  Map<Stat, double> weightIfBelow,  Map<Stat, double> weightIfAbove,  Map<Stat, double> statEffects,  int opinionDelta,  String? crisisTag,  String? spawnsBillTemplateId)  $default,) {final _that = this;
switch (_that) {
case _EventDef():
return $default(_that.id,_that.title,_that.text,_that.tiers,_that.baseWeight,_that.weightIfBelow,_that.weightIfAbove,_that.statEffects,_that.opinionDelta,_that.crisisTag,_that.spawnsBillTemplateId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String text,  List<int> tiers,  double baseWeight,  Map<Stat, double> weightIfBelow,  Map<Stat, double> weightIfAbove,  Map<Stat, double> statEffects,  int opinionDelta,  String? crisisTag,  String? spawnsBillTemplateId)?  $default,) {final _that = this;
switch (_that) {
case _EventDef() when $default != null:
return $default(_that.id,_that.title,_that.text,_that.tiers,_that.baseWeight,_that.weightIfBelow,_that.weightIfAbove,_that.statEffects,_that.opinionDelta,_that.crisisTag,_that.spawnsBillTemplateId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EventDef implements EventDef {
  const _EventDef({required this.id, required this.title, required this.text,  List<int> tiers = const [1], this.baseWeight = 1.0,  Map<Stat, double> weightIfBelow = const {},  Map<Stat, double> weightIfAbove = const {},  Map<Stat, double> statEffects = const {}, this.opinionDelta = 0, this.crisisTag, this.spawnsBillTemplateId}): _tiers = tiers,_weightIfBelow = weightIfBelow,_weightIfAbove = weightIfAbove,_statEffects = statEffects;
  factory _EventDef.fromJson(Map<String, dynamic> json) => _$EventDefFromJson(json);

@override final  String id;
@override final  String title;
@override final  String text;
 final  List<int> _tiers;
@override@JsonKey() List<int> get tiers {
  if (_tiers is EqualUnmodifiableListView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiers);
}

@override@JsonKey() final  double baseWeight;
 final  Map<Stat, double> _weightIfBelow;
@override@JsonKey() Map<Stat, double> get weightIfBelow {
  if (_weightIfBelow is EqualUnmodifiableMapView) return _weightIfBelow;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_weightIfBelow);
}

 final  Map<Stat, double> _weightIfAbove;
@override@JsonKey() Map<Stat, double> get weightIfAbove {
  if (_weightIfAbove is EqualUnmodifiableMapView) return _weightIfAbove;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_weightIfAbove);
}

 final  Map<Stat, double> _statEffects;
@override@JsonKey() Map<Stat, double> get statEffects {
  if (_statEffects is EqualUnmodifiableMapView) return _statEffects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_statEffects);
}

@override@JsonKey() final  int opinionDelta;
@override final  String? crisisTag;
@override final  String? spawnsBillTemplateId;

/// Create a copy of EventDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventDefCopyWith<_EventDef> get copyWith => __$EventDefCopyWithImpl<_EventDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EventDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventDef&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other.tiers, _tiers)&&(identical(other.baseWeight, baseWeight) || other.baseWeight == baseWeight)&&const DeepCollectionEquality().equals(other.weightIfBelow, _weightIfBelow)&&const DeepCollectionEquality().equals(other.weightIfAbove, _weightIfAbove)&&const DeepCollectionEquality().equals(other.statEffects, _statEffects)&&(identical(other.opinionDelta, opinionDelta) || other.opinionDelta == opinionDelta)&&(identical(other.crisisTag, crisisTag) || other.crisisTag == crisisTag)&&(identical(other.spawnsBillTemplateId, spawnsBillTemplateId) || other.spawnsBillTemplateId == spawnsBillTemplateId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,text,const DeepCollectionEquality().hash(_tiers),baseWeight,const DeepCollectionEquality().hash(_weightIfBelow),const DeepCollectionEquality().hash(_weightIfAbove),const DeepCollectionEquality().hash(_statEffects),opinionDelta,crisisTag,spawnsBillTemplateId);
}

@override
String toString() {
    return 'EventDef(id: $id, title: $title, text: $text, tiers: $tiers, baseWeight: $baseWeight, weightIfBelow: $weightIfBelow, weightIfAbove: $weightIfAbove, statEffects: $statEffects, opinionDelta: $opinionDelta, crisisTag: $crisisTag, spawnsBillTemplateId: $spawnsBillTemplateId)';
}


}

/// @nodoc
abstract mixin class _$EventDefCopyWith<$Res> implements $EventDefCopyWith<$Res> {
  factory _$EventDefCopyWith(_EventDef value, $Res Function(_EventDef) _then) = __$EventDefCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String text, List<int> tiers, double baseWeight, Map<Stat, double> weightIfBelow, Map<Stat, double> weightIfAbove, Map<Stat, double> statEffects, int opinionDelta, String? crisisTag, String? spawnsBillTemplateId
});




}
/// @nodoc
class __$EventDefCopyWithImpl<$Res>
    implements _$EventDefCopyWith<$Res> {
  __$EventDefCopyWithImpl(this._self, this._then);

  final _EventDef _self;
  final $Res Function(_EventDef) _then;

/// Create a copy of EventDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? text = null,Object? tiers = null,Object? baseWeight = null,Object? weightIfBelow = null,Object? weightIfAbove = null,Object? statEffects = null,Object? opinionDelta = null,Object? crisisTag = freezed,Object? spawnsBillTemplateId = freezed,}) {
  return _then(_EventDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,tiers: null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,baseWeight: null == baseWeight ? _self.baseWeight : baseWeight // ignore: cast_nullable_to_non_nullable
as double,weightIfBelow: null == weightIfBelow ? _self._weightIfBelow : weightIfBelow // ignore: cast_nullable_to_non_nullable
as Map<Stat, double>,weightIfAbove: null == weightIfAbove ? _self._weightIfAbove : weightIfAbove // ignore: cast_nullable_to_non_nullable
as Map<Stat, double>,statEffects: null == statEffects ? _self._statEffects : statEffects // ignore: cast_nullable_to_non_nullable
as Map<Stat, double>,opinionDelta: null == opinionDelta ? _self.opinionDelta : opinionDelta // ignore: cast_nullable_to_non_nullable
as int,crisisTag: freezed == crisisTag ? _self.crisisTag : crisisTag // ignore: cast_nullable_to_non_nullable
as String?,spawnsBillTemplateId: freezed == spawnsBillTemplateId ? _self.spawnsBillTemplateId : spawnsBillTemplateId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DonorDef {

 String get id; String get archetypeId; List<int> get tiers; int get amount; bool get strings; bool get dirty; String? get demandTag;/// The [FactionDef] this donor belongs to (tier 2+).
 String? get factionId;
/// Create a copy of DonorDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DonorDefCopyWith<DonorDef> get copyWith => _$DonorDefCopyWithImpl<DonorDef>(this as DonorDef, _$identity);

  /// Serializes this DonorDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DonorDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DonorDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.archetypeId, _this.archetypeId) || other.archetypeId == _this.archetypeId)&&const DeepCollectionEquality().equals(other.tiers, _this.tiers)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.strings, _this.strings) || other.strings == _this.strings)&&(identical(other.dirty, _this.dirty) || other.dirty == _this.dirty)&&(identical(other.demandTag, _this.demandTag) || other.demandTag == _this.demandTag)&&(identical(other.factionId, _this.factionId) || other.factionId == _this.factionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DonorDef;
  return Object.hash(runtimeType,_this.id,_this.archetypeId,const DeepCollectionEquality().hash(_this.tiers),_this.amount,_this.strings,_this.dirty,_this.demandTag,_this.factionId);
}

@override
String toString() {
  final _this = this as DonorDef;
  return 'DonorDef(id: ${_this.id}, archetypeId: ${_this.archetypeId}, tiers: ${_this.tiers}, amount: ${_this.amount}, strings: ${_this.strings}, dirty: ${_this.dirty}, demandTag: ${_this.demandTag}, factionId: ${_this.factionId})';
}


}

/// @nodoc
abstract mixin class $DonorDefCopyWith<$Res>  {
  factory $DonorDefCopyWith(DonorDef value, $Res Function(DonorDef) _then) = _$DonorDefCopyWithImpl;
@useResult
$Res call({
 String id, String archetypeId, List<int> tiers, int amount, bool strings, bool dirty, String? demandTag, String? factionId
});




}
/// @nodoc
class _$DonorDefCopyWithImpl<$Res>
    implements $DonorDefCopyWith<$Res> {
  _$DonorDefCopyWithImpl(this._self, this._then);

  final DonorDef _self;
  final $Res Function(DonorDef) _then;

/// Create a copy of DonorDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? archetypeId = null,Object? tiers = null,Object? amount = null,Object? strings = null,Object? dirty = null,Object? demandTag = freezed,Object? factionId = freezed,}) {
  return _then(DonorDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,archetypeId: null == archetypeId ? _self.archetypeId : archetypeId // ignore: cast_nullable_to_non_nullable
as String,tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,strings: null == strings ? _self.strings : strings // ignore: cast_nullable_to_non_nullable
as bool,dirty: null == dirty ? _self.dirty : dirty // ignore: cast_nullable_to_non_nullable
as bool,demandTag: freezed == demandTag ? _self.demandTag : demandTag // ignore: cast_nullable_to_non_nullable
as String?,factionId: freezed == factionId ? _self.factionId : factionId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DonorDef].
extension DonorDefPatterns on DonorDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DonorDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DonorDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DonorDef value)  $default,){
final _that = this;
switch (_that) {
case _DonorDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DonorDef value)?  $default,){
final _that = this;
switch (_that) {
case _DonorDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String archetypeId,  List<int> tiers,  int amount,  bool strings,  bool dirty,  String? demandTag,  String? factionId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DonorDef() when $default != null:
return $default(_that.id,_that.archetypeId,_that.tiers,_that.amount,_that.strings,_that.dirty,_that.demandTag,_that.factionId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String archetypeId,  List<int> tiers,  int amount,  bool strings,  bool dirty,  String? demandTag,  String? factionId)  $default,) {final _that = this;
switch (_that) {
case _DonorDef():
return $default(_that.id,_that.archetypeId,_that.tiers,_that.amount,_that.strings,_that.dirty,_that.demandTag,_that.factionId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String archetypeId,  List<int> tiers,  int amount,  bool strings,  bool dirty,  String? demandTag,  String? factionId)?  $default,) {final _that = this;
switch (_that) {
case _DonorDef() when $default != null:
return $default(_that.id,_that.archetypeId,_that.tiers,_that.amount,_that.strings,_that.dirty,_that.demandTag,_that.factionId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DonorDef implements DonorDef {
  const _DonorDef({required this.id, required this.archetypeId,  List<int> tiers = const [1], required this.amount, this.strings = false, this.dirty = false, this.demandTag, this.factionId}): _tiers = tiers;
  factory _DonorDef.fromJson(Map<String, dynamic> json) => _$DonorDefFromJson(json);

@override final  String id;
@override final  String archetypeId;
 final  List<int> _tiers;
@override@JsonKey() List<int> get tiers {
  if (_tiers is EqualUnmodifiableListView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiers);
}

@override final  int amount;
@override@JsonKey() final  bool strings;
@override@JsonKey() final  bool dirty;
@override final  String? demandTag;
/// The [FactionDef] this donor belongs to (tier 2+).
@override final  String? factionId;

/// Create a copy of DonorDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DonorDefCopyWith<_DonorDef> get copyWith => __$DonorDefCopyWithImpl<_DonorDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DonorDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DonorDef&&(identical(other.id, id) || other.id == id)&&(identical(other.archetypeId, archetypeId) || other.archetypeId == archetypeId)&&const DeepCollectionEquality().equals(other.tiers, _tiers)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.strings, strings) || other.strings == strings)&&(identical(other.dirty, dirty) || other.dirty == dirty)&&(identical(other.demandTag, demandTag) || other.demandTag == demandTag)&&(identical(other.factionId, factionId) || other.factionId == factionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,archetypeId,const DeepCollectionEquality().hash(_tiers),amount,strings,dirty,demandTag,factionId);
}

@override
String toString() {
    return 'DonorDef(id: $id, archetypeId: $archetypeId, tiers: $tiers, amount: $amount, strings: $strings, dirty: $dirty, demandTag: $demandTag, factionId: $factionId)';
}


}

/// @nodoc
abstract mixin class _$DonorDefCopyWith<$Res> implements $DonorDefCopyWith<$Res> {
  factory _$DonorDefCopyWith(_DonorDef value, $Res Function(_DonorDef) _then) = __$DonorDefCopyWithImpl;
@override @useResult
$Res call({
 String id, String archetypeId, List<int> tiers, int amount, bool strings, bool dirty, String? demandTag, String? factionId
});




}
/// @nodoc
class __$DonorDefCopyWithImpl<$Res>
    implements _$DonorDefCopyWith<$Res> {
  __$DonorDefCopyWithImpl(this._self, this._then);

  final _DonorDef _self;
  final $Res Function(_DonorDef) _then;

/// Create a copy of DonorDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? archetypeId = null,Object? tiers = null,Object? amount = null,Object? strings = null,Object? dirty = null,Object? demandTag = freezed,Object? factionId = freezed,}) {
  return _then(_DonorDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,archetypeId: null == archetypeId ? _self.archetypeId : archetypeId // ignore: cast_nullable_to_non_nullable
as String,tiers: null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,strings: null == strings ? _self.strings : strings // ignore: cast_nullable_to_non_nullable
as bool,dirty: null == dirty ? _self.dirty : dirty // ignore: cast_nullable_to_non_nullable
as bool,demandTag: freezed == demandTag ? _self.demandTag : demandTag // ignore: cast_nullable_to_non_nullable
as String?,factionId: freezed == factionId ? _self.factionId : factionId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CampaignDef {

 String get id; String get title; int get cost; List<int> get tiers; int get opinionDelta; int get billSupportDelta; bool get tv;
/// Create a copy of CampaignDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CampaignDefCopyWith<CampaignDef> get copyWith => _$CampaignDefCopyWithImpl<CampaignDef>(this as CampaignDef, _$identity);

  /// Serializes this CampaignDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CampaignDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CampaignDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.cost, _this.cost) || other.cost == _this.cost)&&const DeepCollectionEquality().equals(other.tiers, _this.tiers)&&(identical(other.opinionDelta, _this.opinionDelta) || other.opinionDelta == _this.opinionDelta)&&(identical(other.billSupportDelta, _this.billSupportDelta) || other.billSupportDelta == _this.billSupportDelta)&&(identical(other.tv, _this.tv) || other.tv == _this.tv));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CampaignDef;
  return Object.hash(runtimeType,_this.id,_this.title,_this.cost,const DeepCollectionEquality().hash(_this.tiers),_this.opinionDelta,_this.billSupportDelta,_this.tv);
}

@override
String toString() {
  final _this = this as CampaignDef;
  return 'CampaignDef(id: ${_this.id}, title: ${_this.title}, cost: ${_this.cost}, tiers: ${_this.tiers}, opinionDelta: ${_this.opinionDelta}, billSupportDelta: ${_this.billSupportDelta}, tv: ${_this.tv})';
}


}

/// @nodoc
abstract mixin class $CampaignDefCopyWith<$Res>  {
  factory $CampaignDefCopyWith(CampaignDef value, $Res Function(CampaignDef) _then) = _$CampaignDefCopyWithImpl;
@useResult
$Res call({
 String id, String title, int cost, List<int> tiers, int opinionDelta, int billSupportDelta, bool tv
});




}
/// @nodoc
class _$CampaignDefCopyWithImpl<$Res>
    implements $CampaignDefCopyWith<$Res> {
  _$CampaignDefCopyWithImpl(this._self, this._then);

  final CampaignDef _self;
  final $Res Function(CampaignDef) _then;

/// Create a copy of CampaignDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? cost = null,Object? tiers = null,Object? opinionDelta = null,Object? billSupportDelta = null,Object? tv = null,}) {
  return _then(CampaignDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as int,tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,opinionDelta: null == opinionDelta ? _self.opinionDelta : opinionDelta // ignore: cast_nullable_to_non_nullable
as int,billSupportDelta: null == billSupportDelta ? _self.billSupportDelta : billSupportDelta // ignore: cast_nullable_to_non_nullable
as int,tv: null == tv ? _self.tv : tv // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CampaignDef].
extension CampaignDefPatterns on CampaignDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CampaignDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CampaignDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CampaignDef value)  $default,){
final _that = this;
switch (_that) {
case _CampaignDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CampaignDef value)?  $default,){
final _that = this;
switch (_that) {
case _CampaignDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  int cost,  List<int> tiers,  int opinionDelta,  int billSupportDelta,  bool tv)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CampaignDef() when $default != null:
return $default(_that.id,_that.title,_that.cost,_that.tiers,_that.opinionDelta,_that.billSupportDelta,_that.tv);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  int cost,  List<int> tiers,  int opinionDelta,  int billSupportDelta,  bool tv)  $default,) {final _that = this;
switch (_that) {
case _CampaignDef():
return $default(_that.id,_that.title,_that.cost,_that.tiers,_that.opinionDelta,_that.billSupportDelta,_that.tv);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  int cost,  List<int> tiers,  int opinionDelta,  int billSupportDelta,  bool tv)?  $default,) {final _that = this;
switch (_that) {
case _CampaignDef() when $default != null:
return $default(_that.id,_that.title,_that.cost,_that.tiers,_that.opinionDelta,_that.billSupportDelta,_that.tv);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CampaignDef implements CampaignDef {
  const _CampaignDef({required this.id, required this.title, required this.cost,  List<int> tiers = const [1], this.opinionDelta = 0, this.billSupportDelta = 0, this.tv = false}): _tiers = tiers;
  factory _CampaignDef.fromJson(Map<String, dynamic> json) => _$CampaignDefFromJson(json);

@override final  String id;
@override final  String title;
@override final  int cost;
 final  List<int> _tiers;
@override@JsonKey() List<int> get tiers {
  if (_tiers is EqualUnmodifiableListView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiers);
}

@override@JsonKey() final  int opinionDelta;
@override@JsonKey() final  int billSupportDelta;
@override@JsonKey() final  bool tv;

/// Create a copy of CampaignDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CampaignDefCopyWith<_CampaignDef> get copyWith => __$CampaignDefCopyWithImpl<_CampaignDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CampaignDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CampaignDef&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.cost, cost) || other.cost == cost)&&const DeepCollectionEquality().equals(other.tiers, _tiers)&&(identical(other.opinionDelta, opinionDelta) || other.opinionDelta == opinionDelta)&&(identical(other.billSupportDelta, billSupportDelta) || other.billSupportDelta == billSupportDelta)&&(identical(other.tv, tv) || other.tv == tv));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,cost,const DeepCollectionEquality().hash(_tiers),opinionDelta,billSupportDelta,tv);
}

@override
String toString() {
    return 'CampaignDef(id: $id, title: $title, cost: $cost, tiers: $tiers, opinionDelta: $opinionDelta, billSupportDelta: $billSupportDelta, tv: $tv)';
}


}

/// @nodoc
abstract mixin class _$CampaignDefCopyWith<$Res> implements $CampaignDefCopyWith<$Res> {
  factory _$CampaignDefCopyWith(_CampaignDef value, $Res Function(_CampaignDef) _then) = __$CampaignDefCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, int cost, List<int> tiers, int opinionDelta, int billSupportDelta, bool tv
});




}
/// @nodoc
class __$CampaignDefCopyWithImpl<$Res>
    implements _$CampaignDefCopyWith<$Res> {
  __$CampaignDefCopyWithImpl(this._self, this._then);

  final _CampaignDef _self;
  final $Res Function(_CampaignDef) _then;

/// Create a copy of CampaignDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? cost = null,Object? tiers = null,Object? opinionDelta = null,Object? billSupportDelta = null,Object? tv = null,}) {
  return _then(_CampaignDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as int,tiers: null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,opinionDelta: null == opinionDelta ? _self.opinionDelta : opinionDelta // ignore: cast_nullable_to_non_nullable
as int,billSupportDelta: null == billSupportDelta ? _self.billSupportDelta : billSupportDelta // ignore: cast_nullable_to_non_nullable
as int,tv: null == tv ? _self.tv : tv // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SecretDef {

 String get id; String get text; int get severity; List<int> get tiers;
/// Create a copy of SecretDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecretDefCopyWith<SecretDef> get copyWith => _$SecretDefCopyWithImpl<SecretDef>(this as SecretDef, _$identity);

  /// Serializes this SecretDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SecretDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecretDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&const DeepCollectionEquality().equals(other.tiers, _this.tiers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SecretDef;
  return Object.hash(runtimeType,_this.id,_this.text,_this.severity,const DeepCollectionEquality().hash(_this.tiers));
}

@override
String toString() {
  final _this = this as SecretDef;
  return 'SecretDef(id: ${_this.id}, text: ${_this.text}, severity: ${_this.severity}, tiers: ${_this.tiers})';
}


}

/// @nodoc
abstract mixin class $SecretDefCopyWith<$Res>  {
  factory $SecretDefCopyWith(SecretDef value, $Res Function(SecretDef) _then) = _$SecretDefCopyWithImpl;
@useResult
$Res call({
 String id, String text, int severity, List<int> tiers
});




}
/// @nodoc
class _$SecretDefCopyWithImpl<$Res>
    implements $SecretDefCopyWith<$Res> {
  _$SecretDefCopyWithImpl(this._self, this._then);

  final SecretDef _self;
  final $Res Function(SecretDef) _then;

/// Create a copy of SecretDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? text = null,Object? severity = null,Object? tiers = null,}) {
  return _then(SecretDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as int,tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [SecretDef].
extension SecretDefPatterns on SecretDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecretDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecretDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecretDef value)  $default,){
final _that = this;
switch (_that) {
case _SecretDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecretDef value)?  $default,){
final _that = this;
switch (_that) {
case _SecretDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String text,  int severity,  List<int> tiers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecretDef() when $default != null:
return $default(_that.id,_that.text,_that.severity,_that.tiers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String text,  int severity,  List<int> tiers)  $default,) {final _that = this;
switch (_that) {
case _SecretDef():
return $default(_that.id,_that.text,_that.severity,_that.tiers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String text,  int severity,  List<int> tiers)?  $default,) {final _that = this;
switch (_that) {
case _SecretDef() when $default != null:
return $default(_that.id,_that.text,_that.severity,_that.tiers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SecretDef implements SecretDef {
  const _SecretDef({required this.id, required this.text, required this.severity,  List<int> tiers = const [1]}): _tiers = tiers;
  factory _SecretDef.fromJson(Map<String, dynamic> json) => _$SecretDefFromJson(json);

@override final  String id;
@override final  String text;
@override final  int severity;
 final  List<int> _tiers;
@override@JsonKey() List<int> get tiers {
  if (_tiers is EqualUnmodifiableListView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiers);
}


/// Create a copy of SecretDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecretDefCopyWith<_SecretDef> get copyWith => __$SecretDefCopyWithImpl<_SecretDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SecretDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecretDef&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text)&&(identical(other.severity, severity) || other.severity == severity)&&const DeepCollectionEquality().equals(other.tiers, _tiers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,text,severity,const DeepCollectionEquality().hash(_tiers));
}

@override
String toString() {
    return 'SecretDef(id: $id, text: $text, severity: $severity, tiers: $tiers)';
}


}

/// @nodoc
abstract mixin class _$SecretDefCopyWith<$Res> implements $SecretDefCopyWith<$Res> {
  factory _$SecretDefCopyWith(_SecretDef value, $Res Function(_SecretDef) _then) = __$SecretDefCopyWithImpl;
@override @useResult
$Res call({
 String id, String text, int severity, List<int> tiers
});




}
/// @nodoc
class __$SecretDefCopyWithImpl<$Res>
    implements _$SecretDefCopyWith<$Res> {
  __$SecretDefCopyWithImpl(this._self, this._then);

  final _SecretDef _self;
  final $Res Function(_SecretDef) _then;

/// Create a copy of SecretDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,Object? severity = null,Object? tiers = null,}) {
  return _then(_SecretDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as int,tiers: null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}


/// @nodoc
mixin _$FactionDef {

 String get id; String get title; Map<String, int> get agenda; List<String> get donorIds;
/// Create a copy of FactionDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FactionDefCopyWith<FactionDef> get copyWith => _$FactionDefCopyWithImpl<FactionDef>(this as FactionDef, _$identity);

  /// Serializes this FactionDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FactionDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FactionDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&const DeepCollectionEquality().equals(other.agenda, _this.agenda)&&const DeepCollectionEquality().equals(other.donorIds, _this.donorIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FactionDef;
  return Object.hash(runtimeType,_this.id,_this.title,const DeepCollectionEquality().hash(_this.agenda),const DeepCollectionEquality().hash(_this.donorIds));
}

@override
String toString() {
  final _this = this as FactionDef;
  return 'FactionDef(id: ${_this.id}, title: ${_this.title}, agenda: ${_this.agenda}, donorIds: ${_this.donorIds})';
}


}

/// @nodoc
abstract mixin class $FactionDefCopyWith<$Res>  {
  factory $FactionDefCopyWith(FactionDef value, $Res Function(FactionDef) _then) = _$FactionDefCopyWithImpl;
@useResult
$Res call({
 String id, String title, Map<String, int> agenda, List<String> donorIds
});




}
/// @nodoc
class _$FactionDefCopyWithImpl<$Res>
    implements $FactionDefCopyWith<$Res> {
  _$FactionDefCopyWithImpl(this._self, this._then);

  final FactionDef _self;
  final $Res Function(FactionDef) _then;

/// Create a copy of FactionDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? agenda = null,Object? donorIds = null,}) {
  return _then(FactionDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,agenda: null == agenda ? _self.agenda : agenda // ignore: cast_nullable_to_non_nullable
as Map<String, int>,donorIds: null == donorIds ? _self.donorIds : donorIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [FactionDef].
extension FactionDefPatterns on FactionDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FactionDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FactionDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FactionDef value)  $default,){
final _that = this;
switch (_that) {
case _FactionDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FactionDef value)?  $default,){
final _that = this;
switch (_that) {
case _FactionDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  Map<String, int> agenda,  List<String> donorIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FactionDef() when $default != null:
return $default(_that.id,_that.title,_that.agenda,_that.donorIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  Map<String, int> agenda,  List<String> donorIds)  $default,) {final _that = this;
switch (_that) {
case _FactionDef():
return $default(_that.id,_that.title,_that.agenda,_that.donorIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  Map<String, int> agenda,  List<String> donorIds)?  $default,) {final _that = this;
switch (_that) {
case _FactionDef() when $default != null:
return $default(_that.id,_that.title,_that.agenda,_that.donorIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FactionDef implements FactionDef {
  const _FactionDef({required this.id, required this.title,  Map<String, int> agenda = const {},  List<String> donorIds = const []}): _agenda = agenda,_donorIds = donorIds;
  factory _FactionDef.fromJson(Map<String, dynamic> json) => _$FactionDefFromJson(json);

@override final  String id;
@override final  String title;
 final  Map<String, int> _agenda;
@override@JsonKey() Map<String, int> get agenda {
  if (_agenda is EqualUnmodifiableMapView) return _agenda;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_agenda);
}

 final  List<String> _donorIds;
@override@JsonKey() List<String> get donorIds {
  if (_donorIds is EqualUnmodifiableListView) return _donorIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_donorIds);
}


/// Create a copy of FactionDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FactionDefCopyWith<_FactionDef> get copyWith => __$FactionDefCopyWithImpl<_FactionDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FactionDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FactionDef&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.agenda, _agenda)&&const DeepCollectionEquality().equals(other.donorIds, _donorIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(_agenda),const DeepCollectionEquality().hash(_donorIds));
}

@override
String toString() {
    return 'FactionDef(id: $id, title: $title, agenda: $agenda, donorIds: $donorIds)';
}


}

/// @nodoc
abstract mixin class _$FactionDefCopyWith<$Res> implements $FactionDefCopyWith<$Res> {
  factory _$FactionDefCopyWith(_FactionDef value, $Res Function(_FactionDef) _then) = __$FactionDefCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, Map<String, int> agenda, List<String> donorIds
});




}
/// @nodoc
class __$FactionDefCopyWithImpl<$Res>
    implements _$FactionDefCopyWith<$Res> {
  __$FactionDefCopyWithImpl(this._self, this._then);

  final _FactionDef _self;
  final $Res Function(_FactionDef) _then;

/// Create a copy of FactionDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? agenda = null,Object? donorIds = null,}) {
  return _then(_FactionDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,agenda: null == agenda ? _self._agenda : agenda // ignore: cast_nullable_to_non_nullable
as Map<String, int>,donorIds: null == donorIds ? _self._donorIds : donorIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$PartyDef {

 String get id; String get title; Map<String, int> get agenda;
/// Create a copy of PartyDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PartyDefCopyWith<PartyDef> get copyWith => _$PartyDefCopyWithImpl<PartyDef>(this as PartyDef, _$identity);

  /// Serializes this PartyDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PartyDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PartyDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&const DeepCollectionEquality().equals(other.agenda, _this.agenda));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PartyDef;
  return Object.hash(runtimeType,_this.id,_this.title,const DeepCollectionEquality().hash(_this.agenda));
}

@override
String toString() {
  final _this = this as PartyDef;
  return 'PartyDef(id: ${_this.id}, title: ${_this.title}, agenda: ${_this.agenda})';
}


}

/// @nodoc
abstract mixin class $PartyDefCopyWith<$Res>  {
  factory $PartyDefCopyWith(PartyDef value, $Res Function(PartyDef) _then) = _$PartyDefCopyWithImpl;
@useResult
$Res call({
 String id, String title, Map<String, int> agenda
});




}
/// @nodoc
class _$PartyDefCopyWithImpl<$Res>
    implements $PartyDefCopyWith<$Res> {
  _$PartyDefCopyWithImpl(this._self, this._then);

  final PartyDef _self;
  final $Res Function(PartyDef) _then;

/// Create a copy of PartyDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? agenda = null,}) {
  return _then(PartyDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,agenda: null == agenda ? _self.agenda : agenda // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [PartyDef].
extension PartyDefPatterns on PartyDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PartyDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PartyDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PartyDef value)  $default,){
final _that = this;
switch (_that) {
case _PartyDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PartyDef value)?  $default,){
final _that = this;
switch (_that) {
case _PartyDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  Map<String, int> agenda)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PartyDef() when $default != null:
return $default(_that.id,_that.title,_that.agenda);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  Map<String, int> agenda)  $default,) {final _that = this;
switch (_that) {
case _PartyDef():
return $default(_that.id,_that.title,_that.agenda);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  Map<String, int> agenda)?  $default,) {final _that = this;
switch (_that) {
case _PartyDef() when $default != null:
return $default(_that.id,_that.title,_that.agenda);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PartyDef implements PartyDef {
  const _PartyDef({required this.id, required this.title,  Map<String, int> agenda = const {}}): _agenda = agenda;
  factory _PartyDef.fromJson(Map<String, dynamic> json) => _$PartyDefFromJson(json);

@override final  String id;
@override final  String title;
 final  Map<String, int> _agenda;
@override@JsonKey() Map<String, int> get agenda {
  if (_agenda is EqualUnmodifiableMapView) return _agenda;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_agenda);
}


/// Create a copy of PartyDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PartyDefCopyWith<_PartyDef> get copyWith => __$PartyDefCopyWithImpl<_PartyDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PartyDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PartyDef&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.agenda, _agenda));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(_agenda));
}

@override
String toString() {
    return 'PartyDef(id: $id, title: $title, agenda: $agenda)';
}


}

/// @nodoc
abstract mixin class _$PartyDefCopyWith<$Res> implements $PartyDefCopyWith<$Res> {
  factory _$PartyDefCopyWith(_PartyDef value, $Res Function(_PartyDef) _then) = __$PartyDefCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, Map<String, int> agenda
});




}
/// @nodoc
class __$PartyDefCopyWithImpl<$Res>
    implements _$PartyDefCopyWith<$Res> {
  __$PartyDefCopyWithImpl(this._self, this._then);

  final _PartyDef _self;
  final $Res Function(_PartyDef) _then;

/// Create a copy of PartyDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? agenda = null,}) {
  return _then(_PartyDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,agenda: null == agenda ? _self._agenda : agenda // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}


}


/// @nodoc
mixin _$DebateQuestion {

 String get id; String get text; String get topicTag; List<int> get tiers;
/// Create a copy of DebateQuestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebateQuestionCopyWith<DebateQuestion> get copyWith => _$DebateQuestionCopyWithImpl<DebateQuestion>(this as DebateQuestion, _$identity);

  /// Serializes this DebateQuestion to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DebateQuestion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DebateQuestion&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.topicTag, _this.topicTag) || other.topicTag == _this.topicTag)&&const DeepCollectionEquality().equals(other.tiers, _this.tiers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DebateQuestion;
  return Object.hash(runtimeType,_this.id,_this.text,_this.topicTag,const DeepCollectionEquality().hash(_this.tiers));
}

@override
String toString() {
  final _this = this as DebateQuestion;
  return 'DebateQuestion(id: ${_this.id}, text: ${_this.text}, topicTag: ${_this.topicTag}, tiers: ${_this.tiers})';
}


}

/// @nodoc
abstract mixin class $DebateQuestionCopyWith<$Res>  {
  factory $DebateQuestionCopyWith(DebateQuestion value, $Res Function(DebateQuestion) _then) = _$DebateQuestionCopyWithImpl;
@useResult
$Res call({
 String id, String text, String topicTag, List<int> tiers
});




}
/// @nodoc
class _$DebateQuestionCopyWithImpl<$Res>
    implements $DebateQuestionCopyWith<$Res> {
  _$DebateQuestionCopyWithImpl(this._self, this._then);

  final DebateQuestion _self;
  final $Res Function(DebateQuestion) _then;

/// Create a copy of DebateQuestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? text = null,Object? topicTag = null,Object? tiers = null,}) {
  return _then(DebateQuestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,topicTag: null == topicTag ? _self.topicTag : topicTag // ignore: cast_nullable_to_non_nullable
as String,tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [DebateQuestion].
extension DebateQuestionPatterns on DebateQuestion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DebateQuestion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DebateQuestion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DebateQuestion value)  $default,){
final _that = this;
switch (_that) {
case _DebateQuestion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DebateQuestion value)?  $default,){
final _that = this;
switch (_that) {
case _DebateQuestion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String text,  String topicTag,  List<int> tiers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DebateQuestion() when $default != null:
return $default(_that.id,_that.text,_that.topicTag,_that.tiers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String text,  String topicTag,  List<int> tiers)  $default,) {final _that = this;
switch (_that) {
case _DebateQuestion():
return $default(_that.id,_that.text,_that.topicTag,_that.tiers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String text,  String topicTag,  List<int> tiers)?  $default,) {final _that = this;
switch (_that) {
case _DebateQuestion() when $default != null:
return $default(_that.id,_that.text,_that.topicTag,_that.tiers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DebateQuestion implements DebateQuestion {
  const _DebateQuestion({required this.id, required this.text, required this.topicTag,  List<int> tiers = const [1]}): _tiers = tiers;
  factory _DebateQuestion.fromJson(Map<String, dynamic> json) => _$DebateQuestionFromJson(json);

@override final  String id;
@override final  String text;
@override final  String topicTag;
 final  List<int> _tiers;
@override@JsonKey() List<int> get tiers {
  if (_tiers is EqualUnmodifiableListView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiers);
}


/// Create a copy of DebateQuestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebateQuestionCopyWith<_DebateQuestion> get copyWith => __$DebateQuestionCopyWithImpl<_DebateQuestion>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DebateQuestionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebateQuestion&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text)&&(identical(other.topicTag, topicTag) || other.topicTag == topicTag)&&const DeepCollectionEquality().equals(other.tiers, _tiers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,text,topicTag,const DeepCollectionEquality().hash(_tiers));
}

@override
String toString() {
    return 'DebateQuestion(id: $id, text: $text, topicTag: $topicTag, tiers: $tiers)';
}


}

/// @nodoc
abstract mixin class _$DebateQuestionCopyWith<$Res> implements $DebateQuestionCopyWith<$Res> {
  factory _$DebateQuestionCopyWith(_DebateQuestion value, $Res Function(_DebateQuestion) _then) = __$DebateQuestionCopyWithImpl;
@override @useResult
$Res call({
 String id, String text, String topicTag, List<int> tiers
});




}
/// @nodoc
class __$DebateQuestionCopyWithImpl<$Res>
    implements _$DebateQuestionCopyWith<$Res> {
  __$DebateQuestionCopyWithImpl(this._self, this._then);

  final _DebateQuestion _self;
  final $Res Function(_DebateQuestion) _then;

/// Create a copy of DebateQuestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,Object? topicTag = null,Object? tiers = null,}) {
  return _then(_DebateQuestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,topicTag: null == topicTag ? _self.topicTag : topicTag // ignore: cast_nullable_to_non_nullable
as String,tiers: null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}


/// @nodoc
mixin _$CodexEntry {

 String get id; String get title; String get body; List<String> get sources; String get trigger; String? get triggerClauseId; int? get triggerTier; bool get reviewed;
/// Create a copy of CodexEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CodexEntryCopyWith<CodexEntry> get copyWith => _$CodexEntryCopyWithImpl<CodexEntry>(this as CodexEntry, _$identity);

  /// Serializes this CodexEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CodexEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CodexEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&const DeepCollectionEquality().equals(other.sources, _this.sources)&&(identical(other.trigger, _this.trigger) || other.trigger == _this.trigger)&&(identical(other.triggerClauseId, _this.triggerClauseId) || other.triggerClauseId == _this.triggerClauseId)&&(identical(other.triggerTier, _this.triggerTier) || other.triggerTier == _this.triggerTier)&&(identical(other.reviewed, _this.reviewed) || other.reviewed == _this.reviewed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CodexEntry;
  return Object.hash(runtimeType,_this.id,_this.title,_this.body,const DeepCollectionEquality().hash(_this.sources),_this.trigger,_this.triggerClauseId,_this.triggerTier,_this.reviewed);
}

@override
String toString() {
  final _this = this as CodexEntry;
  return 'CodexEntry(id: ${_this.id}, title: ${_this.title}, body: ${_this.body}, sources: ${_this.sources}, trigger: ${_this.trigger}, triggerClauseId: ${_this.triggerClauseId}, triggerTier: ${_this.triggerTier}, reviewed: ${_this.reviewed})';
}


}

/// @nodoc
abstract mixin class $CodexEntryCopyWith<$Res>  {
  factory $CodexEntryCopyWith(CodexEntry value, $Res Function(CodexEntry) _then) = _$CodexEntryCopyWithImpl;
@useResult
$Res call({
 String id, String title, String body, List<String> sources, String trigger, String? triggerClauseId, int? triggerTier, bool reviewed
});




}
/// @nodoc
class _$CodexEntryCopyWithImpl<$Res>
    implements $CodexEntryCopyWith<$Res> {
  _$CodexEntryCopyWithImpl(this._self, this._then);

  final CodexEntry _self;
  final $Res Function(CodexEntry) _then;

/// Create a copy of CodexEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? body = null,Object? sources = null,Object? trigger = null,Object? triggerClauseId = freezed,Object? triggerTier = freezed,Object? reviewed = null,}) {
  return _then(CodexEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<String>,trigger: null == trigger ? _self.trigger : trigger // ignore: cast_nullable_to_non_nullable
as String,triggerClauseId: freezed == triggerClauseId ? _self.triggerClauseId : triggerClauseId // ignore: cast_nullable_to_non_nullable
as String?,triggerTier: freezed == triggerTier ? _self.triggerTier : triggerTier // ignore: cast_nullable_to_non_nullable
as int?,reviewed: null == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CodexEntry].
extension CodexEntryPatterns on CodexEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CodexEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CodexEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CodexEntry value)  $default,){
final _that = this;
switch (_that) {
case _CodexEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CodexEntry value)?  $default,){
final _that = this;
switch (_that) {
case _CodexEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String body,  List<String> sources,  String trigger,  String? triggerClauseId,  int? triggerTier,  bool reviewed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CodexEntry() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.sources,_that.trigger,_that.triggerClauseId,_that.triggerTier,_that.reviewed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String body,  List<String> sources,  String trigger,  String? triggerClauseId,  int? triggerTier,  bool reviewed)  $default,) {final _that = this;
switch (_that) {
case _CodexEntry():
return $default(_that.id,_that.title,_that.body,_that.sources,_that.trigger,_that.triggerClauseId,_that.triggerTier,_that.reviewed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String body,  List<String> sources,  String trigger,  String? triggerClauseId,  int? triggerTier,  bool reviewed)?  $default,) {final _that = this;
switch (_that) {
case _CodexEntry() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.sources,_that.trigger,_that.triggerClauseId,_that.triggerTier,_that.reviewed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CodexEntry implements CodexEntry {
  const _CodexEntry({required this.id, required this.title, required this.body, required  List<String> sources, required this.trigger, this.triggerClauseId, this.triggerTier, this.reviewed = false}): _sources = sources;
  factory _CodexEntry.fromJson(Map<String, dynamic> json) => _$CodexEntryFromJson(json);

@override final  String id;
@override final  String title;
@override final  String body;
 final  List<String> _sources;
@override List<String> get sources {
  if (_sources is EqualUnmodifiableListView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sources);
}

@override final  String trigger;
@override final  String? triggerClauseId;
@override final  int? triggerTier;
@override@JsonKey() final  bool reviewed;

/// Create a copy of CodexEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CodexEntryCopyWith<_CodexEntry> get copyWith => __$CodexEntryCopyWithImpl<_CodexEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CodexEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CodexEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&const DeepCollectionEquality().equals(other.sources, _sources)&&(identical(other.trigger, trigger) || other.trigger == trigger)&&(identical(other.triggerClauseId, triggerClauseId) || other.triggerClauseId == triggerClauseId)&&(identical(other.triggerTier, triggerTier) || other.triggerTier == triggerTier)&&(identical(other.reviewed, reviewed) || other.reviewed == reviewed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,body,const DeepCollectionEquality().hash(_sources),trigger,triggerClauseId,triggerTier,reviewed);
}

@override
String toString() {
    return 'CodexEntry(id: $id, title: $title, body: $body, sources: $sources, trigger: $trigger, triggerClauseId: $triggerClauseId, triggerTier: $triggerTier, reviewed: $reviewed)';
}


}

/// @nodoc
abstract mixin class _$CodexEntryCopyWith<$Res> implements $CodexEntryCopyWith<$Res> {
  factory _$CodexEntryCopyWith(_CodexEntry value, $Res Function(_CodexEntry) _then) = __$CodexEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String body, List<String> sources, String trigger, String? triggerClauseId, int? triggerTier, bool reviewed
});




}
/// @nodoc
class __$CodexEntryCopyWithImpl<$Res>
    implements _$CodexEntryCopyWith<$Res> {
  __$CodexEntryCopyWithImpl(this._self, this._then);

  final _CodexEntry _self;
  final $Res Function(_CodexEntry) _then;

/// Create a copy of CodexEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? body = null,Object? sources = null,Object? trigger = null,Object? triggerClauseId = freezed,Object? triggerTier = freezed,Object? reviewed = null,}) {
  return _then(_CodexEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,sources: null == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as List<String>,trigger: null == trigger ? _self.trigger : trigger // ignore: cast_nullable_to_non_nullable
as String,triggerClauseId: freezed == triggerClauseId ? _self.triggerClauseId : triggerClauseId // ignore: cast_nullable_to_non_nullable
as String?,triggerTier: freezed == triggerTier ? _self.triggerTier : triggerTier // ignore: cast_nullable_to_non_nullable
as int?,reviewed: null == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$BackgroundUnlock {

 String get kind; int? get tier; List<String> get titles;
/// Create a copy of BackgroundUnlock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackgroundUnlockCopyWith<BackgroundUnlock> get copyWith => _$BackgroundUnlockCopyWithImpl<BackgroundUnlock>(this as BackgroundUnlock, _$identity);

  /// Serializes this BackgroundUnlock to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackgroundUnlock;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackgroundUnlock&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&const DeepCollectionEquality().equals(other.titles, _this.titles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackgroundUnlock;
  return Object.hash(runtimeType,_this.kind,_this.tier,const DeepCollectionEquality().hash(_this.titles));
}

@override
String toString() {
  final _this = this as BackgroundUnlock;
  return 'BackgroundUnlock(kind: ${_this.kind}, tier: ${_this.tier}, titles: ${_this.titles})';
}


}

/// @nodoc
abstract mixin class $BackgroundUnlockCopyWith<$Res>  {
  factory $BackgroundUnlockCopyWith(BackgroundUnlock value, $Res Function(BackgroundUnlock) _then) = _$BackgroundUnlockCopyWithImpl;
@useResult
$Res call({
 String kind, int? tier, List<String> titles
});




}
/// @nodoc
class _$BackgroundUnlockCopyWithImpl<$Res>
    implements $BackgroundUnlockCopyWith<$Res> {
  _$BackgroundUnlockCopyWithImpl(this._self, this._then);

  final BackgroundUnlock _self;
  final $Res Function(BackgroundUnlock) _then;

/// Create a copy of BackgroundUnlock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? tier = freezed,Object? titles = null,}) {
  return _then(BackgroundUnlock(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,tier: freezed == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int?,titles: null == titles ? _self.titles : titles // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BackgroundUnlock].
extension BackgroundUnlockPatterns on BackgroundUnlock {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackgroundUnlock value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackgroundUnlock() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackgroundUnlock value)  $default,){
final _that = this;
switch (_that) {
case _BackgroundUnlock():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackgroundUnlock value)?  $default,){
final _that = this;
switch (_that) {
case _BackgroundUnlock() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  int? tier,  List<String> titles)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackgroundUnlock() when $default != null:
return $default(_that.kind,_that.tier,_that.titles);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  int? tier,  List<String> titles)  $default,) {final _that = this;
switch (_that) {
case _BackgroundUnlock():
return $default(_that.kind,_that.tier,_that.titles);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  int? tier,  List<String> titles)?  $default,) {final _that = this;
switch (_that) {
case _BackgroundUnlock() when $default != null:
return $default(_that.kind,_that.tier,_that.titles);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackgroundUnlock implements BackgroundUnlock {
  const _BackgroundUnlock({required this.kind, this.tier,  List<String> titles = const []}): _titles = titles;
  factory _BackgroundUnlock.fromJson(Map<String, dynamic> json) => _$BackgroundUnlockFromJson(json);

@override final  String kind;
@override final  int? tier;
 final  List<String> _titles;
@override@JsonKey() List<String> get titles {
  if (_titles is EqualUnmodifiableListView) return _titles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_titles);
}


/// Create a copy of BackgroundUnlock
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackgroundUnlockCopyWith<_BackgroundUnlock> get copyWith => __$BackgroundUnlockCopyWithImpl<_BackgroundUnlock>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackgroundUnlockToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackgroundUnlock&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.tier, tier) || other.tier == tier)&&const DeepCollectionEquality().equals(other.titles, _titles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,tier,const DeepCollectionEquality().hash(_titles));
}

@override
String toString() {
    return 'BackgroundUnlock(kind: $kind, tier: $tier, titles: $titles)';
}


}

/// @nodoc
abstract mixin class _$BackgroundUnlockCopyWith<$Res> implements $BackgroundUnlockCopyWith<$Res> {
  factory _$BackgroundUnlockCopyWith(_BackgroundUnlock value, $Res Function(_BackgroundUnlock) _then) = __$BackgroundUnlockCopyWithImpl;
@override @useResult
$Res call({
 String kind, int? tier, List<String> titles
});




}
/// @nodoc
class __$BackgroundUnlockCopyWithImpl<$Res>
    implements _$BackgroundUnlockCopyWith<$Res> {
  __$BackgroundUnlockCopyWithImpl(this._self, this._then);

  final _BackgroundUnlock _self;
  final $Res Function(_BackgroundUnlock) _then;

/// Create a copy of BackgroundUnlock
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? tier = freezed,Object? titles = null,}) {
  return _then(_BackgroundUnlock(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,tier: freezed == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int?,titles: null == titles ? _self._titles : titles // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$BackgroundDef {

 String get id; String get title; String get blurb; String get perk; String get flaw; BackgroundUnlock get unlock; BackgroundEffects get effects;
/// Create a copy of BackgroundDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackgroundDefCopyWith<BackgroundDef> get copyWith => _$BackgroundDefCopyWithImpl<BackgroundDef>(this as BackgroundDef, _$identity);

  /// Serializes this BackgroundDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackgroundDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackgroundDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.blurb, _this.blurb) || other.blurb == _this.blurb)&&(identical(other.perk, _this.perk) || other.perk == _this.perk)&&(identical(other.flaw, _this.flaw) || other.flaw == _this.flaw)&&(identical(other.unlock, _this.unlock) || other.unlock == _this.unlock)&&(identical(other.effects, _this.effects) || other.effects == _this.effects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackgroundDef;
  return Object.hash(runtimeType,_this.id,_this.title,_this.blurb,_this.perk,_this.flaw,_this.unlock,_this.effects);
}

@override
String toString() {
  final _this = this as BackgroundDef;
  return 'BackgroundDef(id: ${_this.id}, title: ${_this.title}, blurb: ${_this.blurb}, perk: ${_this.perk}, flaw: ${_this.flaw}, unlock: ${_this.unlock}, effects: ${_this.effects})';
}


}

/// @nodoc
abstract mixin class $BackgroundDefCopyWith<$Res>  {
  factory $BackgroundDefCopyWith(BackgroundDef value, $Res Function(BackgroundDef) _then) = _$BackgroundDefCopyWithImpl;
@useResult
$Res call({
 String id, String title, String blurb, String perk, String flaw, BackgroundUnlock unlock, BackgroundEffects effects
});


$BackgroundUnlockCopyWith<$Res> get unlock;$BackgroundEffectsCopyWith<$Res> get effects;

}
/// @nodoc
class _$BackgroundDefCopyWithImpl<$Res>
    implements $BackgroundDefCopyWith<$Res> {
  _$BackgroundDefCopyWithImpl(this._self, this._then);

  final BackgroundDef _self;
  final $Res Function(BackgroundDef) _then;

/// Create a copy of BackgroundDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? blurb = null,Object? perk = null,Object? flaw = null,Object? unlock = null,Object? effects = null,}) {
  return _then(BackgroundDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,blurb: null == blurb ? _self.blurb : blurb // ignore: cast_nullable_to_non_nullable
as String,perk: null == perk ? _self.perk : perk // ignore: cast_nullable_to_non_nullable
as String,flaw: null == flaw ? _self.flaw : flaw // ignore: cast_nullable_to_non_nullable
as String,unlock: null == unlock ? _self.unlock : unlock // ignore: cast_nullable_to_non_nullable
as BackgroundUnlock,effects: null == effects ? _self.effects : effects // ignore: cast_nullable_to_non_nullable
as BackgroundEffects,
  ));
}
/// Create a copy of BackgroundDef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackgroundUnlockCopyWith<$Res> get unlock {
  
  return $BackgroundUnlockCopyWith<$Res>(_self.unlock, (value) {
    return _then(_self.copyWith(unlock: value));
  });
}/// Create a copy of BackgroundDef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackgroundEffectsCopyWith<$Res> get effects {
  
  return $BackgroundEffectsCopyWith<$Res>(_self.effects, (value) {
    return _then(_self.copyWith(effects: value));
  });
}
}


/// Adds pattern-matching-related methods to [BackgroundDef].
extension BackgroundDefPatterns on BackgroundDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackgroundDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackgroundDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackgroundDef value)  $default,){
final _that = this;
switch (_that) {
case _BackgroundDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackgroundDef value)?  $default,){
final _that = this;
switch (_that) {
case _BackgroundDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String blurb,  String perk,  String flaw,  BackgroundUnlock unlock,  BackgroundEffects effects)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackgroundDef() when $default != null:
return $default(_that.id,_that.title,_that.blurb,_that.perk,_that.flaw,_that.unlock,_that.effects);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String blurb,  String perk,  String flaw,  BackgroundUnlock unlock,  BackgroundEffects effects)  $default,) {final _that = this;
switch (_that) {
case _BackgroundDef():
return $default(_that.id,_that.title,_that.blurb,_that.perk,_that.flaw,_that.unlock,_that.effects);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String blurb,  String perk,  String flaw,  BackgroundUnlock unlock,  BackgroundEffects effects)?  $default,) {final _that = this;
switch (_that) {
case _BackgroundDef() when $default != null:
return $default(_that.id,_that.title,_that.blurb,_that.perk,_that.flaw,_that.unlock,_that.effects);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackgroundDef implements BackgroundDef {
  const _BackgroundDef({required this.id, required this.title, required this.blurb, required this.perk, required this.flaw, required this.unlock, this.effects = const BackgroundEffects()});
  factory _BackgroundDef.fromJson(Map<String, dynamic> json) => _$BackgroundDefFromJson(json);

@override final  String id;
@override final  String title;
@override final  String blurb;
@override final  String perk;
@override final  String flaw;
@override final  BackgroundUnlock unlock;
@override@JsonKey() final  BackgroundEffects effects;

/// Create a copy of BackgroundDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackgroundDefCopyWith<_BackgroundDef> get copyWith => __$BackgroundDefCopyWithImpl<_BackgroundDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackgroundDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackgroundDef&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.blurb, blurb) || other.blurb == blurb)&&(identical(other.perk, perk) || other.perk == perk)&&(identical(other.flaw, flaw) || other.flaw == flaw)&&(identical(other.unlock, unlock) || other.unlock == unlock)&&(identical(other.effects, effects) || other.effects == effects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,blurb,perk,flaw,unlock,effects);
}

@override
String toString() {
    return 'BackgroundDef(id: $id, title: $title, blurb: $blurb, perk: $perk, flaw: $flaw, unlock: $unlock, effects: $effects)';
}


}

/// @nodoc
abstract mixin class _$BackgroundDefCopyWith<$Res> implements $BackgroundDefCopyWith<$Res> {
  factory _$BackgroundDefCopyWith(_BackgroundDef value, $Res Function(_BackgroundDef) _then) = __$BackgroundDefCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String blurb, String perk, String flaw, BackgroundUnlock unlock, BackgroundEffects effects
});


@override $BackgroundUnlockCopyWith<$Res> get unlock;@override $BackgroundEffectsCopyWith<$Res> get effects;

}
/// @nodoc
class __$BackgroundDefCopyWithImpl<$Res>
    implements _$BackgroundDefCopyWith<$Res> {
  __$BackgroundDefCopyWithImpl(this._self, this._then);

  final _BackgroundDef _self;
  final $Res Function(_BackgroundDef) _then;

/// Create a copy of BackgroundDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? blurb = null,Object? perk = null,Object? flaw = null,Object? unlock = null,Object? effects = null,}) {
  return _then(_BackgroundDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,blurb: null == blurb ? _self.blurb : blurb // ignore: cast_nullable_to_non_nullable
as String,perk: null == perk ? _self.perk : perk // ignore: cast_nullable_to_non_nullable
as String,flaw: null == flaw ? _self.flaw : flaw // ignore: cast_nullable_to_non_nullable
as String,unlock: null == unlock ? _self.unlock : unlock // ignore: cast_nullable_to_non_nullable
as BackgroundUnlock,effects: null == effects ? _self.effects : effects // ignore: cast_nullable_to_non_nullable
as BackgroundEffects,
  ));
}

/// Create a copy of BackgroundDef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackgroundUnlockCopyWith<$Res> get unlock {
  
  return $BackgroundUnlockCopyWith<$Res>(_self.unlock, (value) {
    return _then(_self.copyWith(unlock: value));
  });
}/// Create a copy of BackgroundDef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackgroundEffectsCopyWith<$Res> get effects {
  
  return $BackgroundEffectsCopyWith<$Res>(_self.effects, (value) {
    return _then(_self.copyWith(effects: value));
  });
}
}


/// @nodoc
mixin _$LineBank {

 Map<String, List<String>> get lines; Map<String, Map<String, List<String>>> get archetypeOverrides;
/// Create a copy of LineBank
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LineBankCopyWith<LineBank> get copyWith => _$LineBankCopyWithImpl<LineBank>(this as LineBank, _$identity);

  /// Serializes this LineBank to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LineBank;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LineBank&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&const DeepCollectionEquality().equals(other.archetypeOverrides, _this.archetypeOverrides));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LineBank;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.lines),const DeepCollectionEquality().hash(_this.archetypeOverrides));
}

@override
String toString() {
  final _this = this as LineBank;
  return 'LineBank(lines: ${_this.lines}, archetypeOverrides: ${_this.archetypeOverrides})';
}


}

/// @nodoc
abstract mixin class $LineBankCopyWith<$Res>  {
  factory $LineBankCopyWith(LineBank value, $Res Function(LineBank) _then) = _$LineBankCopyWithImpl;
@useResult
$Res call({
 Map<String, List<String>> lines, Map<String, Map<String, List<String>>> archetypeOverrides
});




}
/// @nodoc
class _$LineBankCopyWithImpl<$Res>
    implements $LineBankCopyWith<$Res> {
  _$LineBankCopyWithImpl(this._self, this._then);

  final LineBank _self;
  final $Res Function(LineBank) _then;

/// Create a copy of LineBank
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lines = null,Object? archetypeOverrides = null,}) {
  return _then(LineBank(
lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,archetypeOverrides: null == archetypeOverrides ? _self.archetypeOverrides : archetypeOverrides // ignore: cast_nullable_to_non_nullable
as Map<String, Map<String, List<String>>>,
  ));
}

}


/// Adds pattern-matching-related methods to [LineBank].
extension LineBankPatterns on LineBank {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LineBank value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LineBank() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LineBank value)  $default,){
final _that = this;
switch (_that) {
case _LineBank():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LineBank value)?  $default,){
final _that = this;
switch (_that) {
case _LineBank() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, List<String>> lines,  Map<String, Map<String, List<String>>> archetypeOverrides)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LineBank() when $default != null:
return $default(_that.lines,_that.archetypeOverrides);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, List<String>> lines,  Map<String, Map<String, List<String>>> archetypeOverrides)  $default,) {final _that = this;
switch (_that) {
case _LineBank():
return $default(_that.lines,_that.archetypeOverrides);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, List<String>> lines,  Map<String, Map<String, List<String>>> archetypeOverrides)?  $default,) {final _that = this;
switch (_that) {
case _LineBank() when $default != null:
return $default(_that.lines,_that.archetypeOverrides);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LineBank implements LineBank {
  const _LineBank({required  Map<String, List<String>> lines,  Map<String, Map<String, List<String>>> archetypeOverrides = const {}}): _lines = lines,_archetypeOverrides = archetypeOverrides;
  factory _LineBank.fromJson(Map<String, dynamic> json) => _$LineBankFromJson(json);

 final  Map<String, List<String>> _lines;
@override Map<String, List<String>> get lines {
  if (_lines is EqualUnmodifiableMapView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_lines);
}

 final  Map<String, Map<String, List<String>>> _archetypeOverrides;
@override@JsonKey() Map<String, Map<String, List<String>>> get archetypeOverrides {
  if (_archetypeOverrides is EqualUnmodifiableMapView) return _archetypeOverrides;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_archetypeOverrides);
}


/// Create a copy of LineBank
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LineBankCopyWith<_LineBank> get copyWith => __$LineBankCopyWithImpl<_LineBank>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LineBankToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LineBank&&const DeepCollectionEquality().equals(other.lines, _lines)&&const DeepCollectionEquality().equals(other.archetypeOverrides, _archetypeOverrides));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_lines),const DeepCollectionEquality().hash(_archetypeOverrides));
}

@override
String toString() {
    return 'LineBank(lines: $lines, archetypeOverrides: $archetypeOverrides)';
}


}

/// @nodoc
abstract mixin class _$LineBankCopyWith<$Res> implements $LineBankCopyWith<$Res> {
  factory _$LineBankCopyWith(_LineBank value, $Res Function(_LineBank) _then) = __$LineBankCopyWithImpl;
@override @useResult
$Res call({
 Map<String, List<String>> lines, Map<String, Map<String, List<String>>> archetypeOverrides
});




}
/// @nodoc
class __$LineBankCopyWithImpl<$Res>
    implements _$LineBankCopyWith<$Res> {
  __$LineBankCopyWithImpl(this._self, this._then);

  final _LineBank _self;
  final $Res Function(_LineBank) _then;

/// Create a copy of LineBank
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lines = null,Object? archetypeOverrides = null,}) {
  return _then(_LineBank(
lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,archetypeOverrides: null == archetypeOverrides ? _self._archetypeOverrides : archetypeOverrides // ignore: cast_nullable_to_non_nullable
as Map<String, Map<String, List<String>>>,
  ));
}


}

/// @nodoc
mixin _$ContentPack {

 List<Archetype> get archetypes; List<ClauseDef> get clauses; List<BillTemplate> get bills; List<EventDef> get events; List<DonorDef> get donors; List<CampaignDef> get campaigns; List<CodexEntry> get codex; LineBank get lines; Tunables get tunables;/// Start and target world per tier (1..3).
 Map<int, ({WorldStats start, WorldStats target,})> get worlds; List<SecretDef> get secrets; List<FactionDef> get factions; List<PartyDef> get parties; List<DebateQuestion> get debate; List<BackgroundDef> get backgrounds;/// The places of every tier; empty switches the places feature off.
 List<PlaceDef> get places;/// Who can pay for the player's bills; empty switches funders off.
 List<FunderDef> get funders;/// Speakers for character voices.
 VoiceCast get voices;/// Problems found while loading (unknown/missing tunables keys).
 List<String> get loadProblems;
/// Create a copy of ContentPack
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContentPackCopyWith<ContentPack> get copyWith => _$ContentPackCopyWithImpl<ContentPack>(this as ContentPack, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ContentPack;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContentPack&&const DeepCollectionEquality().equals(other.archetypes, _this.archetypes)&&const DeepCollectionEquality().equals(other.clauses, _this.clauses)&&const DeepCollectionEquality().equals(other.bills, _this.bills)&&const DeepCollectionEquality().equals(other.events, _this.events)&&const DeepCollectionEquality().equals(other.donors, _this.donors)&&const DeepCollectionEquality().equals(other.campaigns, _this.campaigns)&&const DeepCollectionEquality().equals(other.codex, _this.codex)&&(identical(other.lines, _this.lines) || other.lines == _this.lines)&&(identical(other.tunables, _this.tunables) || other.tunables == _this.tunables)&&const DeepCollectionEquality().equals(other.worlds, _this.worlds)&&const DeepCollectionEquality().equals(other.secrets, _this.secrets)&&const DeepCollectionEquality().equals(other.factions, _this.factions)&&const DeepCollectionEquality().equals(other.parties, _this.parties)&&const DeepCollectionEquality().equals(other.debate, _this.debate)&&const DeepCollectionEquality().equals(other.backgrounds, _this.backgrounds)&&const DeepCollectionEquality().equals(other.places, _this.places)&&const DeepCollectionEquality().equals(other.funders, _this.funders)&&(identical(other.voices, _this.voices) || other.voices == _this.voices)&&const DeepCollectionEquality().equals(other.loadProblems, _this.loadProblems));
}


@override
int get hashCode {
  final _this = this as ContentPack;
  return Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_this.archetypes),const DeepCollectionEquality().hash(_this.clauses),const DeepCollectionEquality().hash(_this.bills),const DeepCollectionEquality().hash(_this.events),const DeepCollectionEquality().hash(_this.donors),const DeepCollectionEquality().hash(_this.campaigns),const DeepCollectionEquality().hash(_this.codex),_this.lines,_this.tunables,const DeepCollectionEquality().hash(_this.worlds),const DeepCollectionEquality().hash(_this.secrets),const DeepCollectionEquality().hash(_this.factions),const DeepCollectionEquality().hash(_this.parties),const DeepCollectionEquality().hash(_this.debate),const DeepCollectionEquality().hash(_this.backgrounds),const DeepCollectionEquality().hash(_this.places),const DeepCollectionEquality().hash(_this.funders),_this.voices,const DeepCollectionEquality().hash(_this.loadProblems)]);
}

@override
String toString() {
  final _this = this as ContentPack;
  return 'ContentPack(archetypes: ${_this.archetypes}, clauses: ${_this.clauses}, bills: ${_this.bills}, events: ${_this.events}, donors: ${_this.donors}, campaigns: ${_this.campaigns}, codex: ${_this.codex}, lines: ${_this.lines}, tunables: ${_this.tunables}, worlds: ${_this.worlds}, secrets: ${_this.secrets}, factions: ${_this.factions}, parties: ${_this.parties}, debate: ${_this.debate}, backgrounds: ${_this.backgrounds}, places: ${_this.places}, funders: ${_this.funders}, voices: ${_this.voices}, loadProblems: ${_this.loadProblems})';
}


}

/// @nodoc
abstract mixin class $ContentPackCopyWith<$Res>  {
  factory $ContentPackCopyWith(ContentPack value, $Res Function(ContentPack) _then) = _$ContentPackCopyWithImpl;
@useResult
$Res call({
 List<Archetype> archetypes, List<ClauseDef> clauses, List<BillTemplate> bills, List<EventDef> events, List<DonorDef> donors, List<CampaignDef> campaigns, List<CodexEntry> codex, LineBank lines, Tunables tunables, Map<int, ({WorldStats start, WorldStats target,})> worlds, List<SecretDef> secrets, List<FactionDef> factions, List<PartyDef> parties, List<DebateQuestion> debate, List<BackgroundDef> backgrounds, List<PlaceDef> places, List<FunderDef> funders, VoiceCast voices, List<String> loadProblems
});


$LineBankCopyWith<$Res> get lines;$TunablesCopyWith<$Res> get tunables;$VoiceCastCopyWith<$Res> get voices;

}
/// @nodoc
class _$ContentPackCopyWithImpl<$Res>
    implements $ContentPackCopyWith<$Res> {
  _$ContentPackCopyWithImpl(this._self, this._then);

  final ContentPack _self;
  final $Res Function(ContentPack) _then;

/// Create a copy of ContentPack
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? archetypes = null,Object? clauses = null,Object? bills = null,Object? events = null,Object? donors = null,Object? campaigns = null,Object? codex = null,Object? lines = null,Object? tunables = null,Object? worlds = null,Object? secrets = null,Object? factions = null,Object? parties = null,Object? debate = null,Object? backgrounds = null,Object? places = null,Object? funders = null,Object? voices = null,Object? loadProblems = null,}) {
  return _then(ContentPack(
archetypes: null == archetypes ? _self.archetypes : archetypes // ignore: cast_nullable_to_non_nullable
as List<Archetype>,clauses: null == clauses ? _self.clauses : clauses // ignore: cast_nullable_to_non_nullable
as List<ClauseDef>,bills: null == bills ? _self.bills : bills // ignore: cast_nullable_to_non_nullable
as List<BillTemplate>,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as List<EventDef>,donors: null == donors ? _self.donors : donors // ignore: cast_nullable_to_non_nullable
as List<DonorDef>,campaigns: null == campaigns ? _self.campaigns : campaigns // ignore: cast_nullable_to_non_nullable
as List<CampaignDef>,codex: null == codex ? _self.codex : codex // ignore: cast_nullable_to_non_nullable
as List<CodexEntry>,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as LineBank,tunables: null == tunables ? _self.tunables : tunables // ignore: cast_nullable_to_non_nullable
as Tunables,worlds: null == worlds ? _self.worlds : worlds // ignore: cast_nullable_to_non_nullable
as Map<int, ({WorldStats start, WorldStats target,})>,secrets: null == secrets ? _self.secrets : secrets // ignore: cast_nullable_to_non_nullable
as List<SecretDef>,factions: null == factions ? _self.factions : factions // ignore: cast_nullable_to_non_nullable
as List<FactionDef>,parties: null == parties ? _self.parties : parties // ignore: cast_nullable_to_non_nullable
as List<PartyDef>,debate: null == debate ? _self.debate : debate // ignore: cast_nullable_to_non_nullable
as List<DebateQuestion>,backgrounds: null == backgrounds ? _self.backgrounds : backgrounds // ignore: cast_nullable_to_non_nullable
as List<BackgroundDef>,places: null == places ? _self.places : places // ignore: cast_nullable_to_non_nullable
as List<PlaceDef>,funders: null == funders ? _self.funders : funders // ignore: cast_nullable_to_non_nullable
as List<FunderDef>,voices: null == voices ? _self.voices : voices // ignore: cast_nullable_to_non_nullable
as VoiceCast,loadProblems: null == loadProblems ? _self.loadProblems : loadProblems // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of ContentPack
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LineBankCopyWith<$Res> get lines {
  
  return $LineBankCopyWith<$Res>(_self.lines, (value) {
    return _then(_self.copyWith(lines: value));
  });
}/// Create a copy of ContentPack
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TunablesCopyWith<$Res> get tunables {
  
  return $TunablesCopyWith<$Res>(_self.tunables, (value) {
    return _then(_self.copyWith(tunables: value));
  });
}/// Create a copy of ContentPack
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VoiceCastCopyWith<$Res> get voices {
  
  return $VoiceCastCopyWith<$Res>(_self.voices, (value) {
    return _then(_self.copyWith(voices: value));
  });
}
}


/// Adds pattern-matching-related methods to [ContentPack].
extension ContentPackPatterns on ContentPack {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContentPack value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContentPack() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContentPack value)  $default,){
final _that = this;
switch (_that) {
case _ContentPack():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContentPack value)?  $default,){
final _that = this;
switch (_that) {
case _ContentPack() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Archetype> archetypes,  List<ClauseDef> clauses,  List<BillTemplate> bills,  List<EventDef> events,  List<DonorDef> donors,  List<CampaignDef> campaigns,  List<CodexEntry> codex,  LineBank lines,  Tunables tunables,  Map<int, ({WorldStats start, WorldStats target,})> worlds,  List<SecretDef> secrets,  List<FactionDef> factions,  List<PartyDef> parties,  List<DebateQuestion> debate,  List<BackgroundDef> backgrounds,  List<PlaceDef> places,  List<FunderDef> funders,  VoiceCast voices,  List<String> loadProblems)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContentPack() when $default != null:
return $default(_that.archetypes,_that.clauses,_that.bills,_that.events,_that.donors,_that.campaigns,_that.codex,_that.lines,_that.tunables,_that.worlds,_that.secrets,_that.factions,_that.parties,_that.debate,_that.backgrounds,_that.places,_that.funders,_that.voices,_that.loadProblems);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Archetype> archetypes,  List<ClauseDef> clauses,  List<BillTemplate> bills,  List<EventDef> events,  List<DonorDef> donors,  List<CampaignDef> campaigns,  List<CodexEntry> codex,  LineBank lines,  Tunables tunables,  Map<int, ({WorldStats start, WorldStats target,})> worlds,  List<SecretDef> secrets,  List<FactionDef> factions,  List<PartyDef> parties,  List<DebateQuestion> debate,  List<BackgroundDef> backgrounds,  List<PlaceDef> places,  List<FunderDef> funders,  VoiceCast voices,  List<String> loadProblems)  $default,) {final _that = this;
switch (_that) {
case _ContentPack():
return $default(_that.archetypes,_that.clauses,_that.bills,_that.events,_that.donors,_that.campaigns,_that.codex,_that.lines,_that.tunables,_that.worlds,_that.secrets,_that.factions,_that.parties,_that.debate,_that.backgrounds,_that.places,_that.funders,_that.voices,_that.loadProblems);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Archetype> archetypes,  List<ClauseDef> clauses,  List<BillTemplate> bills,  List<EventDef> events,  List<DonorDef> donors,  List<CampaignDef> campaigns,  List<CodexEntry> codex,  LineBank lines,  Tunables tunables,  Map<int, ({WorldStats start, WorldStats target,})> worlds,  List<SecretDef> secrets,  List<FactionDef> factions,  List<PartyDef> parties,  List<DebateQuestion> debate,  List<BackgroundDef> backgrounds,  List<PlaceDef> places,  List<FunderDef> funders,  VoiceCast voices,  List<String> loadProblems)?  $default,) {final _that = this;
switch (_that) {
case _ContentPack() when $default != null:
return $default(_that.archetypes,_that.clauses,_that.bills,_that.events,_that.donors,_that.campaigns,_that.codex,_that.lines,_that.tunables,_that.worlds,_that.secrets,_that.factions,_that.parties,_that.debate,_that.backgrounds,_that.places,_that.funders,_that.voices,_that.loadProblems);case _:
  return null;

}
}

}

/// @nodoc


class _ContentPack extends ContentPack {
  const _ContentPack({required  List<Archetype> archetypes, required  List<ClauseDef> clauses, required  List<BillTemplate> bills, required  List<EventDef> events, required  List<DonorDef> donors, required  List<CampaignDef> campaigns, required  List<CodexEntry> codex, required this.lines, required this.tunables, required  Map<int, ({WorldStats start, WorldStats target,})> worlds,  List<SecretDef> secrets = const [],  List<FactionDef> factions = const [],  List<PartyDef> parties = const [],  List<DebateQuestion> debate = const [],  List<BackgroundDef> backgrounds = const [],  List<PlaceDef> places = const [],  List<FunderDef> funders = const [], this.voices = const VoiceCast(),  List<String> loadProblems = const []}): _archetypes = archetypes,_clauses = clauses,_bills = bills,_events = events,_donors = donors,_campaigns = campaigns,_codex = codex,_worlds = worlds,_secrets = secrets,_factions = factions,_parties = parties,_debate = debate,_backgrounds = backgrounds,_places = places,_funders = funders,_loadProblems = loadProblems,super._();
  

 final  List<Archetype> _archetypes;
@override List<Archetype> get archetypes {
  if (_archetypes is EqualUnmodifiableListView) return _archetypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_archetypes);
}

 final  List<ClauseDef> _clauses;
@override List<ClauseDef> get clauses {
  if (_clauses is EqualUnmodifiableListView) return _clauses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clauses);
}

 final  List<BillTemplate> _bills;
@override List<BillTemplate> get bills {
  if (_bills is EqualUnmodifiableListView) return _bills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bills);
}

 final  List<EventDef> _events;
@override List<EventDef> get events {
  if (_events is EqualUnmodifiableListView) return _events;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_events);
}

 final  List<DonorDef> _donors;
@override List<DonorDef> get donors {
  if (_donors is EqualUnmodifiableListView) return _donors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_donors);
}

 final  List<CampaignDef> _campaigns;
@override List<CampaignDef> get campaigns {
  if (_campaigns is EqualUnmodifiableListView) return _campaigns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_campaigns);
}

 final  List<CodexEntry> _codex;
@override List<CodexEntry> get codex {
  if (_codex is EqualUnmodifiableListView) return _codex;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_codex);
}

@override final  LineBank lines;
@override final  Tunables tunables;
/// Start and target world per tier (1..3).
 final  Map<int, ({WorldStats start, WorldStats target,})> _worlds;
/// Start and target world per tier (1..3).
@override Map<int, ({WorldStats start, WorldStats target,})> get worlds {
  if (_worlds is EqualUnmodifiableMapView) return _worlds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_worlds);
}

 final  List<SecretDef> _secrets;
@override@JsonKey() List<SecretDef> get secrets {
  if (_secrets is EqualUnmodifiableListView) return _secrets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_secrets);
}

 final  List<FactionDef> _factions;
@override@JsonKey() List<FactionDef> get factions {
  if (_factions is EqualUnmodifiableListView) return _factions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_factions);
}

 final  List<PartyDef> _parties;
@override@JsonKey() List<PartyDef> get parties {
  if (_parties is EqualUnmodifiableListView) return _parties;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parties);
}

 final  List<DebateQuestion> _debate;
@override@JsonKey() List<DebateQuestion> get debate {
  if (_debate is EqualUnmodifiableListView) return _debate;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_debate);
}

 final  List<BackgroundDef> _backgrounds;
@override@JsonKey() List<BackgroundDef> get backgrounds {
  if (_backgrounds is EqualUnmodifiableListView) return _backgrounds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_backgrounds);
}

/// The places of every tier; empty switches the places feature off.
 final  List<PlaceDef> _places;
/// The places of every tier; empty switches the places feature off.
@override@JsonKey() List<PlaceDef> get places {
  if (_places is EqualUnmodifiableListView) return _places;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_places);
}

/// Who can pay for the player's bills; empty switches funders off.
 final  List<FunderDef> _funders;
/// Who can pay for the player's bills; empty switches funders off.
@override@JsonKey() List<FunderDef> get funders {
  if (_funders is EqualUnmodifiableListView) return _funders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_funders);
}

/// Speakers for character voices.
@override@JsonKey() final  VoiceCast voices;
/// Problems found while loading (unknown/missing tunables keys).
 final  List<String> _loadProblems;
/// Problems found while loading (unknown/missing tunables keys).
@override@JsonKey() List<String> get loadProblems {
  if (_loadProblems is EqualUnmodifiableListView) return _loadProblems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_loadProblems);
}


/// Create a copy of ContentPack
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContentPackCopyWith<_ContentPack> get copyWith => __$ContentPackCopyWithImpl<_ContentPack>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContentPack&&const DeepCollectionEquality().equals(other.archetypes, _archetypes)&&const DeepCollectionEquality().equals(other.clauses, _clauses)&&const DeepCollectionEquality().equals(other.bills, _bills)&&const DeepCollectionEquality().equals(other.events, _events)&&const DeepCollectionEquality().equals(other.donors, _donors)&&const DeepCollectionEquality().equals(other.campaigns, _campaigns)&&const DeepCollectionEquality().equals(other.codex, _codex)&&(identical(other.lines, lines) || other.lines == lines)&&(identical(other.tunables, tunables) || other.tunables == tunables)&&const DeepCollectionEquality().equals(other.worlds, _worlds)&&const DeepCollectionEquality().equals(other.secrets, _secrets)&&const DeepCollectionEquality().equals(other.factions, _factions)&&const DeepCollectionEquality().equals(other.parties, _parties)&&const DeepCollectionEquality().equals(other.debate, _debate)&&const DeepCollectionEquality().equals(other.backgrounds, _backgrounds)&&const DeepCollectionEquality().equals(other.places, _places)&&const DeepCollectionEquality().equals(other.funders, _funders)&&(identical(other.voices, voices) || other.voices == voices)&&const DeepCollectionEquality().equals(other.loadProblems, _loadProblems));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_archetypes),const DeepCollectionEquality().hash(_clauses),const DeepCollectionEquality().hash(_bills),const DeepCollectionEquality().hash(_events),const DeepCollectionEquality().hash(_donors),const DeepCollectionEquality().hash(_campaigns),const DeepCollectionEquality().hash(_codex),lines,tunables,const DeepCollectionEquality().hash(_worlds),const DeepCollectionEquality().hash(_secrets),const DeepCollectionEquality().hash(_factions),const DeepCollectionEquality().hash(_parties),const DeepCollectionEquality().hash(_debate),const DeepCollectionEquality().hash(_backgrounds),const DeepCollectionEquality().hash(_places),const DeepCollectionEquality().hash(_funders),voices,const DeepCollectionEquality().hash(_loadProblems)]);
}

@override
String toString() {
    return 'ContentPack(archetypes: $archetypes, clauses: $clauses, bills: $bills, events: $events, donors: $donors, campaigns: $campaigns, codex: $codex, lines: $lines, tunables: $tunables, worlds: $worlds, secrets: $secrets, factions: $factions, parties: $parties, debate: $debate, backgrounds: $backgrounds, places: $places, funders: $funders, voices: $voices, loadProblems: $loadProblems)';
}


}

/// @nodoc
abstract mixin class _$ContentPackCopyWith<$Res> implements $ContentPackCopyWith<$Res> {
  factory _$ContentPackCopyWith(_ContentPack value, $Res Function(_ContentPack) _then) = __$ContentPackCopyWithImpl;
@override @useResult
$Res call({
 List<Archetype> archetypes, List<ClauseDef> clauses, List<BillTemplate> bills, List<EventDef> events, List<DonorDef> donors, List<CampaignDef> campaigns, List<CodexEntry> codex, LineBank lines, Tunables tunables, Map<int, ({WorldStats start, WorldStats target,})> worlds, List<SecretDef> secrets, List<FactionDef> factions, List<PartyDef> parties, List<DebateQuestion> debate, List<BackgroundDef> backgrounds, List<PlaceDef> places, List<FunderDef> funders, VoiceCast voices, List<String> loadProblems
});


@override $LineBankCopyWith<$Res> get lines;@override $TunablesCopyWith<$Res> get tunables;@override $VoiceCastCopyWith<$Res> get voices;

}
/// @nodoc
class __$ContentPackCopyWithImpl<$Res>
    implements _$ContentPackCopyWith<$Res> {
  __$ContentPackCopyWithImpl(this._self, this._then);

  final _ContentPack _self;
  final $Res Function(_ContentPack) _then;

/// Create a copy of ContentPack
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? archetypes = null,Object? clauses = null,Object? bills = null,Object? events = null,Object? donors = null,Object? campaigns = null,Object? codex = null,Object? lines = null,Object? tunables = null,Object? worlds = null,Object? secrets = null,Object? factions = null,Object? parties = null,Object? debate = null,Object? backgrounds = null,Object? places = null,Object? funders = null,Object? voices = null,Object? loadProblems = null,}) {
  return _then(_ContentPack(
archetypes: null == archetypes ? _self._archetypes : archetypes // ignore: cast_nullable_to_non_nullable
as List<Archetype>,clauses: null == clauses ? _self._clauses : clauses // ignore: cast_nullable_to_non_nullable
as List<ClauseDef>,bills: null == bills ? _self._bills : bills // ignore: cast_nullable_to_non_nullable
as List<BillTemplate>,events: null == events ? _self._events : events // ignore: cast_nullable_to_non_nullable
as List<EventDef>,donors: null == donors ? _self._donors : donors // ignore: cast_nullable_to_non_nullable
as List<DonorDef>,campaigns: null == campaigns ? _self._campaigns : campaigns // ignore: cast_nullable_to_non_nullable
as List<CampaignDef>,codex: null == codex ? _self._codex : codex // ignore: cast_nullable_to_non_nullable
as List<CodexEntry>,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as LineBank,tunables: null == tunables ? _self.tunables : tunables // ignore: cast_nullable_to_non_nullable
as Tunables,worlds: null == worlds ? _self._worlds : worlds // ignore: cast_nullable_to_non_nullable
as Map<int, ({WorldStats start, WorldStats target,})>,secrets: null == secrets ? _self._secrets : secrets // ignore: cast_nullable_to_non_nullable
as List<SecretDef>,factions: null == factions ? _self._factions : factions // ignore: cast_nullable_to_non_nullable
as List<FactionDef>,parties: null == parties ? _self._parties : parties // ignore: cast_nullable_to_non_nullable
as List<PartyDef>,debate: null == debate ? _self._debate : debate // ignore: cast_nullable_to_non_nullable
as List<DebateQuestion>,backgrounds: null == backgrounds ? _self._backgrounds : backgrounds // ignore: cast_nullable_to_non_nullable
as List<BackgroundDef>,places: null == places ? _self._places : places // ignore: cast_nullable_to_non_nullable
as List<PlaceDef>,funders: null == funders ? _self._funders : funders // ignore: cast_nullable_to_non_nullable
as List<FunderDef>,voices: null == voices ? _self.voices : voices // ignore: cast_nullable_to_non_nullable
as VoiceCast,loadProblems: null == loadProblems ? _self._loadProblems : loadProblems // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of ContentPack
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LineBankCopyWith<$Res> get lines {
  
  return $LineBankCopyWith<$Res>(_self.lines, (value) {
    return _then(_self.copyWith(lines: value));
  });
}/// Create a copy of ContentPack
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TunablesCopyWith<$Res> get tunables {
  
  return $TunablesCopyWith<$Res>(_self.tunables, (value) {
    return _then(_self.copyWith(tunables: value));
  });
}/// Create a copy of ContentPack
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VoiceCastCopyWith<$Res> get voices {
  
  return $VoiceCastCopyWith<$Res>(_self.voices, (value) {
    return _then(_self.copyWith(voices: value));
  });
}
}

// dart format on
