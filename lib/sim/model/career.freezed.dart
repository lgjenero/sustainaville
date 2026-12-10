// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'career.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SimCharacter {

 String get id; String get archetypeId; String get name; String get bio; String get role; Map<String, int> get agenda; PriceDef get price; String get fear; bool get incorruptible; int get trust; int get patienceMax;/// The `DonorDef` id for donor characters.
 String? get donorId;/// "f" or "m": the voice the name was written for. Null in careers
/// saved before voices.
 String? get voice;/// The `SecretDef` id of the dirt they carry, if any.
 String? get secretId;/// The `PartyDef` id of a tier-3 councillor.
 String? get partyId;/// The `FactionDef` id they are tied to (donors and tier-2+ councillors).
 String? get factionId;/// The `PlaceDef` id a councillor represents (null for everyone else,
/// and when the career has no places).
 String? get placeId;
/// Create a copy of SimCharacter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SimCharacterCopyWith<SimCharacter> get copyWith => _$SimCharacterCopyWithImpl<SimCharacter>(this as SimCharacter, _$identity);

  /// Serializes this SimCharacter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SimCharacter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SimCharacter&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.archetypeId, _this.archetypeId) || other.archetypeId == _this.archetypeId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.bio, _this.bio) || other.bio == _this.bio)&&(identical(other.role, _this.role) || other.role == _this.role)&&const DeepCollectionEquality().equals(other.agenda, _this.agenda)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.fear, _this.fear) || other.fear == _this.fear)&&(identical(other.incorruptible, _this.incorruptible) || other.incorruptible == _this.incorruptible)&&(identical(other.trust, _this.trust) || other.trust == _this.trust)&&(identical(other.patienceMax, _this.patienceMax) || other.patienceMax == _this.patienceMax)&&(identical(other.donorId, _this.donorId) || other.donorId == _this.donorId)&&(identical(other.voice, _this.voice) || other.voice == _this.voice)&&(identical(other.secretId, _this.secretId) || other.secretId == _this.secretId)&&(identical(other.partyId, _this.partyId) || other.partyId == _this.partyId)&&(identical(other.factionId, _this.factionId) || other.factionId == _this.factionId)&&(identical(other.placeId, _this.placeId) || other.placeId == _this.placeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SimCharacter;
  return Object.hash(runtimeType,_this.id,_this.archetypeId,_this.name,_this.bio,_this.role,const DeepCollectionEquality().hash(_this.agenda),_this.price,_this.fear,_this.incorruptible,_this.trust,_this.patienceMax,_this.donorId,_this.voice,_this.secretId,_this.partyId,_this.factionId,_this.placeId);
}

@override
String toString() {
  final _this = this as SimCharacter;
  return 'SimCharacter(id: ${_this.id}, archetypeId: ${_this.archetypeId}, name: ${_this.name}, bio: ${_this.bio}, role: ${_this.role}, agenda: ${_this.agenda}, price: ${_this.price}, fear: ${_this.fear}, incorruptible: ${_this.incorruptible}, trust: ${_this.trust}, patienceMax: ${_this.patienceMax}, donorId: ${_this.donorId}, voice: ${_this.voice}, secretId: ${_this.secretId}, partyId: ${_this.partyId}, factionId: ${_this.factionId}, placeId: ${_this.placeId})';
}


}

