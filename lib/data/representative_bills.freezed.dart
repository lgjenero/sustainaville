// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'representative_bills.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RepresentativeBill {

 String get id; String get name; String get description;
/// Create a copy of RepresentativeBill
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RepresentativeBillCopyWith<RepresentativeBill> get copyWith => _$RepresentativeBillCopyWithImpl<RepresentativeBill>(this as RepresentativeBill, _$identity);

  /// Serializes this RepresentativeBill to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RepresentativeBill;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RepresentativeBill&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RepresentativeBill;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description);
}

@override
String toString() {
  final _this = this as RepresentativeBill;
  return 'RepresentativeBill(id: ${_this.id}, name: ${_this.name}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $RepresentativeBillCopyWith<$Res>  {
  factory $RepresentativeBillCopyWith(RepresentativeBill value, $Res Function(RepresentativeBill) _then) = _$RepresentativeBillCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description
});




}
/// @nodoc
class _$RepresentativeBillCopyWithImpl<$Res>
    implements $RepresentativeBillCopyWith<$Res> {
  _$RepresentativeBillCopyWithImpl(this._self, this._then);

  final RepresentativeBill _self;
  final $Res Function(RepresentativeBill) _then;

/// Create a copy of RepresentativeBill
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,}) {
  return _then(RepresentativeBill(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RepresentativeBill].
extension RepresentativeBillPatterns on RepresentativeBill {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RepresentativeBill value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RepresentativeBill() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RepresentativeBill value)  $default,){
final _that = this;
switch (_that) {
case _RepresentativeBill():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RepresentativeBill value)?  $default,){
final _that = this;
switch (_that) {
case _RepresentativeBill() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RepresentativeBill() when $default != null:
return $default(_that.id,_that.name,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description)  $default,) {final _that = this;
switch (_that) {
case _RepresentativeBill():
return $default(_that.id,_that.name,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description)?  $default,) {final _that = this;
switch (_that) {
case _RepresentativeBill() when $default != null:
return $default(_that.id,_that.name,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RepresentativeBill implements RepresentativeBill {
  const _RepresentativeBill({required this.id, required this.name, required this.description});
  factory _RepresentativeBill.fromJson(Map<String, dynamic> json) => _$RepresentativeBillFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;

/// Create a copy of RepresentativeBill
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RepresentativeBillCopyWith<_RepresentativeBill> get copyWith => __$RepresentativeBillCopyWithImpl<_RepresentativeBill>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RepresentativeBillToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RepresentativeBill&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description);
}

@override
String toString() {
    return 'RepresentativeBill(id: $id, name: $name, description: $description)';
}


}

/// @nodoc
abstract mixin class _$RepresentativeBillCopyWith<$Res> implements $RepresentativeBillCopyWith<$Res> {
  factory _$RepresentativeBillCopyWith(_RepresentativeBill value, $Res Function(_RepresentativeBill) _then) = __$RepresentativeBillCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description
});




}
/// @nodoc
class __$RepresentativeBillCopyWithImpl<$Res>
    implements _$RepresentativeBillCopyWith<$Res> {
  __$RepresentativeBillCopyWithImpl(this._self, this._then);

  final _RepresentativeBill _self;
  final $Res Function(_RepresentativeBill) _then;

/// Create a copy of RepresentativeBill
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,}) {
  return _then(_RepresentativeBill(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RepresentativeBills {

 String get representativeId; List<RepresentativeBill> get bills;
/// Create a copy of RepresentativeBills
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RepresentativeBillsCopyWith<RepresentativeBills> get copyWith => _$RepresentativeBillsCopyWithImpl<RepresentativeBills>(this as RepresentativeBills, _$identity);

  /// Serializes this RepresentativeBills to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RepresentativeBills;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RepresentativeBills&&(identical(other.representativeId, _this.representativeId) || other.representativeId == _this.representativeId)&&const DeepCollectionEquality().equals(other.bills, _this.bills));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RepresentativeBills;
  return Object.hash(runtimeType,_this.representativeId,const DeepCollectionEquality().hash(_this.bills));
}

@override
String toString() {
  final _this = this as RepresentativeBills;
  return 'RepresentativeBills(representativeId: ${_this.representativeId}, bills: ${_this.bills})';
}


}

/// @nodoc
abstract mixin class $RepresentativeBillsCopyWith<$Res>  {
  factory $RepresentativeBillsCopyWith(RepresentativeBills value, $Res Function(RepresentativeBills) _then) = _$RepresentativeBillsCopyWithImpl;
@useResult
$Res call({
 String representativeId, List<RepresentativeBill> bills
});




}
/// @nodoc
class _$RepresentativeBillsCopyWithImpl<$Res>
    implements $RepresentativeBillsCopyWith<$Res> {
  _$RepresentativeBillsCopyWithImpl(this._self, this._then);

  final RepresentativeBills _self;
  final $Res Function(RepresentativeBills) _then;

/// Create a copy of RepresentativeBills
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? representativeId = null,Object? bills = null,}) {
  return _then(RepresentativeBills(
representativeId: null == representativeId ? _self.representativeId : representativeId // ignore: cast_nullable_to_non_nullable
as String,bills: null == bills ? _self.bills : bills // ignore: cast_nullable_to_non_nullable
as List<RepresentativeBill>,
  ));
}

}


/// Adds pattern-matching-related methods to [RepresentativeBills].
extension RepresentativeBillsPatterns on RepresentativeBills {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RepresentativeBills value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RepresentativeBills() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RepresentativeBills value)  $default,){
final _that = this;
switch (_that) {
case _RepresentativeBills():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RepresentativeBills value)?  $default,){
final _that = this;
switch (_that) {
case _RepresentativeBills() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String representativeId,  List<RepresentativeBill> bills)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RepresentativeBills() when $default != null:
return $default(_that.representativeId,_that.bills);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String representativeId,  List<RepresentativeBill> bills)  $default,) {final _that = this;
switch (_that) {
case _RepresentativeBills():
return $default(_that.representativeId,_that.bills);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String representativeId,  List<RepresentativeBill> bills)?  $default,) {final _that = this;
switch (_that) {
case _RepresentativeBills() when $default != null:
return $default(_that.representativeId,_that.bills);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RepresentativeBills implements RepresentativeBills {
  const _RepresentativeBills({required this.representativeId, required  List<RepresentativeBill> bills}): _bills = bills;
  factory _RepresentativeBills.fromJson(Map<String, dynamic> json) => _$RepresentativeBillsFromJson(json);

@override final  String representativeId;
 final  List<RepresentativeBill> _bills;
@override List<RepresentativeBill> get bills {
  if (_bills is EqualUnmodifiableListView) return _bills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bills);
}


/// Create a copy of RepresentativeBills
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RepresentativeBillsCopyWith<_RepresentativeBills> get copyWith => __$RepresentativeBillsCopyWithImpl<_RepresentativeBills>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RepresentativeBillsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RepresentativeBills&&(identical(other.representativeId, representativeId) || other.representativeId == representativeId)&&const DeepCollectionEquality().equals(other.bills, _bills));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,representativeId,const DeepCollectionEquality().hash(_bills));
}

@override
String toString() {
    return 'RepresentativeBills(representativeId: $representativeId, bills: $bills)';
}


}

/// @nodoc
abstract mixin class _$RepresentativeBillsCopyWith<$Res> implements $RepresentativeBillsCopyWith<$Res> {
  factory _$RepresentativeBillsCopyWith(_RepresentativeBills value, $Res Function(_RepresentativeBills) _then) = __$RepresentativeBillsCopyWithImpl;
@override @useResult
$Res call({
 String representativeId, List<RepresentativeBill> bills
});




}
/// @nodoc
class __$RepresentativeBillsCopyWithImpl<$Res>
    implements _$RepresentativeBillsCopyWith<$Res> {
  __$RepresentativeBillsCopyWithImpl(this._self, this._then);

  final _RepresentativeBills _self;
  final $Res Function(_RepresentativeBills) _then;

/// Create a copy of RepresentativeBills
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? representativeId = null,Object? bills = null,}) {
  return _then(_RepresentativeBills(
representativeId: null == representativeId ? _self.representativeId : representativeId // ignore: cast_nullable_to_non_nullable
as String,bills: null == bills ? _self._bills : bills // ignore: cast_nullable_to_non_nullable
as List<RepresentativeBill>,
  ));
}


}

// dart format on