/// @nodoc
abstract mixin class $SimCharacterCopyWith<$Res>  {
  factory $SimCharacterCopyWith(SimCharacter value, $Res Function(SimCharacter) _then) = _$SimCharacterCopyWithImpl;
@useResult
$Res call({
 String id, String archetypeId, String name, String bio, String role, Map<String, int> agenda, PriceDef price, String fear, bool incorruptible, int trust, int patienceMax, String? donorId, String? voice, String? secretId, String? partyId, String? factionId, String? placeId
});


$PriceDefCopyWith<$Res> get price;

}
/// @nodoc
class _$SimCharacterCopyWithImpl<$Res>
    implements $SimCharacterCopyWith<$Res> {
  _$SimCharacterCopyWithImpl(this._self, this._then);

  final SimCharacter _self;
  final $Res Function(SimCharacter) _then;

/// Create a copy of SimCharacter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? archetypeId = null,Object? name = null,Object? bio = null,Object? role = null,Object? agenda = null,Object? price = null,Object? fear = null,Object? incorruptible = null,Object? trust = null,Object? patienceMax = null,Object? donorId = freezed,Object? voice = freezed,Object? secretId = freezed,Object? partyId = freezed,Object? factionId = freezed,Object? placeId = freezed,}) {
  return _then(SimCharacter(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,archetypeId: null == archetypeId ? _self.archetypeId : archetypeId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,bio: null == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,agenda: null == agenda ? _self.agenda : agenda // ignore: cast_nullable_to_non_nullable
as Map<String, int>,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as PriceDef,fear: null == fear ? _self.fear : fear // ignore: cast_nullable_to_non_nullable
as String,incorruptible: null == incorruptible ? _self.incorruptible : incorruptible // ignore: cast_nullable_to_non_nullable
as bool,trust: null == trust ? _self.trust : trust // ignore: cast_nullable_to_non_nullable
as int,patienceMax: null == patienceMax ? _self.patienceMax : patienceMax // ignore: cast_nullable_to_non_nullable
as int,donorId: freezed == donorId ? _self.donorId : donorId // ignore: cast_nullable_to_non_nullable
as String?,voice: freezed == voice ? _self.voice : voice // ignore: cast_nullable_to_non_nullable
as String?,secretId: freezed == secretId ? _self.secretId : secretId // ignore: cast_nullable_to_non_nullable
as String?,partyId: freezed == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String?,factionId: freezed == factionId ? _self.factionId : factionId // ignore: cast_nullable_to_non_nullable
as String?,placeId: freezed == placeId ? _self.placeId : placeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of SimCharacter
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceDefCopyWith<$Res> get price {
  
  return $PriceDefCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}
}


/// Adds pattern-matching-related methods to [SimCharacter].
extension SimCharacterPatterns on SimCharacter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SimCharacter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SimCharacter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SimCharacter value)  $default,){
final _that = this;
switch (_that) {
case _SimCharacter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SimCharacter value)?  $default,){
final _that = this;
switch (_that) {
case _SimCharacter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String archetypeId,  String name,  String bio,  String role,  Map<String, int> agenda,  PriceDef price,  String fear,  bool incorruptible,  int trust,  int patienceMax,  String? donorId,  String? voice,  String? secretId,  String? partyId,  String? factionId,  String? placeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SimCharacter() when $default != null:
return $default(_that.id,_that.archetypeId,_that.name,_that.bio,_that.role,_that.agenda,_that.price,_that.fear,_that.incorruptible,_that.trust,_that.patienceMax,_that.donorId,_that.voice,_that.secretId,_that.partyId,_that.factionId,_that.placeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String archetypeId,  String name,  String bio,  String role,  Map<String, int> agenda,  PriceDef price,  String fear,  bool incorruptible,  int trust,  int patienceMax,  String? donorId,  String? voice,  String? secretId,  String? partyId,  String? factionId,  String? placeId)  $default,) {final _that = this;
switch (_that) {
case _SimCharacter():
return $default(_that.id,_that.archetypeId,_that.name,_that.bio,_that.role,_that.agenda,_that.price,_that.fear,_that.incorruptible,_that.trust,_that.patienceMax,_that.donorId,_that.voice,_that.secretId,_that.partyId,_that.factionId,_that.placeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String archetypeId,  String name,  String bio,  String role,  Map<String, int> agenda,  PriceDef price,  String fear,  bool incorruptible,  int trust,  int patienceMax,  String? donorId,  String? voice,  String? secretId,  String? partyId,  String? factionId,  String? placeId)?  $default,) {final _that = this;
switch (_that) {
case _SimCharacter() when $default != null:
return $default(_that.id,_that.archetypeId,_that.name,_that.bio,_that.role,_that.agenda,_that.price,_that.fear,_that.incorruptible,_that.trust,_that.patienceMax,_that.donorId,_that.voice,_that.secretId,_that.partyId,_that.factionId,_that.placeId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SimCharacter implements SimCharacter {
  const _SimCharacter({required this.id, required this.archetypeId, required this.name, required this.bio, required this.role,  Map<String, int> agenda = const {}, required this.price, required this.fear, this.incorruptible = false, this.trust = 0, this.patienceMax = 3, this.donorId, this.voice, this.secretId, this.partyId, this.factionId, this.placeId}): _agenda = agenda;
  factory _SimCharacter.fromJson(Map<String, dynamic> json) => _$SimCharacterFromJson(json);

@override final  String id;
@override final  String archetypeId;
@override final  String name;
@override final  String bio;
@override final  String role;
 final  Map<String, int> _agenda;
@override@JsonKey() Map<String, int> get agenda {
  if (_agenda is EqualUnmodifiableMapView) return _agenda;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_agenda);
}

@override final  PriceDef price;
@override final  String fear;
@override@JsonKey() final  bool incorruptible;
@override@JsonKey() final  int trust;
@override@JsonKey() final  int patienceMax;
/// The `DonorDef` id for donor characters.
@override final  String? donorId;
/// "f" or "m": the voice the name was written for. Null in careers
/// saved before voices.
@override final  String? voice;
/// The `SecretDef` id of the dirt they carry, if any.
@override final  String? secretId;
/// The `PartyDef` id of a tier-3 councillor.
@override final  String? partyId;
/// The `FactionDef` id they are tied to (donors and tier-2+ councillors).
@override final  String? factionId;
/// The `PlaceDef` id a councillor represents (null for everyone else,
/// and when the career has no places).
@override final  String? placeId;

/// Create a copy of SimCharacter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SimCharacterCopyWith<_SimCharacter> get copyWith => __$SimCharacterCopyWithImpl<_SimCharacter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SimCharacterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SimCharacter&&(identical(other.id, id) || other.id == id)&&(identical(other.archetypeId, archetypeId) || other.archetypeId == archetypeId)&&(identical(other.name, name) || other.name == name)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.role, role) || other.role == role)&&const DeepCollectionEquality().equals(other.agenda, _agenda)&&(identical(other.price, price) || other.price == price)&&(identical(other.fear, fear) || other.fear == fear)&&(identical(other.incorruptible, incorruptible) || other.incorruptible == incorruptible)&&(identical(other.trust, trust) || other.trust == trust)&&(identical(other.patienceMax, patienceMax) || other.patienceMax == patienceMax)&&(identical(other.donorId, donorId) || other.donorId == donorId)&&(identical(other.voice, voice) || other.voice == voice)&&(identical(other.secretId, secretId) || other.secretId == secretId)&&(identical(other.partyId, partyId) || other.partyId == partyId)&&(identical(other.factionId, factionId) || other.factionId == factionId)&&(identical(other.placeId, placeId) || other.placeId == placeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,archetypeId,name,bio,role,const DeepCollectionEquality().hash(_agenda),price,fear,incorruptible,trust,patienceMax,donorId,voice,secretId,partyId,factionId,placeId);
}

@override
String toString() {
    return 'SimCharacter(id: $id, archetypeId: $archetypeId, name: $name, bio: $bio, role: $role, agenda: $agenda, price: $price, fear: $fear, incorruptible: $incorruptible, trust: $trust, patienceMax: $patienceMax, donorId: $donorId, voice: $voice, secretId: $secretId, partyId: $partyId, factionId: $factionId, placeId: $placeId)';
}


}

/// @nodoc
abstract mixin class _$SimCharacterCopyWith<$Res> implements $SimCharacterCopyWith<$Res> {
  factory _$SimCharacterCopyWith(_SimCharacter value, $Res Function(_SimCharacter) _then) = __$SimCharacterCopyWithImpl;
@override @useResult
$Res call({
 String id, String archetypeId, String name, String bio, String role, Map<String, int> agenda, PriceDef price, String fear, bool incorruptible, int trust, int patienceMax, String? donorId, String? voice, String? secretId, String? partyId, String? factionId, String? placeId
});


@override $PriceDefCopyWith<$Res> get price;

}
/// @nodoc
class __$SimCharacterCopyWithImpl<$Res>
    implements _$SimCharacterCopyWith<$Res> {
  __$SimCharacterCopyWithImpl(this._self, this._then);

  final _SimCharacter _self;
  final $Res Function(_SimCharacter) _then;

/// Create a copy of SimCharacter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? archetypeId = null,Object? name = null,Object? bio = null,Object? role = null,Object? agenda = null,Object? price = null,Object? fear = null,Object? incorruptible = null,Object? trust = null,Object? patienceMax = null,Object? donorId = freezed,Object? voice = freezed,Object? secretId = freezed,Object? partyId = freezed,Object? factionId = freezed,Object? placeId = freezed,}) {
  return _then(_SimCharacter(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,archetypeId: null == archetypeId ? _self.archetypeId : archetypeId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,bio: null == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,agenda: null == agenda ? _self._agenda : agenda // ignore: cast_nullable_to_non_nullable
as Map<String, int>,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as PriceDef,fear: null == fear ? _self.fear : fear // ignore: cast_nullable_to_non_nullable
as String,incorruptible: null == incorruptible ? _self.incorruptible : incorruptible // ignore: cast_nullable_to_non_nullable
as bool,trust: null == trust ? _self.trust : trust // ignore: cast_nullable_to_non_nullable
as int,patienceMax: null == patienceMax ? _self.patienceMax : patienceMax // ignore: cast_nullable_to_non_nullable
as int,donorId: freezed == donorId ? _self.donorId : donorId // ignore: cast_nullable_to_non_nullable
as String?,voice: freezed == voice ? _self.voice : voice // ignore: cast_nullable_to_non_nullable
as String?,secretId: freezed == secretId ? _self.secretId : secretId // ignore: cast_nullable_to_non_nullable
as String?,partyId: freezed == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String?,factionId: freezed == factionId ? _self.factionId : factionId // ignore: cast_nullable_to_non_nullable
as String?,placeId: freezed == placeId ? _self.placeId : placeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of SimCharacter
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceDefCopyWith<$Res> get price {
  
  return $PriceDefCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}
}


/// @nodoc
mixin _$Bill {

 String get id; String get templateId; String get title; String get sponsor; List<String> get clauseIds; List<String> get riderClauseIds; int get publicSupport;/// charId -> accumulated meeting shift this week.
 Map<String, int> get leanShift; Set<String> get priceMetFor;/// The party whip on the bill (yes | no | free), from the template at
/// tier 3; null below tier 3.
 String? get whip;/// The place the player chose for the bill's sited clause, if any. Stale
/// when that clause has been cut: nothing reads it then.
 String? get sitePlaceId;/// Who the player chose to pay for the bill: a `FunderDef` id, or
/// `deal:` and a donor's id. Null for nobody.
 String? get funderId;
/// Create a copy of Bill
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BillCopyWith<Bill> get copyWith => _$BillCopyWithImpl<Bill>(this as Bill, _$identity);

  /// Serializes this Bill to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Bill;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Bill&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.sponsor, _this.sponsor) || other.sponsor == _this.sponsor)&&const DeepCollectionEquality().equals(other.clauseIds, _this.clauseIds)&&const DeepCollectionEquality().equals(other.riderClauseIds, _this.riderClauseIds)&&(identical(other.publicSupport, _this.publicSupport) || other.publicSupport == _this.publicSupport)&&const DeepCollectionEquality().equals(other.leanShift, _this.leanShift)&&const DeepCollectionEquality().equals(other.priceMetFor, _this.priceMetFor)&&(identical(other.whip, _this.whip) || other.whip == _this.whip)&&(identical(other.sitePlaceId, _this.sitePlaceId) || other.sitePlaceId == _this.sitePlaceId)&&(identical(other.funderId, _this.funderId) || other.funderId == _this.funderId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Bill;
  return Object.hash(runtimeType,_this.id,_this.templateId,_this.title,_this.sponsor,const DeepCollectionEquality().hash(_this.clauseIds),const DeepCollectionEquality().hash(_this.riderClauseIds),_this.publicSupport,const DeepCollectionEquality().hash(_this.leanShift),const DeepCollectionEquality().hash(_this.priceMetFor),_this.whip,_this.sitePlaceId,_this.funderId);
}

@override
String toString() {
  final _this = this as Bill;
  return 'Bill(id: ${_this.id}, templateId: ${_this.templateId}, title: ${_this.title}, sponsor: ${_this.sponsor}, clauseIds: ${_this.clauseIds}, riderClauseIds: ${_this.riderClauseIds}, publicSupport: ${_this.publicSupport}, leanShift: ${_this.leanShift}, priceMetFor: ${_this.priceMetFor}, whip: ${_this.whip}, sitePlaceId: ${_this.sitePlaceId}, funderId: ${_this.funderId})';
}


}

/// @nodoc
abstract mixin class $BillCopyWith<$Res>  {
  factory $BillCopyWith(Bill value, $Res Function(Bill) _then) = _$BillCopyWithImpl;
@useResult
$Res call({
 String id, String templateId, String title, String sponsor, List<String> clauseIds, List<String> riderClauseIds, int publicSupport, Map<String, int> leanShift, Set<String> priceMetFor, String? whip, String? sitePlaceId, String? funderId
});




}
/// @nodoc
class _$BillCopyWithImpl<$Res>
    implements $BillCopyWith<$Res> {
  _$BillCopyWithImpl(this._self, this._then);

  final Bill _self;
  final $Res Function(Bill) _then;

/// Create a copy of Bill
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? templateId = null,Object? title = null,Object? sponsor = null,Object? clauseIds = null,Object? riderClauseIds = null,Object? publicSupport = null,Object? leanShift = null,Object? priceMetFor = null,Object? whip = freezed,Object? sitePlaceId = freezed,Object? funderId = freezed,}) {
  return _then(Bill(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sponsor: null == sponsor ? _self.sponsor : sponsor // ignore: cast_nullable_to_non_nullable
as String,clauseIds: null == clauseIds ? _self.clauseIds : clauseIds // ignore: cast_nullable_to_non_nullable
as List<String>,riderClauseIds: null == riderClauseIds ? _self.riderClauseIds : riderClauseIds // ignore: cast_nullable_to_non_nullable
as List<String>,publicSupport: null == publicSupport ? _self.publicSupport : publicSupport // ignore: cast_nullable_to_non_nullable
as int,leanShift: null == leanShift ? _self.leanShift : leanShift // ignore: cast_nullable_to_non_nullable
as Map<String, int>,priceMetFor: null == priceMetFor ? _self.priceMetFor : priceMetFor // ignore: cast_nullable_to_non_nullable
as Set<String>,whip: freezed == whip ? _self.whip : whip // ignore: cast_nullable_to_non_nullable
as String?,sitePlaceId: freezed == sitePlaceId ? _self.sitePlaceId : sitePlaceId // ignore: cast_nullable_to_non_nullable
as String?,funderId: freezed == funderId ? _self.funderId : funderId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Bill].
extension BillPatterns on Bill {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Bill value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Bill() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Bill value)  $default,){
final _that = this;
switch (_that) {
case _Bill():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Bill value)?  $default,){
final _that = this;
switch (_that) {
case _Bill() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String templateId,  String title,  String sponsor,  List<String> clauseIds,  List<String> riderClauseIds,  int publicSupport,  Map<String, int> leanShift,  Set<String> priceMetFor,  String? whip,  String? sitePlaceId,  String? funderId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Bill() when $default != null:
return $default(_that.id,_that.templateId,_that.title,_that.sponsor,_that.clauseIds,_that.riderClauseIds,_that.publicSupport,_that.leanShift,_that.priceMetFor,_that.whip,_that.sitePlaceId,_that.funderId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String templateId,  String title,  String sponsor,  List<String> clauseIds,  List<String> riderClauseIds,  int publicSupport,  Map<String, int> leanShift,  Set<String> priceMetFor,  String? whip,  String? sitePlaceId,  String? funderId)  $default,) {final _that = this;
switch (_that) {
case _Bill():
return $default(_that.id,_that.templateId,_that.title,_that.sponsor,_that.clauseIds,_that.riderClauseIds,_that.publicSupport,_that.leanShift,_that.priceMetFor,_that.whip,_that.sitePlaceId,_that.funderId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String templateId,  String title,  String sponsor,  List<String> clauseIds,  List<String> riderClauseIds,  int publicSupport,  Map<String, int> leanShift,  Set<String> priceMetFor,  String? whip,  String? sitePlaceId,  String? funderId)?  $default,) {final _that = this;
switch (_that) {
case _Bill() when $default != null:
return $default(_that.id,_that.templateId,_that.title,_that.sponsor,_that.clauseIds,_that.riderClauseIds,_that.publicSupport,_that.leanShift,_that.priceMetFor,_that.whip,_that.sitePlaceId,_that.funderId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Bill implements Bill {
  const _Bill({required this.id, required this.templateId, required this.title, required this.sponsor, required  List<String> clauseIds,  List<String> riderClauseIds = const [], required this.publicSupport,  Map<String, int> leanShift = const {},  Set<String> priceMetFor = const {}, this.whip, this.sitePlaceId, this.funderId}): _clauseIds = clauseIds,_riderClauseIds = riderClauseIds,_leanShift = leanShift,_priceMetFor = priceMetFor;
  factory _Bill.fromJson(Map<String, dynamic> json) => _$BillFromJson(json);

@override final  String id;
@override final  String templateId;
@override final  String title;
@override final  String sponsor;
 final  List<String> _clauseIds;
@override List<String> get clauseIds {
  if (_clauseIds is EqualUnmodifiableListView) return _clauseIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clauseIds);
}

 final  List<String> _riderClauseIds;
@override@JsonKey() List<String> get riderClauseIds {
  if (_riderClauseIds is EqualUnmodifiableListView) return _riderClauseIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_riderClauseIds);
}

@override final  int publicSupport;
/// charId -> accumulated meeting shift this week.
 final  Map<String, int> _leanShift;
/// charId -> accumulated meeting shift this week.
@override@JsonKey() Map<String, int> get leanShift {
  if (_leanShift is EqualUnmodifiableMapView) return _leanShift;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_leanShift);
}

 final  Set<String> _priceMetFor;
@override@JsonKey() Set<String> get priceMetFor {
  if (_priceMetFor is EqualUnmodifiableSetView) return _priceMetFor;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_priceMetFor);
}

/// The party whip on the bill (yes | no | free), from the template at
/// tier 3; null below tier 3.
@override final  String? whip;
/// The place the player chose for the bill's sited clause, if any. Stale
/// when that clause has been cut: nothing reads it then.
@override final  String? sitePlaceId;
/// Who the player chose to pay for the bill: a `FunderDef` id, or
/// `deal:` and a donor's id. Null for nobody.
@override final  String? funderId;

/// Create a copy of Bill
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BillCopyWith<_Bill> get copyWith => __$BillCopyWithImpl<_Bill>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BillToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Bill&&(identical(other.id, id) || other.id == id)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.title, title) || other.title == title)&&(identical(other.sponsor, sponsor) || other.sponsor == sponsor)&&const DeepCollectionEquality().equals(other.clauseIds, _clauseIds)&&const DeepCollectionEquality().equals(other.riderClauseIds, _riderClauseIds)&&(identical(other.publicSupport, publicSupport) || other.publicSupport == publicSupport)&&const DeepCollectionEquality().equals(other.leanShift, _leanShift)&&const DeepCollectionEquality().equals(other.priceMetFor, _priceMetFor)&&(identical(other.whip, whip) || other.whip == whip)&&(identical(other.sitePlaceId, sitePlaceId) || other.sitePlaceId == sitePlaceId)&&(identical(other.funderId, funderId) || other.funderId == funderId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,templateId,title,sponsor,const DeepCollectionEquality().hash(_clauseIds),const DeepCollectionEquality().hash(_riderClauseIds),publicSupport,const DeepCollectionEquality().hash(_leanShift),const DeepCollectionEquality().hash(_priceMetFor),whip,sitePlaceId,funderId);
}

@override
String toString() {
    return 'Bill(id: $id, templateId: $templateId, title: $title, sponsor: $sponsor, clauseIds: $clauseIds, riderClauseIds: $riderClauseIds, publicSupport: $publicSupport, leanShift: $leanShift, priceMetFor: $priceMetFor, whip: $whip, sitePlaceId: $sitePlaceId, funderId: $funderId)';
}


}

/// @nodoc
abstract mixin class _$BillCopyWith<$Res> implements $BillCopyWith<$Res> {
  factory _$BillCopyWith(_Bill value, $Res Function(_Bill) _then) = __$BillCopyWithImpl;
@override @useResult
$Res call({
 String id, String templateId, String title, String sponsor, List<String> clauseIds, List<String> riderClauseIds, int publicSupport, Map<String, int> leanShift, Set<String> priceMetFor, String? whip, String? sitePlaceId, String? funderId
});




}
/// @nodoc
class __$BillCopyWithImpl<$Res>
    implements _$BillCopyWith<$Res> {
  __$BillCopyWithImpl(this._self, this._then);

  final _Bill _self;
  final $Res Function(_Bill) _then;

/// Create a copy of Bill
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? templateId = null,Object? title = null,Object? sponsor = null,Object? clauseIds = null,Object? riderClauseIds = null,Object? publicSupport = null,Object? leanShift = null,Object? priceMetFor = null,Object? whip = freezed,Object? sitePlaceId = freezed,Object? funderId = freezed,}) {
  return _then(_Bill(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,templateId: null == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sponsor: null == sponsor ? _self.sponsor : sponsor // ignore: cast_nullable_to_non_nullable
as String,clauseIds: null == clauseIds ? _self._clauseIds : clauseIds // ignore: cast_nullable_to_non_nullable
as List<String>,riderClauseIds: null == riderClauseIds ? _self._riderClauseIds : riderClauseIds // ignore: cast_nullable_to_non_nullable
as List<String>,publicSupport: null == publicSupport ? _self.publicSupport : publicSupport // ignore: cast_nullable_to_non_nullable
as int,leanShift: null == leanShift ? _self._leanShift : leanShift // ignore: cast_nullable_to_non_nullable
as Map<String, int>,priceMetFor: null == priceMetFor ? _self._priceMetFor : priceMetFor // ignore: cast_nullable_to_non_nullable
as Set<String>,whip: freezed == whip ? _self.whip : whip // ignore: cast_nullable_to_non_nullable
as String?,sitePlaceId: freezed == sitePlaceId ? _self.sitePlaceId : sitePlaceId // ignore: cast_nullable_to_non_nullable
as String?,funderId: freezed == funderId ? _self.funderId : funderId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Iou {

 String get id; String get creditorId;/// 'player' or a character id.
 String get debtorId; String? get demandTag; bool get calledIn;
/// Create a copy of Iou
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IouCopyWith<Iou> get copyWith => _$IouCopyWithImpl<Iou>(this as Iou, _$identity);

  /// Serializes this Iou to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Iou;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Iou&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.creditorId, _this.creditorId) || other.creditorId == _this.creditorId)&&(identical(other.debtorId, _this.debtorId) || other.debtorId == _this.debtorId)&&(identical(other.demandTag, _this.demandTag) || other.demandTag == _this.demandTag)&&(identical(other.calledIn, _this.calledIn) || other.calledIn == _this.calledIn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Iou;
  return Object.hash(runtimeType,_this.id,_this.creditorId,_this.debtorId,_this.demandTag,_this.calledIn);
}

@override
String toString() {
  final _this = this as Iou;
  return 'Iou(id: ${_this.id}, creditorId: ${_this.creditorId}, debtorId: ${_this.debtorId}, demandTag: ${_this.demandTag}, calledIn: ${_this.calledIn})';
}


}

/// @nodoc
abstract mixin class $IouCopyWith<$Res>  {
  factory $IouCopyWith(Iou value, $Res Function(Iou) _then) = _$IouCopyWithImpl;
@useResult
$Res call({
 String id, String creditorId, String debtorId, String? demandTag, bool calledIn
});




}
/// @nodoc
class _$IouCopyWithImpl<$Res>
    implements $IouCopyWith<$Res> {
  _$IouCopyWithImpl(this._self, this._then);

  final Iou _self;
  final $Res Function(Iou) _then;

/// Create a copy of Iou
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? creditorId = null,Object? debtorId = null,Object? demandTag = freezed,Object? calledIn = null,}) {
  return _then(Iou(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,creditorId: null == creditorId ? _self.creditorId : creditorId // ignore: cast_nullable_to_non_nullable
as String,debtorId: null == debtorId ? _self.debtorId : debtorId // ignore: cast_nullable_to_non_nullable
as String,demandTag: freezed == demandTag ? _self.demandTag : demandTag // ignore: cast_nullable_to_non_nullable
as String?,calledIn: null == calledIn ? _self.calledIn : calledIn // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Iou].
extension IouPatterns on Iou {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Iou value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Iou() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Iou value)  $default,){
final _that = this;
switch (_that) {
case _Iou():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Iou value)?  $default,){
final _that = this;
switch (_that) {
case _Iou() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String creditorId,  String debtorId,  String? demandTag,  bool calledIn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Iou() when $default != null:
return $default(_that.id,_that.creditorId,_that.debtorId,_that.demandTag,_that.calledIn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String creditorId,  String debtorId,  String? demandTag,  bool calledIn)  $default,) {final _that = this;
switch (_that) {
case _Iou():
return $default(_that.id,_that.creditorId,_that.debtorId,_that.demandTag,_that.calledIn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String creditorId,  String debtorId,  String? demandTag,  bool calledIn)?  $default,) {final _that = this;
switch (_that) {
case _Iou() when $default != null:
return $default(_that.id,_that.creditorId,_that.debtorId,_that.demandTag,_that.calledIn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Iou implements Iou {
  const _Iou({required this.id, required this.creditorId, required this.debtorId, this.demandTag, this.calledIn = false});
  factory _Iou.fromJson(Map<String, dynamic> json) => _$IouFromJson(json);

@override final  String id;
@override final  String creditorId;
/// 'player' or a character id.
@override final  String debtorId;
@override final  String? demandTag;
@override@JsonKey() final  bool calledIn;

/// Create a copy of Iou
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IouCopyWith<_Iou> get copyWith => __$IouCopyWithImpl<_Iou>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IouToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Iou&&(identical(other.id, id) || other.id == id)&&(identical(other.creditorId, creditorId) || other.creditorId == creditorId)&&(identical(other.debtorId, debtorId) || other.debtorId == debtorId)&&(identical(other.demandTag, demandTag) || other.demandTag == demandTag)&&(identical(other.calledIn, calledIn) || other.calledIn == calledIn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,creditorId,debtorId,demandTag,calledIn);
}

@override
String toString() {
    return 'Iou(id: $id, creditorId: $creditorId, debtorId: $debtorId, demandTag: $demandTag, calledIn: $calledIn)';
}


}

/// @nodoc
abstract mixin class _$IouCopyWith<$Res> implements $IouCopyWith<$Res> {
  factory _$IouCopyWith(_Iou value, $Res Function(_Iou) _then) = __$IouCopyWithImpl;
@override @useResult
$Res call({
 String id, String creditorId, String debtorId, String? demandTag, bool calledIn
});




}
/// @nodoc
class __$IouCopyWithImpl<$Res>
    implements _$IouCopyWith<$Res> {
  __$IouCopyWithImpl(this._self, this._then);

  final _Iou _self;
  final $Res Function(_Iou) _then;

/// Create a copy of Iou
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? creditorId = null,Object? debtorId = null,Object? demandTag = freezed,Object? calledIn = null,}) {
  return _then(_Iou(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,creditorId: null == creditorId ? _self.creditorId : creditorId // ignore: cast_nullable_to_non_nullable
as String,debtorId: null == debtorId ? _self.debtorId : debtorId // ignore: cast_nullable_to_non_nullable
as String,demandTag: freezed == demandTag ? _self.demandTag : demandTag // ignore: cast_nullable_to_non_nullable
as String?,calledIn: null == calledIn ? _self.calledIn : calledIn // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Evidence {

 String get id;/// A `LogKind` name.
 String get kind; String? get characterId;/// 1..3
 int get severity; int get week; bool get published;/// The tier the deal was made at; with [week] it names the moment.
 int get tier;/// Already in someone's hands: the journalist ignores the heat floor
/// for it (Task 5).
 bool get leaked;/// Paid away: never published.
 bool get buried;
/// Create a copy of Evidence
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvidenceCopyWith<Evidence> get copyWith => _$EvidenceCopyWithImpl<Evidence>(this as Evidence, _$identity);

  /// Serializes this Evidence to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Evidence;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Evidence&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.characterId, _this.characterId) || other.characterId == _this.characterId)&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&(identical(other.week, _this.week) || other.week == _this.week)&&(identical(other.published, _this.published) || other.published == _this.published)&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&(identical(other.leaked, _this.leaked) || other.leaked == _this.leaked)&&(identical(other.buried, _this.buried) || other.buried == _this.buried));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Evidence;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.characterId,_this.severity,_this.week,_this.published,_this.tier,_this.leaked,_this.buried);
}

@override
String toString() {
  final _this = this as Evidence;
  return 'Evidence(id: ${_this.id}, kind: ${_this.kind}, characterId: ${_this.characterId}, severity: ${_this.severity}, week: ${_this.week}, published: ${_this.published}, tier: ${_this.tier}, leaked: ${_this.leaked}, buried: ${_this.buried})';
}


}

/// @nodoc
abstract mixin class $EvidenceCopyWith<$Res>  {
  factory $EvidenceCopyWith(Evidence value, $Res Function(Evidence) _then) = _$EvidenceCopyWithImpl;
@useResult
$Res call({
 String id, String kind, String? characterId, int severity, int week, bool published, int tier, bool leaked, bool buried
});




}
/// @nodoc
class _$EvidenceCopyWithImpl<$Res>
    implements $EvidenceCopyWith<$Res> {
  _$EvidenceCopyWithImpl(this._self, this._then);

  final Evidence _self;
  final $Res Function(Evidence) _then;

/// Create a copy of Evidence
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? characterId = freezed,Object? severity = null,Object? week = null,Object? published = null,Object? tier = null,Object? leaked = null,Object? buried = null,}) {
  return _then(Evidence(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,characterId: freezed == characterId ? _self.characterId : characterId // ignore: cast_nullable_to_non_nullable
as String?,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as int,week: null == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as int,published: null == published ? _self.published : published // ignore: cast_nullable_to_non_nullable
as bool,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,leaked: null == leaked ? _self.leaked : leaked // ignore: cast_nullable_to_non_nullable
as bool,buried: null == buried ? _self.buried : buried // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Evidence].
extension EvidencePatterns on Evidence {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Evidence value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Evidence() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Evidence value)  $default,){
final _that = this;
switch (_that) {
case _Evidence():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Evidence value)?  $default,){
final _that = this;
switch (_that) {
case _Evidence() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String kind,  String? characterId,  int severity,  int week,  bool published,  int tier,  bool leaked,  bool buried)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Evidence() when $default != null:
return $default(_that.id,_that.kind,_that.characterId,_that.severity,_that.week,_that.published,_that.tier,_that.leaked,_that.buried);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String kind,  String? characterId,  int severity,  int week,  bool published,  int tier,  bool leaked,  bool buried)  $default,) {final _that = this;
switch (_that) {
case _Evidence():
return $default(_that.id,_that.kind,_that.characterId,_that.severity,_that.week,_that.published,_that.tier,_that.leaked,_that.buried);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String kind,  String? characterId,  int severity,  int week,  bool published,  int tier,  bool leaked,  bool buried)?  $default,) {final _that = this;
switch (_that) {
case _Evidence() when $default != null:
return $default(_that.id,_that.kind,_that.characterId,_that.severity,_that.week,_that.published,_that.tier,_that.leaked,_that.buried);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Evidence implements Evidence {
  const _Evidence({required this.id, required this.kind, this.characterId, required this.severity, required this.week, this.published = false, this.tier = 1, this.leaked = false, this.buried = false});
  factory _Evidence.fromJson(Map<String, dynamic> json) => _$EvidenceFromJson(json);

@override final  String id;
/// A `LogKind` name.
@override final  String kind;
@override final  String? characterId;
/// 1..3
@override final  int severity;
@override final  int week;
@override@JsonKey() final  bool published;
/// The tier the deal was made at; with [week] it names the moment.
@override@JsonKey() final  int tier;
/// Already in someone's hands: the journalist ignores the heat floor
/// for it (Task 5).
@override@JsonKey() final  bool leaked;
/// Paid away: never published.
@override@JsonKey() final  bool buried;

/// Create a copy of Evidence
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvidenceCopyWith<_Evidence> get copyWith => __$EvidenceCopyWithImpl<_Evidence>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvidenceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Evidence&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.characterId, characterId) || other.characterId == characterId)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.week, week) || other.week == week)&&(identical(other.published, published) || other.published == published)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.leaked, leaked) || other.leaked == leaked)&&(identical(other.buried, buried) || other.buried == buried));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,characterId,severity,week,published,tier,leaked,buried);
}

@override
String toString() {
    return 'Evidence(id: $id, kind: $kind, characterId: $characterId, severity: $severity, week: $week, published: $published, tier: $tier, leaked: $leaked, buried: $buried)';
}


}

/// @nodoc
abstract mixin class _$EvidenceCopyWith<$Res> implements $EvidenceCopyWith<$Res> {
  factory _$EvidenceCopyWith(_Evidence value, $Res Function(_Evidence) _then) = __$EvidenceCopyWithImpl;
@override @useResult
$Res call({
 String id, String kind, String? characterId, int severity, int week, bool published, int tier, bool leaked, bool buried
});




}
/// @nodoc
class __$EvidenceCopyWithImpl<$Res>
    implements _$EvidenceCopyWith<$Res> {
  __$EvidenceCopyWithImpl(this._self, this._then);

  final _Evidence _self;
  final $Res Function(_Evidence) _then;

/// Create a copy of Evidence
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? characterId = freezed,Object? severity = null,Object? week = null,Object? published = null,Object? tier = null,Object? leaked = null,Object? buried = null,}) {
  return _then(_Evidence(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,characterId: freezed == characterId ? _self.characterId : characterId // ignore: cast_nullable_to_non_nullable
as String?,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as int,week: null == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as int,published: null == published ? _self.published : published // ignore: cast_nullable_to_non_nullable
as bool,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,leaked: null == leaked ? _self.leaked : leaked // ignore: cast_nullable_to_non_nullable
as bool,buried: null == buried ? _self.buried : buried // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Scandal {

 String get evidenceId; int get severity; int get week;/// The tier it broke at; only this tier's scandals weigh on its election.
 int get tier;/// Whose scandal it is: a character id, or null for the player's own.
/// Only the player's count toward disgrace and the election.
 String? get subjectId;
/// Create a copy of Scandal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScandalCopyWith<Scandal> get copyWith => _$ScandalCopyWithImpl<Scandal>(this as Scandal, _$identity);

  /// Serializes this Scandal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Scandal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Scandal&&(identical(other.evidenceId, _this.evidenceId) || other.evidenceId == _this.evidenceId)&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&(identical(other.week, _this.week) || other.week == _this.week)&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&(identical(other.subjectId, _this.subjectId) || other.subjectId == _this.subjectId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Scandal;
  return Object.hash(runtimeType,_this.evidenceId,_this.severity,_this.week,_this.tier,_this.subjectId);
}

@override
String toString() {
  final _this = this as Scandal;
  return 'Scandal(evidenceId: ${_this.evidenceId}, severity: ${_this.severity}, week: ${_this.week}, tier: ${_this.tier}, subjectId: ${_this.subjectId})';
}


}

/// @nodoc
abstract mixin class $ScandalCopyWith<$Res>  {
  factory $ScandalCopyWith(Scandal value, $Res Function(Scandal) _then) = _$ScandalCopyWithImpl;
@useResult
$Res call({
 String evidenceId, int severity, int week, int tier, String? subjectId
});




}
/// @nodoc
class _$ScandalCopyWithImpl<$Res>
    implements $ScandalCopyWith<$Res> {
  _$ScandalCopyWithImpl(this._self, this._then);

  final Scandal _self;
  final $Res Function(Scandal) _then;

/// Create a copy of Scandal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? evidenceId = null,Object? severity = null,Object? week = null,Object? tier = null,Object? subjectId = freezed,}) {
  return _then(Scandal(
evidenceId: null == evidenceId ? _self.evidenceId : evidenceId // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as int,week: null == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as int,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,subjectId: freezed == subjectId ? _self.subjectId : subjectId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Scandal].
extension ScandalPatterns on Scandal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Scandal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Scandal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Scandal value)  $default,){
final _that = this;
switch (_that) {
case _Scandal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Scandal value)?  $default,){
final _that = this;
switch (_that) {
case _Scandal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String evidenceId,  int severity,  int week,  int tier,  String? subjectId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Scandal() when $default != null:
return $default(_that.evidenceId,_that.severity,_that.week,_that.tier,_that.subjectId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String evidenceId,  int severity,  int week,  int tier,  String? subjectId)  $default,) {final _that = this;
switch (_that) {
case _Scandal():
return $default(_that.evidenceId,_that.severity,_that.week,_that.tier,_that.subjectId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String evidenceId,  int severity,  int week,  int tier,  String? subjectId)?  $default,) {final _that = this;
switch (_that) {
case _Scandal() when $default != null:
return $default(_that.evidenceId,_that.severity,_that.week,_that.tier,_that.subjectId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Scandal implements Scandal {
  const _Scandal({required this.evidenceId, required this.severity, required this.week, this.tier = 1, this.subjectId});
  factory _Scandal.fromJson(Map<String, dynamic> json) => _$ScandalFromJson(json);

@override final  String evidenceId;
@override final  int severity;
@override final  int week;
/// The tier it broke at; only this tier's scandals weigh on its election.
@override@JsonKey() final  int tier;
/// Whose scandal it is: a character id, or null for the player's own.
/// Only the player's count toward disgrace and the election.
@override final  String? subjectId;

/// Create a copy of Scandal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScandalCopyWith<_Scandal> get copyWith => __$ScandalCopyWithImpl<_Scandal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScandalToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Scandal&&(identical(other.evidenceId, evidenceId) || other.evidenceId == evidenceId)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.week, week) || other.week == week)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.subjectId, subjectId) || other.subjectId == subjectId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,evidenceId,severity,week,tier,subjectId);
}

@override
String toString() {
    return 'Scandal(evidenceId: $evidenceId, severity: $severity, week: $week, tier: $tier, subjectId: $subjectId)';
}


}

/// @nodoc
abstract mixin class _$ScandalCopyWith<$Res> implements $ScandalCopyWith<$Res> {
  factory _$ScandalCopyWith(_Scandal value, $Res Function(_Scandal) _then) = __$ScandalCopyWithImpl;
@override @useResult
$Res call({
 String evidenceId, int severity, int week, int tier, String? subjectId
});




}
/// @nodoc
class __$ScandalCopyWithImpl<$Res>
    implements _$ScandalCopyWith<$Res> {
  __$ScandalCopyWithImpl(this._self, this._then);

  final _Scandal _self;
  final $Res Function(_Scandal) _then;

/// Create a copy of Scandal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? evidenceId = null,Object? severity = null,Object? week = null,Object? tier = null,Object? subjectId = freezed,}) {
  return _then(_Scandal(
evidenceId: null == evidenceId ? _self.evidenceId : evidenceId // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as int,week: null == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as int,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,subjectId: freezed == subjectId ? _self.subjectId : subjectId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Resources {

 int get money; int get publicOpinion; int get heat;
/// Create a copy of Resources
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResourcesCopyWith<Resources> get copyWith => _$ResourcesCopyWithImpl<Resources>(this as Resources, _$identity);

  /// Serializes this Resources to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Resources;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Resources&&(identical(other.money, _this.money) || other.money == _this.money)&&(identical(other.publicOpinion, _this.publicOpinion) || other.publicOpinion == _this.publicOpinion)&&(identical(other.heat, _this.heat) || other.heat == _this.heat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Resources;
  return Object.hash(runtimeType,_this.money,_this.publicOpinion,_this.heat);
}

@override
String toString() {
  final _this = this as Resources;
  return 'Resources(money: ${_this.money}, publicOpinion: ${_this.publicOpinion}, heat: ${_this.heat})';
}


}

/// @nodoc
abstract mixin class $ResourcesCopyWith<$Res>  {
  factory $ResourcesCopyWith(Resources value, $Res Function(Resources) _then) = _$ResourcesCopyWithImpl;
@useResult
$Res call({
 int money, int publicOpinion, int heat
});




}
/// @nodoc
class _$ResourcesCopyWithImpl<$Res>
    implements $ResourcesCopyWith<$Res> {
  _$ResourcesCopyWithImpl(this._self, this._then);

  final Resources _self;
  final $Res Function(Resources) _then;

/// Create a copy of Resources
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? money = null,Object? publicOpinion = null,Object? heat = null,}) {
  return _then(Resources(
money: null == money ? _self.money : money // ignore: cast_nullable_to_non_nullable
as int,publicOpinion: null == publicOpinion ? _self.publicOpinion : publicOpinion // ignore: cast_nullable_to_non_nullable
as int,heat: null == heat ? _self.heat : heat // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Resources].
extension ResourcesPatterns on Resources {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Resources value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Resources() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Resources value)  $default,){
final _that = this;
switch (_that) {
case _Resources():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Resources value)?  $default,){
final _that = this;
switch (_that) {
case _Resources() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int money,  int publicOpinion,  int heat)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Resources() when $default != null:
return $default(_that.money,_that.publicOpinion,_that.heat);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int money,  int publicOpinion,  int heat)  $default,) {final _that = this;
switch (_that) {
case _Resources():
return $default(_that.money,_that.publicOpinion,_that.heat);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int money,  int publicOpinion,  int heat)?  $default,) {final _that = this;
switch (_that) {
case _Resources() when $default != null:
return $default(_that.money,_that.publicOpinion,_that.heat);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Resources implements Resources {
  const _Resources({required this.money, required this.publicOpinion, this.heat = 0});
  factory _Resources.fromJson(Map<String, dynamic> json) => _$ResourcesFromJson(json);

@override final  int money;
@override final  int publicOpinion;
@override@JsonKey() final  int heat;

/// Create a copy of Resources
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResourcesCopyWith<_Resources> get copyWith => __$ResourcesCopyWithImpl<_Resources>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResourcesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Resources&&(identical(other.money, money) || other.money == money)&&(identical(other.publicOpinion, publicOpinion) || other.publicOpinion == publicOpinion)&&(identical(other.heat, heat) || other.heat == heat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,money,publicOpinion,heat);
}

@override
String toString() {
    return 'Resources(money: $money, publicOpinion: $publicOpinion, heat: $heat)';
}


}

/// @nodoc
abstract mixin class _$ResourcesCopyWith<$Res> implements $ResourcesCopyWith<$Res> {
  factory _$ResourcesCopyWith(_Resources value, $Res Function(_Resources) _then) = __$ResourcesCopyWithImpl;
@override @useResult
$Res call({
 int money, int publicOpinion, int heat
});




}
/// @nodoc
class __$ResourcesCopyWithImpl<$Res>
    implements _$ResourcesCopyWith<$Res> {
  __$ResourcesCopyWithImpl(this._self, this._then);

  final _Resources _self;
  final $Res Function(_Resources) _then;

/// Create a copy of Resources
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? money = null,Object? publicOpinion = null,Object? heat = null,}) {
  return _then(_Resources(
money: null == money ? _self.money : money // ignore: cast_nullable_to_non_nullable
as int,publicOpinion: null == publicOpinion ? _self.publicOpinion : publicOpinion // ignore: cast_nullable_to_non_nullable
as int,heat: null == heat ? _self.heat : heat // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PlaceState {

/// What has been dumped there, 0..5.
 int get burden;/// How the place feels toward the player, -100..100.
 int get mood; bool get organised;/// Given pollution or an eyesore this term.
 bool get burdened;
/// Create a copy of PlaceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceStateCopyWith<PlaceState> get copyWith => _$PlaceStateCopyWithImpl<PlaceState>(this as PlaceState, _$identity);

  /// Serializes this PlaceState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlaceState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceState&&(identical(other.burden, _this.burden) || other.burden == _this.burden)&&(identical(other.mood, _this.mood) || other.mood == _this.mood)&&(identical(other.organised, _this.organised) || other.organised == _this.organised)&&(identical(other.burdened, _this.burdened) || other.burdened == _this.burdened));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlaceState;
  return Object.hash(runtimeType,_this.burden,_this.mood,_this.organised,_this.burdened);
}

@override
String toString() {
  final _this = this as PlaceState;
  return 'PlaceState(burden: ${_this.burden}, mood: ${_this.mood}, organised: ${_this.organised}, burdened: ${_this.burdened})';
}


}

/// @nodoc
abstract mixin class $PlaceStateCopyWith<$Res>  {
  factory $PlaceStateCopyWith(PlaceState value, $Res Function(PlaceState) _then) = _$PlaceStateCopyWithImpl;
@useResult
$Res call({
 int burden, int mood, bool organised, bool burdened
});




}
/// @nodoc
class _$PlaceStateCopyWithImpl<$Res>
    implements $PlaceStateCopyWith<$Res> {
  _$PlaceStateCopyWithImpl(this._self, this._then);

  final PlaceState _self;
  final $Res Function(PlaceState) _then;

/// Create a copy of PlaceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? burden = null,Object? mood = null,Object? organised = null,Object? burdened = null,}) {
  return _then(PlaceState(
burden: null == burden ? _self.burden : burden // ignore: cast_nullable_to_non_nullable
as int,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as int,organised: null == organised ? _self.organised : organised // ignore: cast_nullable_to_non_nullable
as bool,burdened: null == burdened ? _self.burdened : burdened // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaceState].
extension PlaceStatePatterns on PlaceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaceState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaceState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaceState value)  $default,){
final _that = this;
switch (_that) {
case _PlaceState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaceState value)?  $default,){
final _that = this;
switch (_that) {
case _PlaceState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int burden,  int mood,  bool organised,  bool burdened)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaceState() when $default != null:
return $default(_that.burden,_that.mood,_that.organised,_that.burdened);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int burden,  int mood,  bool organised,  bool burdened)  $default,) {final _that = this;
switch (_that) {
case _PlaceState():
return $default(_that.burden,_that.mood,_that.organised,_that.burdened);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int burden,  int mood,  bool organised,  bool burdened)?  $default,) {final _that = this;
switch (_that) {
case _PlaceState() when $default != null:
return $default(_that.burden,_that.mood,_that.organised,_that.burdened);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlaceState implements PlaceState {
  const _PlaceState({this.burden = 0, this.mood = 0, this.organised = false, this.burdened = false});
  factory _PlaceState.fromJson(Map<String, dynamic> json) => _$PlaceStateFromJson(json);

/// What has been dumped there, 0..5.
@override@JsonKey() final  int burden;
/// How the place feels toward the player, -100..100.
@override@JsonKey() final  int mood;
@override@JsonKey() final  bool organised;
/// Given pollution or an eyesore this term.
@override@JsonKey() final  bool burdened;

/// Create a copy of PlaceState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaceStateCopyWith<_PlaceState> get copyWith => __$PlaceStateCopyWithImpl<_PlaceState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaceStateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaceState&&(identical(other.burden, burden) || other.burden == burden)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.organised, organised) || other.organised == organised)&&(identical(other.burdened, burdened) || other.burdened == burdened));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,burden,mood,organised,burdened);
}

@override
String toString() {
    return 'PlaceState(burden: $burden, mood: $mood, organised: $organised, burdened: $burdened)';
}


}

/// @nodoc
abstract mixin class _$PlaceStateCopyWith<$Res> implements $PlaceStateCopyWith<$Res> {
  factory _$PlaceStateCopyWith(_PlaceState value, $Res Function(_PlaceState) _then) = __$PlaceStateCopyWithImpl;
@override @useResult
$Res call({
 int burden, int mood, bool organised, bool burdened
});




}
/// @nodoc
class __$PlaceStateCopyWithImpl<$Res>
    implements _$PlaceStateCopyWith<$Res> {
  __$PlaceStateCopyWithImpl(this._self, this._then);

  final _PlaceState _self;
  final $Res Function(_PlaceState) _then;

/// Create a copy of PlaceState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? burden = null,Object? mood = null,Object? organised = null,Object? burdened = null,}) {
  return _then(_PlaceState(
burden: null == burden ? _self.burden : burden // ignore: cast_nullable_to_non_nullable
as int,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as int,organised: null == organised ? _self.organised : organised // ignore: cast_nullable_to_non_nullable
as bool,burdened: null == burdened ? _self.burdened : burdened // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Knowledge {

 bool get priceKnown; bool get fearKnown;/// -1 = never.
 int get leanKnownWeek; bool get secretKnown;/// The player has offered to keep their secret quiet (once only).
 bool get secretBuried;
/// Create a copy of Knowledge
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KnowledgeCopyWith<Knowledge> get copyWith => _$KnowledgeCopyWithImpl<Knowledge>(this as Knowledge, _$identity);

  /// Serializes this Knowledge to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Knowledge;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Knowledge&&(identical(other.priceKnown, _this.priceKnown) || other.priceKnown == _this.priceKnown)&&(identical(other.fearKnown, _this.fearKnown) || other.fearKnown == _this.fearKnown)&&(identical(other.leanKnownWeek, _this.leanKnownWeek) || other.leanKnownWeek == _this.leanKnownWeek)&&(identical(other.secretKnown, _this.secretKnown) || other.secretKnown == _this.secretKnown)&&(identical(other.secretBuried, _this.secretBuried) || other.secretBuried == _this.secretBuried));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Knowledge;
  return Object.hash(runtimeType,_this.priceKnown,_this.fearKnown,_this.leanKnownWeek,_this.secretKnown,_this.secretBuried);
}

@override
String toString() {
  final _this = this as Knowledge;
  return 'Knowledge(priceKnown: ${_this.priceKnown}, fearKnown: ${_this.fearKnown}, leanKnownWeek: ${_this.leanKnownWeek}, secretKnown: ${_this.secretKnown}, secretBuried: ${_this.secretBuried})';
}


}

/// @nodoc
abstract mixin class $KnowledgeCopyWith<$Res>  {
  factory $KnowledgeCopyWith(Knowledge value, $Res Function(Knowledge) _then) = _$KnowledgeCopyWithImpl;
@useResult
$Res call({
 bool priceKnown, bool fearKnown, int leanKnownWeek, bool secretKnown, bool secretBuried
});




}
/// @nodoc
class _$KnowledgeCopyWithImpl<$Res>
    implements $KnowledgeCopyWith<$Res> {
  _$KnowledgeCopyWithImpl(this._self, this._then);

  final Knowledge _self;
  final $Res Function(Knowledge) _then;

/// Create a copy of Knowledge
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? priceKnown = null,Object? fearKnown = null,Object? leanKnownWeek = null,Object? secretKnown = null,Object? secretBuried = null,}) {
  return _then(Knowledge(
priceKnown: null == priceKnown ? _self.priceKnown : priceKnown // ignore: cast_nullable_to_non_nullable
as bool,fearKnown: null == fearKnown ? _self.fearKnown : fearKnown // ignore: cast_nullable_to_non_nullable
as bool,leanKnownWeek: null == leanKnownWeek ? _self.leanKnownWeek : leanKnownWeek // ignore: cast_nullable_to_non_nullable
as int,secretKnown: null == secretKnown ? _self.secretKnown : secretKnown // ignore: cast_nullable_to_non_nullable
as bool,secretBuried: null == secretBuried ? _self.secretBuried : secretBuried // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Knowledge].
extension KnowledgePatterns on Knowledge {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Knowledge value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Knowledge() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Knowledge value)  $default,){
final _that = this;
switch (_that) {
case _Knowledge():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Knowledge value)?  $default,){
final _that = this;
switch (_that) {
case _Knowledge() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool priceKnown,  bool fearKnown,  int leanKnownWeek,  bool secretKnown,  bool secretBuried)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Knowledge() when $default != null:
return $default(_that.priceKnown,_that.fearKnown,_that.leanKnownWeek,_that.secretKnown,_that.secretBuried);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool priceKnown,  bool fearKnown,  int leanKnownWeek,  bool secretKnown,  bool secretBuried)  $default,) {final _that = this;
switch (_that) {
case _Knowledge():
return $default(_that.priceKnown,_that.fearKnown,_that.leanKnownWeek,_that.secretKnown,_that.secretBuried);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool priceKnown,  bool fearKnown,  int leanKnownWeek,  bool secretKnown,  bool secretBuried)?  $default,) {final _that = this;
switch (_that) {
case _Knowledge() when $default != null:
return $default(_that.priceKnown,_that.fearKnown,_that.leanKnownWeek,_that.secretKnown,_that.secretBuried);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Knowledge implements Knowledge {
  const _Knowledge({this.priceKnown = false, this.fearKnown = false, this.leanKnownWeek = -1, this.secretKnown = false, this.secretBuried = false});
  factory _Knowledge.fromJson(Map<String, dynamic> json) => _$KnowledgeFromJson(json);

@override@JsonKey() final  bool priceKnown;
@override@JsonKey() final  bool fearKnown;
/// -1 = never.
@override@JsonKey() final  int leanKnownWeek;
@override@JsonKey() final  bool secretKnown;
/// The player has offered to keep their secret quiet (once only).
@override@JsonKey() final  bool secretBuried;

/// Create a copy of Knowledge
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KnowledgeCopyWith<_Knowledge> get copyWith => __$KnowledgeCopyWithImpl<_Knowledge>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KnowledgeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Knowledge&&(identical(other.priceKnown, priceKnown) || other.priceKnown == priceKnown)&&(identical(other.fearKnown, fearKnown) || other.fearKnown == fearKnown)&&(identical(other.leanKnownWeek, leanKnownWeek) || other.leanKnownWeek == leanKnownWeek)&&(identical(other.secretKnown, secretKnown) || other.secretKnown == secretKnown)&&(identical(other.secretBuried, secretBuried) || other.secretBuried == secretBuried));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,priceKnown,fearKnown,leanKnownWeek,secretKnown,secretBuried);
}

@override
String toString() {
    return 'Knowledge(priceKnown: $priceKnown, fearKnown: $fearKnown, leanKnownWeek: $leanKnownWeek, secretKnown: $secretKnown, secretBuried: $secretBuried)';
}


}

/// @nodoc
abstract mixin class _$KnowledgeCopyWith<$Res> implements $KnowledgeCopyWith<$Res> {
  factory _$KnowledgeCopyWith(_Knowledge value, $Res Function(_Knowledge) _then) = __$KnowledgeCopyWithImpl;
@override @useResult
$Res call({
 bool priceKnown, bool fearKnown, int leanKnownWeek, bool secretKnown, bool secretBuried
});




}
/// @nodoc
class __$KnowledgeCopyWithImpl<$Res>
    implements _$KnowledgeCopyWith<$Res> {
  __$KnowledgeCopyWithImpl(this._self, this._then);

  final _Knowledge _self;
  final $Res Function(_Knowledge) _then;

/// Create a copy of Knowledge
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? priceKnown = null,Object? fearKnown = null,Object? leanKnownWeek = null,Object? secretKnown = null,Object? secretBuried = null,}) {
  return _then(_Knowledge(
priceKnown: null == priceKnown ? _self.priceKnown : priceKnown // ignore: cast_nullable_to_non_nullable
as bool,fearKnown: null == fearKnown ? _self.fearKnown : fearKnown // ignore: cast_nullable_to_non_nullable
as bool,leanKnownWeek: null == leanKnownWeek ? _self.leanKnownWeek : leanKnownWeek // ignore: cast_nullable_to_non_nullable
as int,secretKnown: null == secretKnown ? _self.secretKnown : secretKnown // ignore: cast_nullable_to_non_nullable
as bool,secretBuried: null == secretBuried ? _self.secretBuried : secretBuried // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Exchange {

 Move get move; String get outcomeKey; String get line; Map<String, int> get deltas;
/// Create a copy of Exchange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExchangeCopyWith<Exchange> get copyWith => _$ExchangeCopyWithImpl<Exchange>(this as Exchange, _$identity);

  /// Serializes this Exchange to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Exchange;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Exchange&&(identical(other.move, _this.move) || other.move == _this.move)&&(identical(other.outcomeKey, _this.outcomeKey) || other.outcomeKey == _this.outcomeKey)&&(identical(other.line, _this.line) || other.line == _this.line)&&const DeepCollectionEquality().equals(other.deltas, _this.deltas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Exchange;
  return Object.hash(runtimeType,_this.move,_this.outcomeKey,_this.line,const DeepCollectionEquality().hash(_this.deltas));
}

@override
String toString() {
  final _this = this as Exchange;
  return 'Exchange(move: ${_this.move}, outcomeKey: ${_this.outcomeKey}, line: ${_this.line}, deltas: ${_this.deltas})';
}


}

/// @nodoc
abstract mixin class $ExchangeCopyWith<$Res>  {
  factory $ExchangeCopyWith(Exchange value, $Res Function(Exchange) _then) = _$ExchangeCopyWithImpl;
@useResult
$Res call({
 Move move, String outcomeKey, String line, Map<String, int> deltas
});


$MoveCopyWith<$Res> get move;

}
/// @nodoc
class _$ExchangeCopyWithImpl<$Res>
    implements $ExchangeCopyWith<$Res> {
  _$ExchangeCopyWithImpl(this._self, this._then);

  final Exchange _self;
  final $Res Function(Exchange) _then;

/// Create a copy of Exchange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? move = null,Object? outcomeKey = null,Object? line = null,Object? deltas = null,}) {
  return _then(Exchange(
move: null == move ? _self.move : move // ignore: cast_nullable_to_non_nullable
as Move,outcomeKey: null == outcomeKey ? _self.outcomeKey : outcomeKey // ignore: cast_nullable_to_non_nullable
as String,line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String,deltas: null == deltas ? _self.deltas : deltas // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}
/// Create a copy of Exchange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoveCopyWith<$Res> get move {
  
  return $MoveCopyWith<$Res>(_self.move, (value) {
    return _then(_self.copyWith(move: value));
  });
}
}


/// Adds pattern-matching-related methods to [Exchange].
extension ExchangePatterns on Exchange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Exchange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Exchange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Exchange value)  $default,){
final _that = this;
switch (_that) {
case _Exchange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Exchange value)?  $default,){
final _that = this;
switch (_that) {
case _Exchange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Move move,  String outcomeKey,  String line,  Map<String, int> deltas)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Exchange() when $default != null:
return $default(_that.move,_that.outcomeKey,_that.line,_that.deltas);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Move move,  String outcomeKey,  String line,  Map<String, int> deltas)  $default,) {final _that = this;
switch (_that) {
case _Exchange():
return $default(_that.move,_that.outcomeKey,_that.line,_that.deltas);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Move move,  String outcomeKey,  String line,  Map<String, int> deltas)?  $default,) {final _that = this;
switch (_that) {
case _Exchange() when $default != null:
return $default(_that.move,_that.outcomeKey,_that.line,_that.deltas);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Exchange implements Exchange {
  const _Exchange({required this.move, required this.outcomeKey, required this.line,  Map<String, int> deltas = const {}}): _deltas = deltas;
  factory _Exchange.fromJson(Map<String, dynamic> json) => _$ExchangeFromJson(json);

@override final  Move move;
@override final  String outcomeKey;
@override final  String line;
 final  Map<String, int> _deltas;
@override@JsonKey() Map<String, int> get deltas {
  if (_deltas is EqualUnmodifiableMapView) return _deltas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_deltas);
}


/// Create a copy of Exchange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExchangeCopyWith<_Exchange> get copyWith => __$ExchangeCopyWithImpl<_Exchange>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExchangeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Exchange&&(identical(other.move, move) || other.move == move)&&(identical(other.outcomeKey, outcomeKey) || other.outcomeKey == outcomeKey)&&(identical(other.line, line) || other.line == line)&&const DeepCollectionEquality().equals(other.deltas, _deltas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,move,outcomeKey,line,const DeepCollectionEquality().hash(_deltas));
}

@override
String toString() {
    return 'Exchange(move: $move, outcomeKey: $outcomeKey, line: $line, deltas: $deltas)';
}


}

/// @nodoc
abstract mixin class _$ExchangeCopyWith<$Res> implements $ExchangeCopyWith<$Res> {
  factory _$ExchangeCopyWith(_Exchange value, $Res Function(_Exchange) _then) = __$ExchangeCopyWithImpl;
@override @useResult
$Res call({
 Move move, String outcomeKey, String line, Map<String, int> deltas
});


@override $MoveCopyWith<$Res> get move;

}
/// @nodoc
class __$ExchangeCopyWithImpl<$Res>
    implements _$ExchangeCopyWith<$Res> {
  __$ExchangeCopyWithImpl(this._self, this._then);

  final _Exchange _self;
  final $Res Function(_Exchange) _then;

/// Create a copy of Exchange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? move = null,Object? outcomeKey = null,Object? line = null,Object? deltas = null,}) {
  return _then(_Exchange(
move: null == move ? _self.move : move // ignore: cast_nullable_to_non_nullable
as Move,outcomeKey: null == outcomeKey ? _self.outcomeKey : outcomeKey // ignore: cast_nullable_to_non_nullable
as String,line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String,deltas: null == deltas ? _self._deltas : deltas // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}

/// Create a copy of Exchange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoveCopyWith<$Res> get move {
  
  return $MoveCopyWith<$Res>(_self.move, (value) {
    return _then(_self.copyWith(move: value));
  });
}
}


/// @nodoc
mixin _$MeetingState {

 String get characterId;/// This meeting's number in the career, from 0: tells apart meetings
/// with the same character in one week.
 int get ordinal; int get exchanges; int get patience; List<Exchange> get transcript; bool get probedOnce; Set<String> get movesUsed;
/// Create a copy of MeetingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeetingStateCopyWith<MeetingState> get copyWith => _$MeetingStateCopyWithImpl<MeetingState>(this as MeetingState, _$identity);

  /// Serializes this MeetingState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeetingState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeetingState&&(identical(other.characterId, _this.characterId) || other.characterId == _this.characterId)&&(identical(other.ordinal, _this.ordinal) || other.ordinal == _this.ordinal)&&(identical(other.exchanges, _this.exchanges) || other.exchanges == _this.exchanges)&&(identical(other.patience, _this.patience) || other.patience == _this.patience)&&const DeepCollectionEquality().equals(other.transcript, _this.transcript)&&(identical(other.probedOnce, _this.probedOnce) || other.probedOnce == _this.probedOnce)&&const DeepCollectionEquality().equals(other.movesUsed, _this.movesUsed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeetingState;
  return Object.hash(runtimeType,_this.characterId,_this.ordinal,_this.exchanges,_this.patience,const DeepCollectionEquality().hash(_this.transcript),_this.probedOnce,const DeepCollectionEquality().hash(_this.movesUsed));
}

@override
String toString() {
  final _this = this as MeetingState;
  return 'MeetingState(characterId: ${_this.characterId}, ordinal: ${_this.ordinal}, exchanges: ${_this.exchanges}, patience: ${_this.patience}, transcript: ${_this.transcript}, probedOnce: ${_this.probedOnce}, movesUsed: ${_this.movesUsed})';
}


}

/// @nodoc
abstract mixin class $MeetingStateCopyWith<$Res>  {
  factory $MeetingStateCopyWith(MeetingState value, $Res Function(MeetingState) _then) = _$MeetingStateCopyWithImpl;
@useResult
$Res call({
 String characterId, int ordinal, int exchanges, int patience, List<Exchange> transcript, bool probedOnce, Set<String> movesUsed
});




}
/// @nodoc
class _$MeetingStateCopyWithImpl<$Res>
    implements $MeetingStateCopyWith<$Res> {
  _$MeetingStateCopyWithImpl(this._self, this._then);

  final MeetingState _self;
  final $Res Function(MeetingState) _then;

/// Create a copy of MeetingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? characterId = null,Object? ordinal = null,Object? exchanges = null,Object? patience = null,Object? transcript = null,Object? probedOnce = null,Object? movesUsed = null,}) {
  return _then(MeetingState(
characterId: null == characterId ? _self.characterId : characterId // ignore: cast_nullable_to_non_nullable
as String,ordinal: null == ordinal ? _self.ordinal : ordinal // ignore: cast_nullable_to_non_nullable
as int,exchanges: null == exchanges ? _self.exchanges : exchanges // ignore: cast_nullable_to_non_nullable
as int,patience: null == patience ? _self.patience : patience // ignore: cast_nullable_to_non_nullable
as int,transcript: null == transcript ? _self.transcript : transcript // ignore: cast_nullable_to_non_nullable
as List<Exchange>,probedOnce: null == probedOnce ? _self.probedOnce : probedOnce // ignore: cast_nullable_to_non_nullable
as bool,movesUsed: null == movesUsed ? _self.movesUsed : movesUsed // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MeetingState].
extension MeetingStatePatterns on MeetingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeetingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeetingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeetingState value)  $default,){
final _that = this;
switch (_that) {
case _MeetingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeetingState value)?  $default,){
final _that = this;
switch (_that) {
case _MeetingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String characterId,  int ordinal,  int exchanges,  int patience,  List<Exchange> transcript,  bool probedOnce,  Set<String> movesUsed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeetingState() when $default != null:
return $default(_that.characterId,_that.ordinal,_that.exchanges,_that.patience,_that.transcript,_that.probedOnce,_that.movesUsed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String characterId,  int ordinal,  int exchanges,  int patience,  List<Exchange> transcript,  bool probedOnce,  Set<String> movesUsed)  $default,) {final _that = this;
switch (_that) {
case _MeetingState():
return $default(_that.characterId,_that.ordinal,_that.exchanges,_that.patience,_that.transcript,_that.probedOnce,_that.movesUsed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String characterId,  int ordinal,  int exchanges,  int patience,  List<Exchange> transcript,  bool probedOnce,  Set<String> movesUsed)?  $default,) {final _that = this;
switch (_that) {
case _MeetingState() when $default != null:
return $default(_that.characterId,_that.ordinal,_that.exchanges,_that.patience,_that.transcript,_that.probedOnce,_that.movesUsed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeetingState implements MeetingState {
  const _MeetingState({required this.characterId, this.ordinal = 0, this.exchanges = 0, required this.patience,  List<Exchange> transcript = const [], this.probedOnce = false,  Set<String> movesUsed = const {}}): _transcript = transcript,_movesUsed = movesUsed;
  factory _MeetingState.fromJson(Map<String, dynamic> json) => _$MeetingStateFromJson(json);

@override final  String characterId;
/// This meeting's number in the career, from 0: tells apart meetings
/// with the same character in one week.
@override@JsonKey() final  int ordinal;
@override@JsonKey() final  int exchanges;
@override final  int patience;
 final  List<Exchange> _transcript;
@override@JsonKey() List<Exchange> get transcript {
  if (_transcript is EqualUnmodifiableListView) return _transcript;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transcript);
}

@override@JsonKey() final  bool probedOnce;
 final  Set<String> _movesUsed;
@override@JsonKey() Set<String> get movesUsed {
  if (_movesUsed is EqualUnmodifiableSetView) return _movesUsed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_movesUsed);
}


/// Create a copy of MeetingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeetingStateCopyWith<_MeetingState> get copyWith => __$MeetingStateCopyWithImpl<_MeetingState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeetingStateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeetingState&&(identical(other.characterId, characterId) || other.characterId == characterId)&&(identical(other.ordinal, ordinal) || other.ordinal == ordinal)&&(identical(other.exchanges, exchanges) || other.exchanges == exchanges)&&(identical(other.patience, patience) || other.patience == patience)&&const DeepCollectionEquality().equals(other.transcript, _transcript)&&(identical(other.probedOnce, probedOnce) || other.probedOnce == probedOnce)&&const DeepCollectionEquality().equals(other.movesUsed, _movesUsed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,characterId,ordinal,exchanges,patience,const DeepCollectionEquality().hash(_transcript),probedOnce,const DeepCollectionEquality().hash(_movesUsed));
}

@override
String toString() {
    return 'MeetingState(characterId: $characterId, ordinal: $ordinal, exchanges: $exchanges, patience: $patience, transcript: $transcript, probedOnce: $probedOnce, movesUsed: $movesUsed)';
}


}

/// @nodoc
abstract mixin class _$MeetingStateCopyWith<$Res> implements $MeetingStateCopyWith<$Res> {
  factory _$MeetingStateCopyWith(_MeetingState value, $Res Function(_MeetingState) _then) = __$MeetingStateCopyWithImpl;
@override @useResult
$Res call({
 String characterId, int ordinal, int exchanges, int patience, List<Exchange> transcript, bool probedOnce, Set<String> movesUsed
});




}
/// @nodoc
class __$MeetingStateCopyWithImpl<$Res>
    implements _$MeetingStateCopyWith<$Res> {
  __$MeetingStateCopyWithImpl(this._self, this._then);

  final _MeetingState _self;
  final $Res Function(_MeetingState) _then;

/// Create a copy of MeetingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characterId = null,Object? ordinal = null,Object? exchanges = null,Object? patience = null,Object? transcript = null,Object? probedOnce = null,Object? movesUsed = null,}) {
  return _then(_MeetingState(
characterId: null == characterId ? _self.characterId : characterId // ignore: cast_nullable_to_non_nullable
as String,ordinal: null == ordinal ? _self.ordinal : ordinal // ignore: cast_nullable_to_non_nullable
as int,exchanges: null == exchanges ? _self.exchanges : exchanges // ignore: cast_nullable_to_non_nullable
as int,patience: null == patience ? _self.patience : patience // ignore: cast_nullable_to_non_nullable
as int,transcript: null == transcript ? _self._transcript : transcript // ignore: cast_nullable_to_non_nullable
as List<Exchange>,probedOnce: null == probedOnce ? _self.probedOnce : probedOnce // ignore: cast_nullable_to_non_nullable
as bool,movesUsed: null == movesUsed ? _self._movesUsed : movesUsed // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}


/// @nodoc
mixin _$LogEntry {

 LogKind get kind; int get week; String? get characterId; String? get billId; Map<String, Object?> get data;/// The tier it happened at; weeks restart at 1 each tier.
 int get tier;
/// Create a copy of LogEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogEntryCopyWith<LogEntry> get copyWith => _$LogEntryCopyWithImpl<LogEntry>(this as LogEntry, _$identity);

  /// Serializes this LogEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LogEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogEntry&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.week, _this.week) || other.week == _this.week)&&(identical(other.characterId, _this.characterId) || other.characterId == _this.characterId)&&(identical(other.billId, _this.billId) || other.billId == _this.billId)&&const DeepCollectionEquality().equals(other.data, _this.data)&&(identical(other.tier, _this.tier) || other.tier == _this.tier));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LogEntry;
  return Object.hash(runtimeType,_this.kind,_this.week,_this.characterId,_this.billId,const DeepCollectionEquality().hash(_this.data),_this.tier);
}

@override
String toString() {
  final _this = this as LogEntry;
  return 'LogEntry(kind: ${_this.kind}, week: ${_this.week}, characterId: ${_this.characterId}, billId: ${_this.billId}, data: ${_this.data}, tier: ${_this.tier})';
}


}

/// @nodoc
abstract mixin class $LogEntryCopyWith<$Res>  {
  factory $LogEntryCopyWith(LogEntry value, $Res Function(LogEntry) _then) = _$LogEntryCopyWithImpl;
@useResult
$Res call({
 LogKind kind, int week, String? characterId, String? billId, Map<String, Object?> data, int tier
});




}
/// @nodoc
class _$LogEntryCopyWithImpl<$Res>
    implements $LogEntryCopyWith<$Res> {
  _$LogEntryCopyWithImpl(this._self, this._then);

  final LogEntry _self;
  final $Res Function(LogEntry) _then;

/// Create a copy of LogEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? week = null,Object? characterId = freezed,Object? billId = freezed,Object? data = null,Object? tier = null,}) {
  return _then(LogEntry(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as LogKind,week: null == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as int,characterId: freezed == characterId ? _self.characterId : characterId // ignore: cast_nullable_to_non_nullable
as String?,billId: freezed == billId ? _self.billId : billId // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LogEntry].
extension LogEntryPatterns on LogEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogEntry value)  $default,){
final _that = this;
switch (_that) {
case _LogEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogEntry value)?  $default,){
final _that = this;
switch (_that) {
case _LogEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LogKind kind,  int week,  String? characterId,  String? billId,  Map<String, Object?> data,  int tier)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogEntry() when $default != null:
return $default(_that.kind,_that.week,_that.characterId,_that.billId,_that.data,_that.tier);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LogKind kind,  int week,  String? characterId,  String? billId,  Map<String, Object?> data,  int tier)  $default,) {final _that = this;
switch (_that) {
case _LogEntry():
return $default(_that.kind,_that.week,_that.characterId,_that.billId,_that.data,_that.tier);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LogKind kind,  int week,  String? characterId,  String? billId,  Map<String, Object?> data,  int tier)?  $default,) {final _that = this;
switch (_that) {
case _LogEntry() when $default != null:
return $default(_that.kind,_that.week,_that.characterId,_that.billId,_that.data,_that.tier);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LogEntry implements LogEntry {
  const _LogEntry({required this.kind, required this.week, this.characterId, this.billId,  Map<String, Object?> data = const {}, this.tier = 1}): _data = data;
  factory _LogEntry.fromJson(Map<String, dynamic> json) => _$LogEntryFromJson(json);

@override final  LogKind kind;
@override final  int week;
@override final  String? characterId;
@override final  String? billId;
 final  Map<String, Object?> _data;
@override@JsonKey() Map<String, Object?> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}

/// The tier it happened at; weeks restart at 1 each tier.
@override@JsonKey() final  int tier;

/// Create a copy of LogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogEntryCopyWith<_LogEntry> get copyWith => __$LogEntryCopyWithImpl<_LogEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LogEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogEntry&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.week, week) || other.week == week)&&(identical(other.characterId, characterId) || other.characterId == characterId)&&(identical(other.billId, billId) || other.billId == billId)&&const DeepCollectionEquality().equals(other.data, _data)&&(identical(other.tier, tier) || other.tier == tier));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,week,characterId,billId,const DeepCollectionEquality().hash(_data),tier);
}

@override
String toString() {
    return 'LogEntry(kind: $kind, week: $week, characterId: $characterId, billId: $billId, data: $data, tier: $tier)';
}


}

/// @nodoc
abstract mixin class _$LogEntryCopyWith<$Res> implements $LogEntryCopyWith<$Res> {
  factory _$LogEntryCopyWith(_LogEntry value, $Res Function(_LogEntry) _then) = __$LogEntryCopyWithImpl;
@override @useResult
$Res call({
 LogKind kind, int week, String? characterId, String? billId, Map<String, Object?> data, int tier
});




}
/// @nodoc
class __$LogEntryCopyWithImpl<$Res>
    implements _$LogEntryCopyWith<$Res> {
  __$LogEntryCopyWithImpl(this._self, this._then);

  final _LogEntry _self;
  final $Res Function(_LogEntry) _then;

/// Create a copy of LogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? week = null,Object? characterId = freezed,Object? billId = freezed,Object? data = null,Object? tier = null,}) {
  return _then(_LogEntry(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as LogKind,week: null == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as int,characterId: freezed == characterId ? _self.characterId : characterId // ignore: cast_nullable_to_non_nullable
as String?,billId: freezed == billId ? _self.billId : billId // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$DebateTurn {

 String get questionId; DebateMove get move; String get outcomeKey; int get delta;
/// Create a copy of DebateTurn
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebateTurnCopyWith<DebateTurn> get copyWith => _$DebateTurnCopyWithImpl<DebateTurn>(this as DebateTurn, _$identity);

  /// Serializes this DebateTurn to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DebateTurn;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DebateTurn&&(identical(other.questionId, _this.questionId) || other.questionId == _this.questionId)&&(identical(other.move, _this.move) || other.move == _this.move)&&(identical(other.outcomeKey, _this.outcomeKey) || other.outcomeKey == _this.outcomeKey)&&(identical(other.delta, _this.delta) || other.delta == _this.delta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DebateTurn;
  return Object.hash(runtimeType,_this.questionId,_this.move,_this.outcomeKey,_this.delta);
}

@override
String toString() {
  final _this = this as DebateTurn;
  return 'DebateTurn(questionId: ${_this.questionId}, move: ${_this.move}, outcomeKey: ${_this.outcomeKey}, delta: ${_this.delta})';
}


}

/// @nodoc
abstract mixin class $DebateTurnCopyWith<$Res>  {
  factory $DebateTurnCopyWith(DebateTurn value, $Res Function(DebateTurn) _then) = _$DebateTurnCopyWithImpl;
@useResult
$Res call({
 String questionId, DebateMove move, String outcomeKey, int delta
});




}
/// @nodoc
class _$DebateTurnCopyWithImpl<$Res>
    implements $DebateTurnCopyWith<$Res> {
  _$DebateTurnCopyWithImpl(this._self, this._then);

  final DebateTurn _self;
  final $Res Function(DebateTurn) _then;

/// Create a copy of DebateTurn
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionId = null,Object? move = null,Object? outcomeKey = null,Object? delta = null,}) {
  return _then(DebateTurn(
questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as String,move: null == move ? _self.move : move // ignore: cast_nullable_to_non_nullable
as DebateMove,outcomeKey: null == outcomeKey ? _self.outcomeKey : outcomeKey // ignore: cast_nullable_to_non_nullable
as String,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DebateTurn].
extension DebateTurnPatterns on DebateTurn {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DebateTurn value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DebateTurn() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DebateTurn value)  $default,){
final _that = this;
switch (_that) {
case _DebateTurn():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DebateTurn value)?  $default,){
final _that = this;
switch (_that) {
case _DebateTurn() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String questionId,  DebateMove move,  String outcomeKey,  int delta)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DebateTurn() when $default != null:
return $default(_that.questionId,_that.move,_that.outcomeKey,_that.delta);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String questionId,  DebateMove move,  String outcomeKey,  int delta)  $default,) {final _that = this;
switch (_that) {
case _DebateTurn():
return $default(_that.questionId,_that.move,_that.outcomeKey,_that.delta);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String questionId,  DebateMove move,  String outcomeKey,  int delta)?  $default,) {final _that = this;
switch (_that) {
case _DebateTurn() when $default != null:
return $default(_that.questionId,_that.move,_that.outcomeKey,_that.delta);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DebateTurn implements DebateTurn {
  const _DebateTurn({required this.questionId, required this.move, required this.outcomeKey, required this.delta});
  factory _DebateTurn.fromJson(Map<String, dynamic> json) => _$DebateTurnFromJson(json);

@override final  String questionId;
@override final  DebateMove move;
@override final  String outcomeKey;
@override final  int delta;

/// Create a copy of DebateTurn
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebateTurnCopyWith<_DebateTurn> get copyWith => __$DebateTurnCopyWithImpl<_DebateTurn>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DebateTurnToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebateTurn&&(identical(other.questionId, questionId) || other.questionId == questionId)&&(identical(other.move, move) || other.move == move)&&(identical(other.outcomeKey, outcomeKey) || other.outcomeKey == outcomeKey)&&(identical(other.delta, delta) || other.delta == delta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,questionId,move,outcomeKey,delta);
}

@override
String toString() {
    return 'DebateTurn(questionId: $questionId, move: $move, outcomeKey: $outcomeKey, delta: $delta)';
}


}

/// @nodoc
abstract mixin class _$DebateTurnCopyWith<$Res> implements $DebateTurnCopyWith<$Res> {
  factory _$DebateTurnCopyWith(_DebateTurn value, $Res Function(_DebateTurn) _then) = __$DebateTurnCopyWithImpl;
@override @useResult
$Res call({
 String questionId, DebateMove move, String outcomeKey, int delta
});




}
/// @nodoc
class __$DebateTurnCopyWithImpl<$Res>
    implements _$DebateTurnCopyWith<$Res> {
  __$DebateTurnCopyWithImpl(this._self, this._then);

  final _DebateTurn _self;
  final $Res Function(_DebateTurn) _then;

/// Create a copy of DebateTurn
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionId = null,Object? move = null,Object? outcomeKey = null,Object? delta = null,}) {
  return _then(_DebateTurn(
questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as String,move: null == move ? _self.move : move // ignore: cast_nullable_to_non_nullable
as DebateMove,outcomeKey: null == outcomeKey ? _self.outcomeKey : outcomeKey // ignore: cast_nullable_to_non_nullable
as String,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$DebateState {

 List<String> get questionIds; int get index; int get meter; List<DebateTurn> get turns;
/// Create a copy of DebateState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebateStateCopyWith<DebateState> get copyWith => _$DebateStateCopyWithImpl<DebateState>(this as DebateState, _$identity);

  /// Serializes this DebateState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DebateState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DebateState&&const DeepCollectionEquality().equals(other.questionIds, _this.questionIds)&&(identical(other.index, _this.index) || other.index == _this.index)&&(identical(other.meter, _this.meter) || other.meter == _this.meter)&&const DeepCollectionEquality().equals(other.turns, _this.turns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DebateState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.questionIds),_this.index,_this.meter,const DeepCollectionEquality().hash(_this.turns));
}

@override
String toString() {
  final _this = this as DebateState;
  return 'DebateState(questionIds: ${_this.questionIds}, index: ${_this.index}, meter: ${_this.meter}, turns: ${_this.turns})';
}


}

/// @nodoc
abstract mixin class $DebateStateCopyWith<$Res>  {
  factory $DebateStateCopyWith(DebateState value, $Res Function(DebateState) _then) = _$DebateStateCopyWithImpl;
@useResult
$Res call({
 List<String> questionIds, int index, int meter, List<DebateTurn> turns
});




}
/// @nodoc
class _$DebateStateCopyWithImpl<$Res>
    implements $DebateStateCopyWith<$Res> {
  _$DebateStateCopyWithImpl(this._self, this._then);

  final DebateState _self;
  final $Res Function(DebateState) _then;

/// Create a copy of DebateState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionIds = null,Object? index = null,Object? meter = null,Object? turns = null,}) {
  return _then(DebateState(
questionIds: null == questionIds ? _self.questionIds : questionIds // ignore: cast_nullable_to_non_nullable
as List<String>,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,meter: null == meter ? _self.meter : meter // ignore: cast_nullable_to_non_nullable
as int,turns: null == turns ? _self.turns : turns // ignore: cast_nullable_to_non_nullable
as List<DebateTurn>,
  ));
}

}


/// Adds pattern-matching-related methods to [DebateState].
extension DebateStatePatterns on DebateState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DebateState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DebateState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DebateState value)  $default,){
final _that = this;
switch (_that) {
case _DebateState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DebateState value)?  $default,){
final _that = this;
switch (_that) {
case _DebateState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> questionIds,  int index,  int meter,  List<DebateTurn> turns)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DebateState() when $default != null:
return $default(_that.questionIds,_that.index,_that.meter,_that.turns);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> questionIds,  int index,  int meter,  List<DebateTurn> turns)  $default,) {final _that = this;
switch (_that) {
case _DebateState():
return $default(_that.questionIds,_that.index,_that.meter,_that.turns);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> questionIds,  int index,  int meter,  List<DebateTurn> turns)?  $default,) {final _that = this;
switch (_that) {
case _DebateState() when $default != null:
return $default(_that.questionIds,_that.index,_that.meter,_that.turns);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DebateState implements DebateState {
  const _DebateState({required  List<String> questionIds, this.index = 0, this.meter = 0,  List<DebateTurn> turns = const []}): _questionIds = questionIds,_turns = turns;
  factory _DebateState.fromJson(Map<String, dynamic> json) => _$DebateStateFromJson(json);

 final  List<String> _questionIds;
@override List<String> get questionIds {
  if (_questionIds is EqualUnmodifiableListView) return _questionIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questionIds);
}

@override@JsonKey() final  int index;
@override@JsonKey() final  int meter;
 final  List<DebateTurn> _turns;
@override@JsonKey() List<DebateTurn> get turns {
  if (_turns is EqualUnmodifiableListView) return _turns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_turns);
}


/// Create a copy of DebateState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebateStateCopyWith<_DebateState> get copyWith => __$DebateStateCopyWithImpl<_DebateState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DebateStateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebateState&&const DeepCollectionEquality().equals(other.questionIds, _questionIds)&&(identical(other.index, index) || other.index == index)&&(identical(other.meter, meter) || other.meter == meter)&&const DeepCollectionEquality().equals(other.turns, _turns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_questionIds),index,meter,const DeepCollectionEquality().hash(_turns));
}

@override
String toString() {
    return 'DebateState(questionIds: $questionIds, index: $index, meter: $meter, turns: $turns)';
}


}

/// @nodoc
abstract mixin class _$DebateStateCopyWith<$Res> implements $DebateStateCopyWith<$Res> {
  factory _$DebateStateCopyWith(_DebateState value, $Res Function(_DebateState) _then) = __$DebateStateCopyWithImpl;
@override @useResult
$Res call({
 List<String> questionIds, int index, int meter, List<DebateTurn> turns
});




}
/// @nodoc
class __$DebateStateCopyWithImpl<$Res>
    implements _$DebateStateCopyWith<$Res> {
  __$DebateStateCopyWithImpl(this._self, this._then);

  final _DebateState _self;
  final $Res Function(_DebateState) _then;

/// Create a copy of DebateState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionIds = null,Object? index = null,Object? meter = null,Object? turns = null,}) {
  return _then(_DebateState(
questionIds: null == questionIds ? _self._questionIds : questionIds // ignore: cast_nullable_to_non_nullable
as List<String>,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,meter: null == meter ? _self.meter : meter // ignore: cast_nullable_to_non_nullable
as int,turns: null == turns ? _self._turns : turns // ignore: cast_nullable_to_non_nullable
as List<DebateTurn>,
  ));
}


}


/// @nodoc
mixin _$BackgroundEffects {

 int get startMoney; int get startOpinion; int get donorTrust; int get journalistTrust; int get rivalTrust; int get councillorTrust;/// Added to the dig chance (before its cap).
 double get digChance;/// Added to every campaign's opinion gain.
 int get goPublicOpinion;/// Added to the journalist's weekly publish chance.
 double get publishChance;
/// Create a copy of BackgroundEffects
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackgroundEffectsCopyWith<BackgroundEffects> get copyWith => _$BackgroundEffectsCopyWithImpl<BackgroundEffects>(this as BackgroundEffects, _$identity);

  /// Serializes this BackgroundEffects to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackgroundEffects;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackgroundEffects&&(identical(other.startMoney, _this.startMoney) || other.startMoney == _this.startMoney)&&(identical(other.startOpinion, _this.startOpinion) || other.startOpinion == _this.startOpinion)&&(identical(other.donorTrust, _this.donorTrust) || other.donorTrust == _this.donorTrust)&&(identical(other.journalistTrust, _this.journalistTrust) || other.journalistTrust == _this.journalistTrust)&&(identical(other.rivalTrust, _this.rivalTrust) || other.rivalTrust == _this.rivalTrust)&&(identical(other.councillorTrust, _this.councillorTrust) || other.councillorTrust == _this.councillorTrust)&&(identical(other.digChance, _this.digChance) || other.digChance == _this.digChance)&&(identical(other.goPublicOpinion, _this.goPublicOpinion) || other.goPublicOpinion == _this.goPublicOpinion)&&(identical(other.publishChance, _this.publishChance) || other.publishChance == _this.publishChance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackgroundEffects;
  return Object.hash(runtimeType,_this.startMoney,_this.startOpinion,_this.donorTrust,_this.journalistTrust,_this.rivalTrust,_this.councillorTrust,_this.digChance,_this.goPublicOpinion,_this.publishChance);
}

@override
String toString() {
  final _this = this as BackgroundEffects;
  return 'BackgroundEffects(startMoney: ${_this.startMoney}, startOpinion: ${_this.startOpinion}, donorTrust: ${_this.donorTrust}, journalistTrust: ${_this.journalistTrust}, rivalTrust: ${_this.rivalTrust}, councillorTrust: ${_this.councillorTrust}, digChance: ${_this.digChance}, goPublicOpinion: ${_this.goPublicOpinion}, publishChance: ${_this.publishChance})';
}


}

/// @nodoc
abstract mixin class $BackgroundEffectsCopyWith<$Res>  {
  factory $BackgroundEffectsCopyWith(BackgroundEffects value, $Res Function(BackgroundEffects) _then) = _$BackgroundEffectsCopyWithImpl;
@useResult
$Res call({
 int startMoney, int startOpinion, int donorTrust, int journalistTrust, int rivalTrust, int councillorTrust, double digChance, int goPublicOpinion, double publishChance
});




}
/// @nodoc
class _$BackgroundEffectsCopyWithImpl<$Res>
    implements $BackgroundEffectsCopyWith<$Res> {
  _$BackgroundEffectsCopyWithImpl(this._self, this._then);

  final BackgroundEffects _self;
  final $Res Function(BackgroundEffects) _then;

/// Create a copy of BackgroundEffects
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? startMoney = null,Object? startOpinion = null,Object? donorTrust = null,Object? journalistTrust = null,Object? rivalTrust = null,Object? councillorTrust = null,Object? digChance = null,Object? goPublicOpinion = null,Object? publishChance = null,}) {
  return _then(BackgroundEffects(
startMoney: null == startMoney ? _self.startMoney : startMoney // ignore: cast_nullable_to_non_nullable
as int,startOpinion: null == startOpinion ? _self.startOpinion : startOpinion // ignore: cast_nullable_to_non_nullable
as int,donorTrust: null == donorTrust ? _self.donorTrust : donorTrust // ignore: cast_nullable_to_non_nullable
as int,journalistTrust: null == journalistTrust ? _self.journalistTrust : journalistTrust // ignore: cast_nullable_to_non_nullable
as int,rivalTrust: null == rivalTrust ? _self.rivalTrust : rivalTrust // ignore: cast_nullable_to_non_nullable
as int,councillorTrust: null == councillorTrust ? _self.councillorTrust : councillorTrust // ignore: cast_nullable_to_non_nullable
as int,digChance: null == digChance ? _self.digChance : digChance // ignore: cast_nullable_to_non_nullable
as double,goPublicOpinion: null == goPublicOpinion ? _self.goPublicOpinion : goPublicOpinion // ignore: cast_nullable_to_non_nullable
as int,publishChance: null == publishChance ? _self.publishChance : publishChance // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [BackgroundEffects].
extension BackgroundEffectsPatterns on BackgroundEffects {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackgroundEffects value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackgroundEffects() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackgroundEffects value)  $default,){
final _that = this;
switch (_that) {
case _BackgroundEffects():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackgroundEffects value)?  $default,){
final _that = this;
switch (_that) {
case _BackgroundEffects() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int startMoney,  int startOpinion,  int donorTrust,  int journalistTrust,  int rivalTrust,  int councillorTrust,  double digChance,  int goPublicOpinion,  double publishChance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackgroundEffects() when $default != null:
return $default(_that.startMoney,_that.startOpinion,_that.donorTrust,_that.journalistTrust,_that.rivalTrust,_that.councillorTrust,_that.digChance,_that.goPublicOpinion,_that.publishChance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int startMoney,  int startOpinion,  int donorTrust,  int journalistTrust,  int rivalTrust,  int councillorTrust,  double digChance,  int goPublicOpinion,  double publishChance)  $default,) {final _that = this;
switch (_that) {
case _BackgroundEffects():
return $default(_that.startMoney,_that.startOpinion,_that.donorTrust,_that.journalistTrust,_that.rivalTrust,_that.councillorTrust,_that.digChance,_that.goPublicOpinion,_that.publishChance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int startMoney,  int startOpinion,  int donorTrust,  int journalistTrust,  int rivalTrust,  int councillorTrust,  double digChance,  int goPublicOpinion,  double publishChance)?  $default,) {final _that = this;
switch (_that) {
case _BackgroundEffects() when $default != null:
return $default(_that.startMoney,_that.startOpinion,_that.donorTrust,_that.journalistTrust,_that.rivalTrust,_that.councillorTrust,_that.digChance,_that.goPublicOpinion,_that.publishChance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackgroundEffects implements BackgroundEffects {
  const _BackgroundEffects({this.startMoney = 0, this.startOpinion = 0, this.donorTrust = 0, this.journalistTrust = 0, this.rivalTrust = 0, this.councillorTrust = 0, this.digChance = 0, this.goPublicOpinion = 0, this.publishChance = 0});
  factory _BackgroundEffects.fromJson(Map<String, dynamic> json) => _$BackgroundEffectsFromJson(json);

@override@JsonKey() final  int startMoney;
@override@JsonKey() final  int startOpinion;
@override@JsonKey() final  int donorTrust;
@override@JsonKey() final  int journalistTrust;
@override@JsonKey() final  int rivalTrust;
@override@JsonKey() final  int councillorTrust;
/// Added to the dig chance (before its cap).
@override@JsonKey() final  double digChance;
/// Added to every campaign's opinion gain.
@override@JsonKey() final  int goPublicOpinion;
/// Added to the journalist's weekly publish chance.
@override@JsonKey() final  double publishChance;

/// Create a copy of BackgroundEffects
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackgroundEffectsCopyWith<_BackgroundEffects> get copyWith => __$BackgroundEffectsCopyWithImpl<_BackgroundEffects>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackgroundEffectsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackgroundEffects&&(identical(other.startMoney, startMoney) || other.startMoney == startMoney)&&(identical(other.startOpinion, startOpinion) || other.startOpinion == startOpinion)&&(identical(other.donorTrust, donorTrust) || other.donorTrust == donorTrust)&&(identical(other.journalistTrust, journalistTrust) || other.journalistTrust == journalistTrust)&&(identical(other.rivalTrust, rivalTrust) || other.rivalTrust == rivalTrust)&&(identical(other.councillorTrust, councillorTrust) || other.councillorTrust == councillorTrust)&&(identical(other.digChance, digChance) || other.digChance == digChance)&&(identical(other.goPublicOpinion, goPublicOpinion) || other.goPublicOpinion == goPublicOpinion)&&(identical(other.publishChance, publishChance) || other.publishChance == publishChance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,startMoney,startOpinion,donorTrust,journalistTrust,rivalTrust,councillorTrust,digChance,goPublicOpinion,publishChance);
}

@override
String toString() {
    return 'BackgroundEffects(startMoney: $startMoney, startOpinion: $startOpinion, donorTrust: $donorTrust, journalistTrust: $journalistTrust, rivalTrust: $rivalTrust, councillorTrust: $councillorTrust, digChance: $digChance, goPublicOpinion: $goPublicOpinion, publishChance: $publishChance)';
}


}

/// @nodoc
abstract mixin class _$BackgroundEffectsCopyWith<$Res> implements $BackgroundEffectsCopyWith<$Res> {
  factory _$BackgroundEffectsCopyWith(_BackgroundEffects value, $Res Function(_BackgroundEffects) _then) = __$BackgroundEffectsCopyWithImpl;
@override @useResult
$Res call({
 int startMoney, int startOpinion, int donorTrust, int journalistTrust, int rivalTrust, int councillorTrust, double digChance, int goPublicOpinion, double publishChance
});




}
/// @nodoc
class __$BackgroundEffectsCopyWithImpl<$Res>
    implements _$BackgroundEffectsCopyWith<$Res> {
  __$BackgroundEffectsCopyWithImpl(this._self, this._then);

  final _BackgroundEffects _self;
  final $Res Function(_BackgroundEffects) _then;

/// Create a copy of BackgroundEffects
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? startMoney = null,Object? startOpinion = null,Object? donorTrust = null,Object? journalistTrust = null,Object? rivalTrust = null,Object? councillorTrust = null,Object? digChance = null,Object? goPublicOpinion = null,Object? publishChance = null,}) {
  return _then(_BackgroundEffects(
startMoney: null == startMoney ? _self.startMoney : startMoney // ignore: cast_nullable_to_non_nullable
as int,startOpinion: null == startOpinion ? _self.startOpinion : startOpinion // ignore: cast_nullable_to_non_nullable
as int,donorTrust: null == donorTrust ? _self.donorTrust : donorTrust // ignore: cast_nullable_to_non_nullable
as int,journalistTrust: null == journalistTrust ? _self.journalistTrust : journalistTrust // ignore: cast_nullable_to_non_nullable
as int,rivalTrust: null == rivalTrust ? _self.rivalTrust : rivalTrust // ignore: cast_nullable_to_non_nullable
as int,councillorTrust: null == councillorTrust ? _self.councillorTrust : councillorTrust // ignore: cast_nullable_to_non_nullable
as int,digChance: null == digChance ? _self.digChance : digChance // ignore: cast_nullable_to_non_nullable
as double,goPublicOpinion: null == goPublicOpinion ? _self.goPublicOpinion : goPublicOpinion // ignore: cast_nullable_to_non_nullable
as int,publishChance: null == publishChance ? _self.publishChance : publishChance // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$CareerState {

 int get schemaVersion; int get seed; int get rngState; int get tier; int get week; WeekPhase get phase; int get actionsLeft; String get backgroundId; List<SimCharacter> get characters; String get playerId; String get rivalId; String get chiefId; String get journalistId;/// One slot kind per week: 'player' | 'rival' | 'crisisOrPlayer'.
 List<String> get billSchedule; Bill? get currentBill; List<Bill> get passedBills; List<Bill> get failedBills; WorldStats get worldStart; WorldStats get world; WorldStats get worldTarget; Resources get resources; List<Iou> get ious; List<Evidence> get evidence; List<Scandal> get scandals; Set<String> get endorsements; Map<String, Knowledge> get knowledge;/// Place id -> state, this tier's places only. Empty means the places
/// feature is off for the career.
 Map<String, PlaceState> get places;/// Public money the player's bills draw on. Null means the public
/// budget is off for the career.
 int? get pot; MeetingState? get meeting;/// Meetings opened so far this career; the next meeting's ordinal.
 int get meetingsStarted;/// The most recent meeting that ended, with its closing exchange.
 MeetingState? get lastMeeting; String? get currentEventId; String? get crisisTag;/// Events already drawn this career; never drawn again.
 List<String> get seenEventIds; Map<String, bool>? get playerVote;/// Donor ids already fundraised from; each donor gives once per career.
 Set<String> get donorsTapped;/// campaignId -> times run this career; repeats gain less opinion.
 Map<String, int> get campaignUses; List<LogEntry> get log; Ending? get ending; double? get finalScore; List<String> get codexUnlocked;/// World-fixed score of each tier whose election was won, in order.
 List<double> get tierScores;/// The player's standing with their party (tier 3).
 int get partyLoyalty;/// The player's party, drawn at promotion to tier 3.
 String? get playerPartyId;/// The player's party backs them: granted at promotion to tier 3, lost
/// when [partyLoyalty] falls under `partyEndorseLoyaltyMin`. Counts as
/// one endorsement at the election.
 bool get partyEndorsed;/// The rival was ruined and does not climb with the player.
 bool get rivalDestroyed;/// Characters who left a chamber, in the order they left.
 List<String> get retiredIds;/// Characters whose secret is already published, so each leaks once.
 Set<String> get leakedCharacterIds;/// The tier-3 debate, drawn after the last week of tier 3.
 DebateState? get debate;
/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CareerStateCopyWith<CareerState> get copyWith => _$CareerStateCopyWithImpl<CareerState>(this as CareerState, _$identity);

  /// Serializes this CareerState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CareerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CareerState&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion)&&(identical(other.seed, _this.seed) || other.seed == _this.seed)&&(identical(other.rngState, _this.rngState) || other.rngState == _this.rngState)&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&(identical(other.week, _this.week) || other.week == _this.week)&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.actionsLeft, _this.actionsLeft) || other.actionsLeft == _this.actionsLeft)&&(identical(other.backgroundId, _this.backgroundId) || other.backgroundId == _this.backgroundId)&&const DeepCollectionEquality().equals(other.characters, _this.characters)&&(identical(other.playerId, _this.playerId) || other.playerId == _this.playerId)&&(identical(other.rivalId, _this.rivalId) || other.rivalId == _this.rivalId)&&(identical(other.chiefId, _this.chiefId) || other.chiefId == _this.chiefId)&&(identical(other.journalistId, _this.journalistId) || other.journalistId == _this.journalistId)&&const DeepCollectionEquality().equals(other.billSchedule, _this.billSchedule)&&(identical(other.currentBill, _this.currentBill) || other.currentBill == _this.currentBill)&&const DeepCollectionEquality().equals(other.passedBills, _this.passedBills)&&const DeepCollectionEquality().equals(other.failedBills, _this.failedBills)&&(identical(other.worldStart, _this.worldStart) || other.worldStart == _this.worldStart)&&(identical(other.world, _this.world) || other.world == _this.world)&&(identical(other.worldTarget, _this.worldTarget) || other.worldTarget == _this.worldTarget)&&(identical(other.resources, _this.resources) || other.resources == _this.resources)&&const DeepCollectionEquality().equals(other.ious, _this.ious)&&const DeepCollectionEquality().equals(other.evidence, _this.evidence)&&const DeepCollectionEquality().equals(other.scandals, _this.scandals)&&const DeepCollectionEquality().equals(other.endorsements, _this.endorsements)&&const DeepCollectionEquality().equals(other.knowledge, _this.knowledge)&&const DeepCollectionEquality().equals(other.places, _this.places)&&(identical(other.pot, _this.pot) || other.pot == _this.pot)&&(identical(other.meeting, _this.meeting) || other.meeting == _this.meeting)&&(identical(other.meetingsStarted, _this.meetingsStarted) || other.meetingsStarted == _this.meetingsStarted)&&(identical(other.lastMeeting, _this.lastMeeting) || other.lastMeeting == _this.lastMeeting)&&(identical(other.currentEventId, _this.currentEventId) || other.currentEventId == _this.currentEventId)&&(identical(other.crisisTag, _this.crisisTag) || other.crisisTag == _this.crisisTag)&&const DeepCollectionEquality().equals(other.seenEventIds, _this.seenEventIds)&&const DeepCollectionEquality().equals(other.playerVote, _this.playerVote)&&const DeepCollectionEquality().equals(other.donorsTapped, _this.donorsTapped)&&const DeepCollectionEquality().equals(other.campaignUses, _this.campaignUses)&&const DeepCollectionEquality().equals(other.log, _this.log)&&(identical(other.ending, _this.ending) || other.ending == _this.ending)&&(identical(other.finalScore, _this.finalScore) || other.finalScore == _this.finalScore)&&const DeepCollectionEquality().equals(other.codexUnlocked, _this.codexUnlocked)&&const DeepCollectionEquality().equals(other.tierScores, _this.tierScores)&&(identical(other.partyLoyalty, _this.partyLoyalty) || other.partyLoyalty == _this.partyLoyalty)&&(identical(other.playerPartyId, _this.playerPartyId) || other.playerPartyId == _this.playerPartyId)&&(identical(other.partyEndorsed, _this.partyEndorsed) || other.partyEndorsed == _this.partyEndorsed)&&(identical(other.rivalDestroyed, _this.rivalDestroyed) || other.rivalDestroyed == _this.rivalDestroyed)&&const DeepCollectionEquality().equals(other.retiredIds, _this.retiredIds)&&const DeepCollectionEquality().equals(other.leakedCharacterIds, _this.leakedCharacterIds)&&(identical(other.debate, _this.debate) || other.debate == _this.debate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CareerState;
  return Object.hashAll([runtimeType,_this.schemaVersion,_this.seed,_this.rngState,_this.tier,_this.week,_this.phase,_this.actionsLeft,_this.backgroundId,const DeepCollectionEquality().hash(_this.characters),_this.playerId,_this.rivalId,_this.chiefId,_this.journalistId,const DeepCollectionEquality().hash(_this.billSchedule),_this.currentBill,const DeepCollectionEquality().hash(_this.passedBills),const DeepCollectionEquality().hash(_this.failedBills),_this.worldStart,_this.world,_this.worldTarget,_this.resources,const DeepCollectionEquality().hash(_this.ious),const DeepCollectionEquality().hash(_this.evidence),const DeepCollectionEquality().hash(_this.scandals),const DeepCollectionEquality().hash(_this.endorsements),const DeepCollectionEquality().hash(_this.knowledge),const DeepCollectionEquality().hash(_this.places),_this.pot,_this.meeting,_this.meetingsStarted,_this.lastMeeting,_this.currentEventId,_this.crisisTag,const DeepCollectionEquality().hash(_this.seenEventIds),const DeepCollectionEquality().hash(_this.playerVote),const DeepCollectionEquality().hash(_this.donorsTapped),const DeepCollectionEquality().hash(_this.campaignUses),const DeepCollectionEquality().hash(_this.log),_this.ending,_this.finalScore,const DeepCollectionEquality().hash(_this.codexUnlocked),const DeepCollectionEquality().hash(_this.tierScores),_this.partyLoyalty,_this.playerPartyId,_this.partyEndorsed,_this.rivalDestroyed,const DeepCollectionEquality().hash(_this.retiredIds),const DeepCollectionEquality().hash(_this.leakedCharacterIds),_this.debate]);
}

@override
String toString() {
  final _this = this as CareerState;
  return 'CareerState(schemaVersion: ${_this.schemaVersion}, seed: ${_this.seed}, rngState: ${_this.rngState}, tier: ${_this.tier}, week: ${_this.week}, phase: ${_this.phase}, actionsLeft: ${_this.actionsLeft}, backgroundId: ${_this.backgroundId}, characters: ${_this.characters}, playerId: ${_this.playerId}, rivalId: ${_this.rivalId}, chiefId: ${_this.chiefId}, journalistId: ${_this.journalistId}, billSchedule: ${_this.billSchedule}, currentBill: ${_this.currentBill}, passedBills: ${_this.passedBills}, failedBills: ${_this.failedBills}, worldStart: ${_this.worldStart}, world: ${_this.world}, worldTarget: ${_this.worldTarget}, resources: ${_this.resources}, ious: ${_this.ious}, evidence: ${_this.evidence}, scandals: ${_this.scandals}, endorsements: ${_this.endorsements}, knowledge: ${_this.knowledge}, places: ${_this.places}, pot: ${_this.pot}, meeting: ${_this.meeting}, meetingsStarted: ${_this.meetingsStarted}, lastMeeting: ${_this.lastMeeting}, currentEventId: ${_this.currentEventId}, crisisTag: ${_this.crisisTag}, seenEventIds: ${_this.seenEventIds}, playerVote: ${_this.playerVote}, donorsTapped: ${_this.donorsTapped}, campaignUses: ${_this.campaignUses}, log: ${_this.log}, ending: ${_this.ending}, finalScore: ${_this.finalScore}, codexUnlocked: ${_this.codexUnlocked}, tierScores: ${_this.tierScores}, partyLoyalty: ${_this.partyLoyalty}, playerPartyId: ${_this.playerPartyId}, partyEndorsed: ${_this.partyEndorsed}, rivalDestroyed: ${_this.rivalDestroyed}, retiredIds: ${_this.retiredIds}, leakedCharacterIds: ${_this.leakedCharacterIds}, debate: ${_this.debate})';
}


}

/// @nodoc
abstract mixin class $CareerStateCopyWith<$Res>  {
  factory $CareerStateCopyWith(CareerState value, $Res Function(CareerState) _then) = _$CareerStateCopyWithImpl;
@useResult
$Res call({
 int schemaVersion, int seed, int rngState, int tier, int week, WeekPhase phase, int actionsLeft, String backgroundId, List<SimCharacter> characters, String playerId, String rivalId, String chiefId, String journalistId, List<String> billSchedule, Bill? currentBill, List<Bill> passedBills, List<Bill> failedBills, WorldStats worldStart, WorldStats world, WorldStats worldTarget, Resources resources, List<Iou> ious, List<Evidence> evidence, List<Scandal> scandals, Set<String> endorsements, Map<String, Knowledge> knowledge, Map<String, PlaceState> places, int? pot, MeetingState? meeting, int meetingsStarted, MeetingState? lastMeeting, String? currentEventId, String? crisisTag, List<String> seenEventIds, Map<String, bool>? playerVote, Set<String> donorsTapped, Map<String, int> campaignUses, List<LogEntry> log, Ending? ending, double? finalScore, List<String> codexUnlocked, List<double> tierScores, int partyLoyalty, String? playerPartyId, bool partyEndorsed, bool rivalDestroyed, List<String> retiredIds, Set<String> leakedCharacterIds, DebateState? debate
});


$BillCopyWith<$Res>? get currentBill;$WorldStatsCopyWith<$Res> get worldStart;$WorldStatsCopyWith<$Res> get world;$WorldStatsCopyWith<$Res> get worldTarget;$ResourcesCopyWith<$Res> get resources;$MeetingStateCopyWith<$Res>? get meeting;$MeetingStateCopyWith<$Res>? get lastMeeting;$DebateStateCopyWith<$Res>? get debate;

}
/// @nodoc
class _$CareerStateCopyWithImpl<$Res>
    implements $CareerStateCopyWith<$Res> {
  _$CareerStateCopyWithImpl(this._self, this._then);

  final CareerState _self;
  final $Res Function(CareerState) _then;

/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? seed = null,Object? rngState = null,Object? tier = null,Object? week = null,Object? phase = null,Object? actionsLeft = null,Object? backgroundId = null,Object? characters = null,Object? playerId = null,Object? rivalId = null,Object? chiefId = null,Object? journalistId = null,Object? billSchedule = null,Object? currentBill = freezed,Object? passedBills = null,Object? failedBills = null,Object? worldStart = null,Object? world = null,Object? worldTarget = null,Object? resources = null,Object? ious = null,Object? evidence = null,Object? scandals = null,Object? endorsements = null,Object? knowledge = null,Object? places = null,Object? pot = freezed,Object? meeting = freezed,Object? meetingsStarted = null,Object? lastMeeting = freezed,Object? currentEventId = freezed,Object? crisisTag = freezed,Object? seenEventIds = null,Object? playerVote = freezed,Object? donorsTapped = null,Object? campaignUses = null,Object? log = null,Object? ending = freezed,Object? finalScore = freezed,Object? codexUnlocked = null,Object? tierScores = null,Object? partyLoyalty = null,Object? playerPartyId = freezed,Object? partyEndorsed = null,Object? rivalDestroyed = null,Object? retiredIds = null,Object? leakedCharacterIds = null,Object? debate = freezed,}) {
  return _then(CareerState(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,seed: null == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as int,rngState: null == rngState ? _self.rngState : rngState // ignore: cast_nullable_to_non_nullable
as int,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,week: null == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as int,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as WeekPhase,actionsLeft: null == actionsLeft ? _self.actionsLeft : actionsLeft // ignore: cast_nullable_to_non_nullable
as int,backgroundId: null == backgroundId ? _self.backgroundId : backgroundId // ignore: cast_nullable_to_non_nullable
as String,characters: null == characters ? _self.characters : characters // ignore: cast_nullable_to_non_nullable
as List<SimCharacter>,playerId: null == playerId ? _self.playerId : playerId // ignore: cast_nullable_to_non_nullable
as String,rivalId: null == rivalId ? _self.rivalId : rivalId // ignore: cast_nullable_to_non_nullable
as String,chiefId: null == chiefId ? _self.chiefId : chiefId // ignore: cast_nullable_to_non_nullable
as String,journalistId: null == journalistId ? _self.journalistId : journalistId // ignore: cast_nullable_to_non_nullable
as String,billSchedule: null == billSchedule ? _self.billSchedule : billSchedule // ignore: cast_nullable_to_non_nullable
as List<String>,currentBill: freezed == currentBill ? _self.currentBill : currentBill // ignore: cast_nullable_to_non_nullable
as Bill?,passedBills: null == passedBills ? _self.passedBills : passedBills // ignore: cast_nullable_to_non_nullable
as List<Bill>,failedBills: null == failedBills ? _self.failedBills : failedBills // ignore: cast_nullable_to_non_nullable
as List<Bill>,worldStart: null == worldStart ? _self.worldStart : worldStart // ignore: cast_nullable_to_non_nullable
as WorldStats,world: null == world ? _self.world : world // ignore: cast_nullable_to_non_nullable
as WorldStats,worldTarget: null == worldTarget ? _self.worldTarget : worldTarget // ignore: cast_nullable_to_non_nullable
as WorldStats,resources: null == resources ? _self.resources : resources // ignore: cast_nullable_to_non_nullable
as Resources,ious: null == ious ? _self.ious : ious // ignore: cast_nullable_to_non_nullable
as List<Iou>,evidence: null == evidence ? _self.evidence : evidence // ignore: cast_nullable_to_non_nullable
as List<Evidence>,scandals: null == scandals ? _self.scandals : scandals // ignore: cast_nullable_to_non_nullable
as List<Scandal>,endorsements: null == endorsements ? _self.endorsements : endorsements // ignore: cast_nullable_to_non_nullable
as Set<String>,knowledge: null == knowledge ? _self.knowledge : knowledge // ignore: cast_nullable_to_non_nullable
as Map<String, Knowledge>,places: null == places ? _self.places : places // ignore: cast_nullable_to_non_nullable
as Map<String, PlaceState>,pot: freezed == pot ? _self.pot : pot // ignore: cast_nullable_to_non_nullable
as int?,meeting: freezed == meeting ? _self.meeting : meeting // ignore: cast_nullable_to_non_nullable
as MeetingState?,meetingsStarted: null == meetingsStarted ? _self.meetingsStarted : meetingsStarted // ignore: cast_nullable_to_non_nullable
as int,lastMeeting: freezed == lastMeeting ? _self.lastMeeting : lastMeeting // ignore: cast_nullable_to_non_nullable
as MeetingState?,currentEventId: freezed == currentEventId ? _self.currentEventId : currentEventId // ignore: cast_nullable_to_non_nullable
as String?,crisisTag: freezed == crisisTag ? _self.crisisTag : crisisTag // ignore: cast_nullable_to_non_nullable
as String?,seenEventIds: null == seenEventIds ? _self.seenEventIds : seenEventIds // ignore: cast_nullable_to_non_nullable
as List<String>,playerVote: freezed == playerVote ? _self.playerVote : playerVote // ignore: cast_nullable_to_non_nullable
as Map<String, bool>?,donorsTapped: null == donorsTapped ? _self.donorsTapped : donorsTapped // ignore: cast_nullable_to_non_nullable
as Set<String>,campaignUses: null == campaignUses ? _self.campaignUses : campaignUses // ignore: cast_nullable_to_non_nullable
as Map<String, int>,log: null == log ? _self.log : log // ignore: cast_nullable_to_non_nullable
as List<LogEntry>,ending: freezed == ending ? _self.ending : ending // ignore: cast_nullable_to_non_nullable
as Ending?,finalScore: freezed == finalScore ? _self.finalScore : finalScore // ignore: cast_nullable_to_non_nullable
as double?,codexUnlocked: null == codexUnlocked ? _self.codexUnlocked : codexUnlocked // ignore: cast_nullable_to_non_nullable
as List<String>,tierScores: null == tierScores ? _self.tierScores : tierScores // ignore: cast_nullable_to_non_nullable
as List<double>,partyLoyalty: null == partyLoyalty ? _self.partyLoyalty : partyLoyalty // ignore: cast_nullable_to_non_nullable
as int,playerPartyId: freezed == playerPartyId ? _self.playerPartyId : playerPartyId // ignore: cast_nullable_to_non_nullable
as String?,partyEndorsed: null == partyEndorsed ? _self.partyEndorsed : partyEndorsed // ignore: cast_nullable_to_non_nullable
as bool,rivalDestroyed: null == rivalDestroyed ? _self.rivalDestroyed : rivalDestroyed // ignore: cast_nullable_to_non_nullable
as bool,retiredIds: null == retiredIds ? _self.retiredIds : retiredIds // ignore: cast_nullable_to_non_nullable
as List<String>,leakedCharacterIds: null == leakedCharacterIds ? _self.leakedCharacterIds : leakedCharacterIds // ignore: cast_nullable_to_non_nullable
as Set<String>,debate: freezed == debate ? _self.debate : debate // ignore: cast_nullable_to_non_nullable
as DebateState?,
  ));
}
/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BillCopyWith<$Res>? get currentBill {
    if (_self.currentBill == null) {
    return null;
  }

  return $BillCopyWith<$Res>(_self.currentBill!, (value) {
    return _then(_self.copyWith(currentBill: value));
  });
}/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorldStatsCopyWith<$Res> get worldStart {
  
  return $WorldStatsCopyWith<$Res>(_self.worldStart, (value) {
    return _then(_self.copyWith(worldStart: value));
  });
}/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorldStatsCopyWith<$Res> get world {
  
  return $WorldStatsCopyWith<$Res>(_self.world, (value) {
    return _then(_self.copyWith(world: value));
  });
}/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorldStatsCopyWith<$Res> get worldTarget {
  
  return $WorldStatsCopyWith<$Res>(_self.worldTarget, (value) {
    return _then(_self.copyWith(worldTarget: value));
  });
}/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResourcesCopyWith<$Res> get resources {
  
  return $ResourcesCopyWith<$Res>(_self.resources, (value) {
    return _then(_self.copyWith(resources: value));
  });
}/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MeetingStateCopyWith<$Res>? get meeting {
    if (_self.meeting == null) {
    return null;
  }

  return $MeetingStateCopyWith<$Res>(_self.meeting!, (value) {
    return _then(_self.copyWith(meeting: value));
  });
}/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MeetingStateCopyWith<$Res>? get lastMeeting {
    if (_self.lastMeeting == null) {
    return null;
  }

  return $MeetingStateCopyWith<$Res>(_self.lastMeeting!, (value) {
    return _then(_self.copyWith(lastMeeting: value));
  });
}/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DebateStateCopyWith<$Res>? get debate {
    if (_self.debate == null) {
    return null;
  }

  return $DebateStateCopyWith<$Res>(_self.debate!, (value) {
    return _then(_self.copyWith(debate: value));
  });
}
}


/// Adds pattern-matching-related methods to [CareerState].
extension CareerStatePatterns on CareerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CareerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CareerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CareerState value)  $default,){
final _that = this;
switch (_that) {
case _CareerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CareerState value)?  $default,){
final _that = this;
switch (_that) {
case _CareerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int schemaVersion,  int seed,  int rngState,  int tier,  int week,  WeekPhase phase,  int actionsLeft,  String backgroundId,  List<SimCharacter> characters,  String playerId,  String rivalId,  String chiefId,  String journalistId,  List<String> billSchedule,  Bill? currentBill,  List<Bill> passedBills,  List<Bill> failedBills,  WorldStats worldStart,  WorldStats world,  WorldStats worldTarget,  Resources resources,  List<Iou> ious,  List<Evidence> evidence,  List<Scandal> scandals,  Set<String> endorsements,  Map<String, Knowledge> knowledge,  Map<String, PlaceState> places,  int? pot,  MeetingState? meeting,  int meetingsStarted,  MeetingState? lastMeeting,  String? currentEventId,  String? crisisTag,  List<String> seenEventIds,  Map<String, bool>? playerVote,  Set<String> donorsTapped,  Map<String, int> campaignUses,  List<LogEntry> log,  Ending? ending,  double? finalScore,  List<String> codexUnlocked,  List<double> tierScores,  int partyLoyalty,  String? playerPartyId,  bool partyEndorsed,  bool rivalDestroyed,  List<String> retiredIds,  Set<String> leakedCharacterIds,  DebateState? debate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CareerState() when $default != null:
return $default(_that.schemaVersion,_that.seed,_that.rngState,_that.tier,_that.week,_that.phase,_that.actionsLeft,_that.backgroundId,_that.characters,_that.playerId,_that.rivalId,_that.chiefId,_that.journalistId,_that.billSchedule,_that.currentBill,_that.passedBills,_that.failedBills,_that.worldStart,_that.world,_that.worldTarget,_that.resources,_that.ious,_that.evidence,_that.scandals,_that.endorsements,_that.knowledge,_that.places,_that.pot,_that.meeting,_that.meetingsStarted,_that.lastMeeting,_that.currentEventId,_that.crisisTag,_that.seenEventIds,_that.playerVote,_that.donorsTapped,_that.campaignUses,_that.log,_that.ending,_that.finalScore,_that.codexUnlocked,_that.tierScores,_that.partyLoyalty,_that.playerPartyId,_that.partyEndorsed,_that.rivalDestroyed,_that.retiredIds,_that.leakedCharacterIds,_that.debate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int schemaVersion,  int seed,  int rngState,  int tier,  int week,  WeekPhase phase,  int actionsLeft,  String backgroundId,  List<SimCharacter> characters,  String playerId,  String rivalId,  String chiefId,  String journalistId,  List<String> billSchedule,  Bill? currentBill,  List<Bill> passedBills,  List<Bill> failedBills,  WorldStats worldStart,  WorldStats world,  WorldStats worldTarget,  Resources resources,  List<Iou> ious,  List<Evidence> evidence,  List<Scandal> scandals,  Set<String> endorsements,  Map<String, Knowledge> knowledge,  Map<String, PlaceState> places,  int? pot,  MeetingState? meeting,  int meetingsStarted,  MeetingState? lastMeeting,  String? currentEventId,  String? crisisTag,  List<String> seenEventIds,  Map<String, bool>? playerVote,  Set<String> donorsTapped,  Map<String, int> campaignUses,  List<LogEntry> log,  Ending? ending,  double? finalScore,  List<String> codexUnlocked,  List<double> tierScores,  int partyLoyalty,  String? playerPartyId,  bool partyEndorsed,  bool rivalDestroyed,  List<String> retiredIds,  Set<String> leakedCharacterIds,  DebateState? debate)  $default,) {final _that = this;
switch (_that) {
case _CareerState():
return $default(_that.schemaVersion,_that.seed,_that.rngState,_that.tier,_that.week,_that.phase,_that.actionsLeft,_that.backgroundId,_that.characters,_that.playerId,_that.rivalId,_that.chiefId,_that.journalistId,_that.billSchedule,_that.currentBill,_that.passedBills,_that.failedBills,_that.worldStart,_that.world,_that.worldTarget,_that.resources,_that.ious,_that.evidence,_that.scandals,_that.endorsements,_that.knowledge,_that.places,_that.pot,_that.meeting,_that.meetingsStarted,_that.lastMeeting,_that.currentEventId,_that.crisisTag,_that.seenEventIds,_that.playerVote,_that.donorsTapped,_that.campaignUses,_that.log,_that.ending,_that.finalScore,_that.codexUnlocked,_that.tierScores,_that.partyLoyalty,_that.playerPartyId,_that.partyEndorsed,_that.rivalDestroyed,_that.retiredIds,_that.leakedCharacterIds,_that.debate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int schemaVersion,  int seed,  int rngState,  int tier,  int week,  WeekPhase phase,  int actionsLeft,  String backgroundId,  List<SimCharacter> characters,  String playerId,  String rivalId,  String chiefId,  String journalistId,  List<String> billSchedule,  Bill? currentBill,  List<Bill> passedBills,  List<Bill> failedBills,  WorldStats worldStart,  WorldStats world,  WorldStats worldTarget,  Resources resources,  List<Iou> ious,  List<Evidence> evidence,  List<Scandal> scandals,  Set<String> endorsements,  Map<String, Knowledge> knowledge,  Map<String, PlaceState> places,  int? pot,  MeetingState? meeting,  int meetingsStarted,  MeetingState? lastMeeting,  String? currentEventId,  String? crisisTag,  List<String> seenEventIds,  Map<String, bool>? playerVote,  Set<String> donorsTapped,  Map<String, int> campaignUses,  List<LogEntry> log,  Ending? ending,  double? finalScore,  List<String> codexUnlocked,  List<double> tierScores,  int partyLoyalty,  String? playerPartyId,  bool partyEndorsed,  bool rivalDestroyed,  List<String> retiredIds,  Set<String> leakedCharacterIds,  DebateState? debate)?  $default,) {final _that = this;
switch (_that) {
case _CareerState() when $default != null:
return $default(_that.schemaVersion,_that.seed,_that.rngState,_that.tier,_that.week,_that.phase,_that.actionsLeft,_that.backgroundId,_that.characters,_that.playerId,_that.rivalId,_that.chiefId,_that.journalistId,_that.billSchedule,_that.currentBill,_that.passedBills,_that.failedBills,_that.worldStart,_that.world,_that.worldTarget,_that.resources,_that.ious,_that.evidence,_that.scandals,_that.endorsements,_that.knowledge,_that.places,_that.pot,_that.meeting,_that.meetingsStarted,_that.lastMeeting,_that.currentEventId,_that.crisisTag,_that.seenEventIds,_that.playerVote,_that.donorsTapped,_that.campaignUses,_that.log,_that.ending,_that.finalScore,_that.codexUnlocked,_that.tierScores,_that.partyLoyalty,_that.playerPartyId,_that.partyEndorsed,_that.rivalDestroyed,_that.retiredIds,_that.leakedCharacterIds,_that.debate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CareerState implements CareerState {
  const _CareerState({this.schemaVersion = 1, required this.seed, required this.rngState, this.tier = 1, required this.week, required this.phase, required this.actionsLeft, required this.backgroundId, required  List<SimCharacter> characters, required this.playerId, required this.rivalId, required this.chiefId, required this.journalistId, required  List<String> billSchedule, this.currentBill,  List<Bill> passedBills = const [],  List<Bill> failedBills = const [], required this.worldStart, required this.world, required this.worldTarget, required this.resources,  List<Iou> ious = const [],  List<Evidence> evidence = const [],  List<Scandal> scandals = const [],  Set<String> endorsements = const {},  Map<String, Knowledge> knowledge = const {},  Map<String, PlaceState> places = const {}, this.pot, this.meeting, this.meetingsStarted = 0, this.lastMeeting, this.currentEventId, this.crisisTag,  List<String> seenEventIds = const [],  Map<String, bool>? playerVote,  Set<String> donorsTapped = const {},  Map<String, int> campaignUses = const {},  List<LogEntry> log = const [], this.ending, this.finalScore,  List<String> codexUnlocked = const [],  List<double> tierScores = const [], this.partyLoyalty = 60, this.playerPartyId, this.partyEndorsed = false, this.rivalDestroyed = false,  List<String> retiredIds = const [],  Set<String> leakedCharacterIds = const {}, this.debate}): _characters = characters,_billSchedule = billSchedule,_passedBills = passedBills,_failedBills = failedBills,_ious = ious,_evidence = evidence,_scandals = scandals,_endorsements = endorsements,_knowledge = knowledge,_places = places,_seenEventIds = seenEventIds,_playerVote = playerVote,_donorsTapped = donorsTapped,_campaignUses = campaignUses,_log = log,_codexUnlocked = codexUnlocked,_tierScores = tierScores,_retiredIds = retiredIds,_leakedCharacterIds = leakedCharacterIds;
  factory _CareerState.fromJson(Map<String, dynamic> json) => _$CareerStateFromJson(json);

@override@JsonKey() final  int schemaVersion;
@override final  int seed;
@override final  int rngState;
@override@JsonKey() final  int tier;
@override final  int week;
@override final  WeekPhase phase;
@override final  int actionsLeft;
@override final  String backgroundId;
 final  List<SimCharacter> _characters;
@override List<SimCharacter> get characters {
  if (_characters is EqualUnmodifiableListView) return _characters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_characters);
}

@override final  String playerId;
@override final  String rivalId;
@override final  String chiefId;
@override final  String journalistId;
/// One slot kind per week: 'player' | 'rival' | 'crisisOrPlayer'.
 final  List<String> _billSchedule;
/// One slot kind per week: 'player' | 'rival' | 'crisisOrPlayer'.
@override List<String> get billSchedule {
  if (_billSchedule is EqualUnmodifiableListView) return _billSchedule;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_billSchedule);
}

@override final  Bill? currentBill;
 final  List<Bill> _passedBills;
@override@JsonKey() List<Bill> get passedBills {
  if (_passedBills is EqualUnmodifiableListView) return _passedBills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_passedBills);
}

 final  List<Bill> _failedBills;
@override@JsonKey() List<Bill> get failedBills {
  if (_failedBills is EqualUnmodifiableListView) return _failedBills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_failedBills);
}

@override final  WorldStats worldStart;
@override final  WorldStats world;
@override final  WorldStats worldTarget;
@override final  Resources resources;
 final  List<Iou> _ious;
@override@JsonKey() List<Iou> get ious {
  if (_ious is EqualUnmodifiableListView) return _ious;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ious);
}

 final  List<Evidence> _evidence;
@override@JsonKey() List<Evidence> get evidence {
  if (_evidence is EqualUnmodifiableListView) return _evidence;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_evidence);
}

 final  List<Scandal> _scandals;
@override@JsonKey() List<Scandal> get scandals {
  if (_scandals is EqualUnmodifiableListView) return _scandals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scandals);
}

 final  Set<String> _endorsements;
@override@JsonKey() Set<String> get endorsements {
  if (_endorsements is EqualUnmodifiableSetView) return _endorsements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_endorsements);
}

 final  Map<String, Knowledge> _knowledge;
@override@JsonKey() Map<String, Knowledge> get knowledge {
  if (_knowledge is EqualUnmodifiableMapView) return _knowledge;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_knowledge);
}

/// Place id -> state, this tier's places only. Empty means the places
/// feature is off for the career.
 final  Map<String, PlaceState> _places;
/// Place id -> state, this tier's places only. Empty means the places
/// feature is off for the career.
@override@JsonKey() Map<String, PlaceState> get places {
  if (_places is EqualUnmodifiableMapView) return _places;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_places);
}

/// Public money the player's bills draw on. Null means the public
/// budget is off for the career.
@override final  int? pot;
@override final  MeetingState? meeting;
/// Meetings opened so far this career; the next meeting's ordinal.
@override@JsonKey() final  int meetingsStarted;
/// The most recent meeting that ended, with its closing exchange.
@override final  MeetingState? lastMeeting;
@override final  String? currentEventId;
@override final  String? crisisTag;
/// Events already drawn this career; never drawn again.
 final  List<String> _seenEventIds;
/// Events already drawn this career; never drawn again.
@override@JsonKey() List<String> get seenEventIds {
  if (_seenEventIds is EqualUnmodifiableListView) return _seenEventIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_seenEventIds);
}

 final  Map<String, bool>? _playerVote;
@override Map<String, bool>? get playerVote {
  final value = _playerVote;
  if (value == null) return null;
  if (_playerVote is EqualUnmodifiableMapView) return _playerVote;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// Donor ids already fundraised from; each donor gives once per career.
 final  Set<String> _donorsTapped;
/// Donor ids already fundraised from; each donor gives once per career.
@override@JsonKey() Set<String> get donorsTapped {
  if (_donorsTapped is EqualUnmodifiableSetView) return _donorsTapped;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_donorsTapped);
}

/// campaignId -> times run this career; repeats gain less opinion.
 final  Map<String, int> _campaignUses;
/// campaignId -> times run this career; repeats gain less opinion.
@override@JsonKey() Map<String, int> get campaignUses {
  if (_campaignUses is EqualUnmodifiableMapView) return _campaignUses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_campaignUses);
}

 final  List<LogEntry> _log;
@override@JsonKey() List<LogEntry> get log {
  if (_log is EqualUnmodifiableListView) return _log;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_log);
}

@override final  Ending? ending;
@override final  double? finalScore;
 final  List<String> _codexUnlocked;
@override@JsonKey() List<String> get codexUnlocked {
  if (_codexUnlocked is EqualUnmodifiableListView) return _codexUnlocked;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_codexUnlocked);
}

/// World-fixed score of each tier whose election was won, in order.
 final  List<double> _tierScores;
/// World-fixed score of each tier whose election was won, in order.
@override@JsonKey() List<double> get tierScores {
  if (_tierScores is EqualUnmodifiableListView) return _tierScores;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tierScores);
}

/// The player's standing with their party (tier 3).
@override@JsonKey() final  int partyLoyalty;
/// The player's party, drawn at promotion to tier 3.
@override final  String? playerPartyId;
/// The player's party backs them: granted at promotion to tier 3, lost
/// when [partyLoyalty] falls under `partyEndorseLoyaltyMin`. Counts as
/// one endorsement at the election.
@override@JsonKey() final  bool partyEndorsed;
/// The rival was ruined and does not climb with the player.
@override@JsonKey() final  bool rivalDestroyed;
/// Characters who left a chamber, in the order they left.
 final  List<String> _retiredIds;
/// Characters who left a chamber, in the order they left.
@override@JsonKey() List<String> get retiredIds {
  if (_retiredIds is EqualUnmodifiableListView) return _retiredIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_retiredIds);
}

/// Characters whose secret is already published, so each leaks once.
 final  Set<String> _leakedCharacterIds;
/// Characters whose secret is already published, so each leaks once.
@override@JsonKey() Set<String> get leakedCharacterIds {
  if (_leakedCharacterIds is EqualUnmodifiableSetView) return _leakedCharacterIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_leakedCharacterIds);
}

/// The tier-3 debate, drawn after the last week of tier 3.
@override final  DebateState? debate;

/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CareerStateCopyWith<_CareerState> get copyWith => __$CareerStateCopyWithImpl<_CareerState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CareerStateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CareerState&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.seed, seed) || other.seed == seed)&&(identical(other.rngState, rngState) || other.rngState == rngState)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.week, week) || other.week == week)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.actionsLeft, actionsLeft) || other.actionsLeft == actionsLeft)&&(identical(other.backgroundId, backgroundId) || other.backgroundId == backgroundId)&&const DeepCollectionEquality().equals(other.characters, _characters)&&(identical(other.playerId, playerId) || other.playerId == playerId)&&(identical(other.rivalId, rivalId) || other.rivalId == rivalId)&&(identical(other.chiefId, chiefId) || other.chiefId == chiefId)&&(identical(other.journalistId, journalistId) || other.journalistId == journalistId)&&const DeepCollectionEquality().equals(other.billSchedule, _billSchedule)&&(identical(other.currentBill, currentBill) || other.currentBill == currentBill)&&const DeepCollectionEquality().equals(other.passedBills, _passedBills)&&const DeepCollectionEquality().equals(other.failedBills, _failedBills)&&(identical(other.worldStart, worldStart) || other.worldStart == worldStart)&&(identical(other.world, world) || other.world == world)&&(identical(other.worldTarget, worldTarget) || other.worldTarget == worldTarget)&&(identical(other.resources, resources) || other.resources == resources)&&const DeepCollectionEquality().equals(other.ious, _ious)&&const DeepCollectionEquality().equals(other.evidence, _evidence)&&const DeepCollectionEquality().equals(other.scandals, _scandals)&&const DeepCollectionEquality().equals(other.endorsements, _endorsements)&&const DeepCollectionEquality().equals(other.knowledge, _knowledge)&&const DeepCollectionEquality().equals(other.places, _places)&&(identical(other.pot, pot) || other.pot == pot)&&(identical(other.meeting, meeting) || other.meeting == meeting)&&(identical(other.meetingsStarted, meetingsStarted) || other.meetingsStarted == meetingsStarted)&&(identical(other.lastMeeting, lastMeeting) || other.lastMeeting == lastMeeting)&&(identical(other.currentEventId, currentEventId) || other.currentEventId == currentEventId)&&(identical(other.crisisTag, crisisTag) || other.crisisTag == crisisTag)&&const DeepCollectionEquality().equals(other.seenEventIds, _seenEventIds)&&const DeepCollectionEquality().equals(other.playerVote, _playerVote)&&const DeepCollectionEquality().equals(other.donorsTapped, _donorsTapped)&&const DeepCollectionEquality().equals(other.campaignUses, _campaignUses)&&const DeepCollectionEquality().equals(other.log, _log)&&(identical(other.ending, ending) || other.ending == ending)&&(identical(other.finalScore, finalScore) || other.finalScore == finalScore)&&const DeepCollectionEquality().equals(other.codexUnlocked, _codexUnlocked)&&const DeepCollectionEquality().equals(other.tierScores, _tierScores)&&(identical(other.partyLoyalty, partyLoyalty) || other.partyLoyalty == partyLoyalty)&&(identical(other.playerPartyId, playerPartyId) || other.playerPartyId == playerPartyId)&&(identical(other.partyEndorsed, partyEndorsed) || other.partyEndorsed == partyEndorsed)&&(identical(other.rivalDestroyed, rivalDestroyed) || other.rivalDestroyed == rivalDestroyed)&&const DeepCollectionEquality().equals(other.retiredIds, _retiredIds)&&const DeepCollectionEquality().equals(other.leakedCharacterIds, _leakedCharacterIds)&&(identical(other.debate, debate) || other.debate == debate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,schemaVersion,seed,rngState,tier,week,phase,actionsLeft,backgroundId,const DeepCollectionEquality().hash(_characters),playerId,rivalId,chiefId,journalistId,const DeepCollectionEquality().hash(_billSchedule),currentBill,const DeepCollectionEquality().hash(_passedBills),const DeepCollectionEquality().hash(_failedBills),worldStart,world,worldTarget,resources,const DeepCollectionEquality().hash(_ious),const DeepCollectionEquality().hash(_evidence),const DeepCollectionEquality().hash(_scandals),const DeepCollectionEquality().hash(_endorsements),const DeepCollectionEquality().hash(_knowledge),const DeepCollectionEquality().hash(_places),pot,meeting,meetingsStarted,lastMeeting,currentEventId,crisisTag,const DeepCollectionEquality().hash(_seenEventIds),const DeepCollectionEquality().hash(_playerVote),const DeepCollectionEquality().hash(_donorsTapped),const DeepCollectionEquality().hash(_campaignUses),const DeepCollectionEquality().hash(_log),ending,finalScore,const DeepCollectionEquality().hash(_codexUnlocked),const DeepCollectionEquality().hash(_tierScores),partyLoyalty,playerPartyId,partyEndorsed,rivalDestroyed,const DeepCollectionEquality().hash(_retiredIds),const DeepCollectionEquality().hash(_leakedCharacterIds),debate]);
}

@override
String toString() {
    return 'CareerState(schemaVersion: $schemaVersion, seed: $seed, rngState: $rngState, tier: $tier, week: $week, phase: $phase, actionsLeft: $actionsLeft, backgroundId: $backgroundId, characters: $characters, playerId: $playerId, rivalId: $rivalId, chiefId: $chiefId, journalistId: $journalistId, billSchedule: $billSchedule, currentBill: $currentBill, passedBills: $passedBills, failedBills: $failedBills, worldStart: $worldStart, world: $world, worldTarget: $worldTarget, resources: $resources, ious: $ious, evidence: $evidence, scandals: $scandals, endorsements: $endorsements, knowledge: $knowledge, places: $places, pot: $pot, meeting: $meeting, meetingsStarted: $meetingsStarted, lastMeeting: $lastMeeting, currentEventId: $currentEventId, crisisTag: $crisisTag, seenEventIds: $seenEventIds, playerVote: $playerVote, donorsTapped: $donorsTapped, campaignUses: $campaignUses, log: $log, ending: $ending, finalScore: $finalScore, codexUnlocked: $codexUnlocked, tierScores: $tierScores, partyLoyalty: $partyLoyalty, playerPartyId: $playerPartyId, partyEndorsed: $partyEndorsed, rivalDestroyed: $rivalDestroyed, retiredIds: $retiredIds, leakedCharacterIds: $leakedCharacterIds, debate: $debate)';
}


}

/// @nodoc
abstract mixin class _$CareerStateCopyWith<$Res> implements $CareerStateCopyWith<$Res> {
  factory _$CareerStateCopyWith(_CareerState value, $Res Function(_CareerState) _then) = __$CareerStateCopyWithImpl;
@override @useResult
$Res call({
 int schemaVersion, int seed, int rngState, int tier, int week, WeekPhase phase, int actionsLeft, String backgroundId, List<SimCharacter> characters, String playerId, String rivalId, String chiefId, String journalistId, List<String> billSchedule, Bill? currentBill, List<Bill> passedBills, List<Bill> failedBills, WorldStats worldStart, WorldStats world, WorldStats worldTarget, Resources resources, List<Iou> ious, List<Evidence> evidence, List<Scandal> scandals, Set<String> endorsements, Map<String, Knowledge> knowledge, Map<String, PlaceState> places, int? pot, MeetingState? meeting, int meetingsStarted, MeetingState? lastMeeting, String? currentEventId, String? crisisTag, List<String> seenEventIds, Map<String, bool>? playerVote, Set<String> donorsTapped, Map<String, int> campaignUses, List<LogEntry> log, Ending? ending, double? finalScore, List<String> codexUnlocked, List<double> tierScores, int partyLoyalty, String? playerPartyId, bool partyEndorsed, bool rivalDestroyed, List<String> retiredIds, Set<String> leakedCharacterIds, DebateState? debate
});


@override $BillCopyWith<$Res>? get currentBill;@override $WorldStatsCopyWith<$Res> get worldStart;@override $WorldStatsCopyWith<$Res> get world;@override $WorldStatsCopyWith<$Res> get worldTarget;@override $ResourcesCopyWith<$Res> get resources;@override $MeetingStateCopyWith<$Res>? get meeting;@override $MeetingStateCopyWith<$Res>? get lastMeeting;@override $DebateStateCopyWith<$Res>? get debate;

}
/// @nodoc
class __$CareerStateCopyWithImpl<$Res>
    implements _$CareerStateCopyWith<$Res> {
  __$CareerStateCopyWithImpl(this._self, this._then);

  final _CareerState _self;
  final $Res Function(_CareerState) _then;

/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? seed = null,Object? rngState = null,Object? tier = null,Object? week = null,Object? phase = null,Object? actionsLeft = null,Object? backgroundId = null,Object? characters = null,Object? playerId = null,Object? rivalId = null,Object? chiefId = null,Object? journalistId = null,Object? billSchedule = null,Object? currentBill = freezed,Object? passedBills = null,Object? failedBills = null,Object? worldStart = null,Object? world = null,Object? worldTarget = null,Object? resources = null,Object? ious = null,Object? evidence = null,Object? scandals = null,Object? endorsements = null,Object? knowledge = null,Object? places = null,Object? pot = freezed,Object? meeting = freezed,Object? meetingsStarted = null,Object? lastMeeting = freezed,Object? currentEventId = freezed,Object? crisisTag = freezed,Object? seenEventIds = null,Object? playerVote = freezed,Object? donorsTapped = null,Object? campaignUses = null,Object? log = null,Object? ending = freezed,Object? finalScore = freezed,Object? codexUnlocked = null,Object? tierScores = null,Object? partyLoyalty = null,Object? playerPartyId = freezed,Object? partyEndorsed = null,Object? rivalDestroyed = null,Object? retiredIds = null,Object? leakedCharacterIds = null,Object? debate = freezed,}) {
  return _then(_CareerState(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,seed: null == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as int,rngState: null == rngState ? _self.rngState : rngState // ignore: cast_nullable_to_non_nullable
as int,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,week: null == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as int,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as WeekPhase,actionsLeft: null == actionsLeft ? _self.actionsLeft : actionsLeft // ignore: cast_nullable_to_non_nullable
as int,backgroundId: null == backgroundId ? _self.backgroundId : backgroundId // ignore: cast_nullable_to_non_nullable
as String,characters: null == characters ? _self._characters : characters // ignore: cast_nullable_to_non_nullable
as List<SimCharacter>,playerId: null == playerId ? _self.playerId : playerId // ignore: cast_nullable_to_non_nullable
as String,rivalId: null == rivalId ? _self.rivalId : rivalId // ignore: cast_nullable_to_non_nullable
as String,chiefId: null == chiefId ? _self.chiefId : chiefId // ignore: cast_nullable_to_non_nullable
as String,journalistId: null == journalistId ? _self.journalistId : journalistId // ignore: cast_nullable_to_non_nullable
as String,billSchedule: null == billSchedule ? _self._billSchedule : billSchedule // ignore: cast_nullable_to_non_nullable
as List<String>,currentBill: freezed == currentBill ? _self.currentBill : currentBill // ignore: cast_nullable_to_non_nullable
as Bill?,passedBills: null == passedBills ? _self._passedBills : passedBills // ignore: cast_nullable_to_non_nullable
as List<Bill>,failedBills: null == failedBills ? _self._failedBills : failedBills // ignore: cast_nullable_to_non_nullable
as List<Bill>,worldStart: null == worldStart ? _self.worldStart : worldStart // ignore: cast_nullable_to_non_nullable
as WorldStats,world: null == world ? _self.world : world // ignore: cast_nullable_to_non_nullable
as WorldStats,worldTarget: null == worldTarget ? _self.worldTarget : worldTarget // ignore: cast_nullable_to_non_nullable
as WorldStats,resources: null == resources ? _self.resources : resources // ignore: cast_nullable_to_non_nullable
as Resources,ious: null == ious ? _self._ious : ious // ignore: cast_nullable_to_non_nullable
as List<Iou>,evidence: null == evidence ? _self._evidence : evidence // ignore: cast_nullable_to_non_nullable
as List<Evidence>,scandals: null == scandals ? _self._scandals : scandals // ignore: cast_nullable_to_non_nullable
as List<Scandal>,endorsements: null == endorsements ? _self._endorsements : endorsements // ignore: cast_nullable_to_non_nullable
as Set<String>,knowledge: null == knowledge ? _self._knowledge : knowledge // ignore: cast_nullable_to_non_nullable
as Map<String, Knowledge>,places: null == places ? _self._places : places // ignore: cast_nullable_to_non_nullable
as Map<String, PlaceState>,pot: freezed == pot ? _self.pot : pot // ignore: cast_nullable_to_non_nullable
as int?,meeting: freezed == meeting ? _self.meeting : meeting // ignore: cast_nullable_to_non_nullable
as MeetingState?,meetingsStarted: null == meetingsStarted ? _self.meetingsStarted : meetingsStarted // ignore: cast_nullable_to_non_nullable
as int,lastMeeting: freezed == lastMeeting ? _self.lastMeeting : lastMeeting // ignore: cast_nullable_to_non_nullable
as MeetingState?,currentEventId: freezed == currentEventId ? _self.currentEventId : currentEventId // ignore: cast_nullable_to_non_nullable
as String?,crisisTag: freezed == crisisTag ? _self.crisisTag : crisisTag // ignore: cast_nullable_to_non_nullable
as String?,seenEventIds: null == seenEventIds ? _self._seenEventIds : seenEventIds // ignore: cast_nullable_to_non_nullable
as List<String>,playerVote: freezed == playerVote ? _self._playerVote : playerVote // ignore: cast_nullable_to_non_nullable
as Map<String, bool>?,donorsTapped: null == donorsTapped ? _self._donorsTapped : donorsTapped // ignore: cast_nullable_to_non_nullable
as Set<String>,campaignUses: null == campaignUses ? _self._campaignUses : campaignUses // ignore: cast_nullable_to_non_nullable
as Map<String, int>,log: null == log ? _self._log : log // ignore: cast_nullable_to_non_nullable
as List<LogEntry>,ending: freezed == ending ? _self.ending : ending // ignore: cast_nullable_to_non_nullable
as Ending?,finalScore: freezed == finalScore ? _self.finalScore : finalScore // ignore: cast_nullable_to_non_nullable
as double?,codexUnlocked: null == codexUnlocked ? _self._codexUnlocked : codexUnlocked // ignore: cast_nullable_to_non_nullable
as List<String>,tierScores: null == tierScores ? _self._tierScores : tierScores // ignore: cast_nullable_to_non_nullable
as List<double>,partyLoyalty: null == partyLoyalty ? _self.partyLoyalty : partyLoyalty // ignore: cast_nullable_to_non_nullable
as int,playerPartyId: freezed == playerPartyId ? _self.playerPartyId : playerPartyId // ignore: cast_nullable_to_non_nullable
as String?,partyEndorsed: null == partyEndorsed ? _self.partyEndorsed : partyEndorsed // ignore: cast_nullable_to_non_nullable
as bool,rivalDestroyed: null == rivalDestroyed ? _self.rivalDestroyed : rivalDestroyed // ignore: cast_nullable_to_non_nullable
as bool,retiredIds: null == retiredIds ? _self._retiredIds : retiredIds // ignore: cast_nullable_to_non_nullable
as List<String>,leakedCharacterIds: null == leakedCharacterIds ? _self._leakedCharacterIds : leakedCharacterIds // ignore: cast_nullable_to_non_nullable
as Set<String>,debate: freezed == debate ? _self.debate : debate // ignore: cast_nullable_to_non_nullable
as DebateState?,
  ));
}

/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BillCopyWith<$Res>? get currentBill {
    if (_self.currentBill == null) {
    return null;
  }

  return $BillCopyWith<$Res>(_self.currentBill!, (value) {
    return _then(_self.copyWith(currentBill: value));
  });
}/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorldStatsCopyWith<$Res> get worldStart {
  
  return $WorldStatsCopyWith<$Res>(_self.worldStart, (value) {
    return _then(_self.copyWith(worldStart: value));
  });
}/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorldStatsCopyWith<$Res> get world {
  
  return $WorldStatsCopyWith<$Res>(_self.world, (value) {
    return _then(_self.copyWith(world: value));
  });
}/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorldStatsCopyWith<$Res> get worldTarget {
  
  return $WorldStatsCopyWith<$Res>(_self.worldTarget, (value) {
    return _then(_self.copyWith(worldTarget: value));
  });
}/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResourcesCopyWith<$Res> get resources {
  
  return $ResourcesCopyWith<$Res>(_self.resources, (value) {
    return _then(_self.copyWith(resources: value));
  });
}/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MeetingStateCopyWith<$Res>? get meeting {
    if (_self.meeting == null) {
    return null;
  }

  return $MeetingStateCopyWith<$Res>(_self.meeting!, (value) {
    return _then(_self.copyWith(meeting: value));
  });
}/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MeetingStateCopyWith<$Res>? get lastMeeting {
    if (_self.lastMeeting == null) {
    return null;
  }

  return $MeetingStateCopyWith<$Res>(_self.lastMeeting!, (value) {
    return _then(_self.copyWith(lastMeeting: value));
  });
}/// Create a copy of CareerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DebateStateCopyWith<$Res>? get debate {
    if (_self.debate == null) {
    return null;
  }

  return $DebateStateCopyWith<$Res>(_self.debate!, (value) {
    return _then(_self.copyWith(debate: value));
  });
}
}

// dart format on
