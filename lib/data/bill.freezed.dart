// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bill.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Bill {

 String get id; String get name; String get description; String get sponsorId;@StringListConverter() List<String> get suggestedAmendments;@StringListConverter() List<String> get amendments;@StringListConverter() List<String> get votedFor;@StringListConverter() List<String> get votedAgainst;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Bill&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.sponsorId, _this.sponsorId) || other.sponsorId == _this.sponsorId)&&const DeepCollectionEquality().equals(other.suggestedAmendments, _this.suggestedAmendments)&&const DeepCollectionEquality().equals(other.amendments, _this.amendments)&&const DeepCollectionEquality().equals(other.votedFor, _this.votedFor)&&const DeepCollectionEquality().equals(other.votedAgainst, _this.votedAgainst));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Bill;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.sponsorId,const DeepCollectionEquality().hash(_this.suggestedAmendments),const DeepCollectionEquality().hash(_this.amendments),const DeepCollectionEquality().hash(_this.votedFor),const DeepCollectionEquality().hash(_this.votedAgainst));
}

@override
String toString() {
  final _this = this as Bill;
  return 'Bill(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, sponsorId: ${_this.sponsorId}, suggestedAmendments: ${_this.suggestedAmendments}, amendments: ${_this.amendments}, votedFor: ${_this.votedFor}, votedAgainst: ${_this.votedAgainst})';
}


}

/// @nodoc
abstract mixin class $BillCopyWith<$Res>  {
  factory $BillCopyWith(Bill value, $Res Function(Bill) _then) = _$BillCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String sponsorId,@StringListConverter() List<String> suggestedAmendments,@StringListConverter() List<String> amendments,@StringListConverter() List<String> votedFor,@StringListConverter() List<String> votedAgainst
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? sponsorId = null,Object? suggestedAmendments = null,Object? amendments = null,Object? votedFor = null,Object? votedAgainst = null,}) {
  return _then(Bill(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,sponsorId: null == sponsorId ? _self.sponsorId : sponsorId // ignore: cast_nullable_to_non_nullable
as String,suggestedAmendments: null == suggestedAmendments ? _self.suggestedAmendments : suggestedAmendments // ignore: cast_nullable_to_non_nullable
as List<String>,amendments: null == amendments ? _self.amendments : amendments // ignore: cast_nullable_to_non_nullable
as List<String>,votedFor: null == votedFor ? _self.votedFor : votedFor // ignore: cast_nullable_to_non_nullable
as List<String>,votedAgainst: null == votedAgainst ? _self.votedAgainst : votedAgainst // ignore: cast_nullable_to_non_nullable
as List<String>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String sponsorId, @StringListConverter()  List<String> suggestedAmendments, @StringListConverter()  List<String> amendments, @StringListConverter()  List<String> votedFor, @StringListConverter()  List<String> votedAgainst)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Bill() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.sponsorId,_that.suggestedAmendments,_that.amendments,_that.votedFor,_that.votedAgainst);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String sponsorId, @StringListConverter()  List<String> suggestedAmendments, @StringListConverter()  List<String> amendments, @StringListConverter()  List<String> votedFor, @StringListConverter()  List<String> votedAgainst)  $default,) {final _that = this;
switch (_that) {
case _Bill():
return $default(_that.id,_that.name,_that.description,_that.sponsorId,_that.suggestedAmendments,_that.amendments,_that.votedFor,_that.votedAgainst);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String sponsorId, @StringListConverter()  List<String> suggestedAmendments, @StringListConverter()  List<String> amendments, @StringListConverter()  List<String> votedFor, @StringListConverter()  List<String> votedAgainst)?  $default,) {final _that = this;
switch (_that) {
case _Bill() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.sponsorId,_that.suggestedAmendments,_that.amendments,_that.votedFor,_that.votedAgainst);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Bill implements Bill {
  const _Bill({required this.id, required this.name, required this.description, required this.sponsorId, @StringListConverter()  List<String> suggestedAmendments = const [], @StringListConverter()  List<String> amendments = const [], @StringListConverter()  List<String> votedFor = const [], @StringListConverter()  List<String> votedAgainst = const []}): _suggestedAmendments = suggestedAmendments,_amendments = amendments,_votedFor = votedFor,_votedAgainst = votedAgainst;
  factory _Bill.fromJson(Map<String, dynamic> json) => _$BillFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override final  String sponsorId;
 final  List<String> _suggestedAmendments;
@override@JsonKey()@StringListConverter() List<String> get suggestedAmendments {
  if (_suggestedAmendments is EqualUnmodifiableListView) return _suggestedAmendments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_suggestedAmendments);
}

 final  List<String> _amendments;
@override@JsonKey()@StringListConverter() List<String> get amendments {
  if (_amendments is EqualUnmodifiableListView) return _amendments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_amendments);
}

 final  List<String> _votedFor;
@override@JsonKey()@StringListConverter() List<String> get votedFor {
  if (_votedFor is EqualUnmodifiableListView) return _votedFor;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_votedFor);
}

 final  List<String> _votedAgainst;
@override@JsonKey()@StringListConverter() List<String> get votedAgainst {
  if (_votedAgainst is EqualUnmodifiableListView) return _votedAgainst;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_votedAgainst);
}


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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Bill&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.sponsorId, sponsorId) || other.sponsorId == sponsorId)&&const DeepCollectionEquality().equals(other.suggestedAmendments, _suggestedAmendments)&&const DeepCollectionEquality().equals(other.amendments, _amendments)&&const DeepCollectionEquality().equals(other.votedFor, _votedFor)&&const DeepCollectionEquality().equals(other.votedAgainst, _votedAgainst));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,sponsorId,const DeepCollectionEquality().hash(_suggestedAmendments),const DeepCollectionEquality().hash(_amendments),const DeepCollectionEquality().hash(_votedFor),const DeepCollectionEquality().hash(_votedAgainst));
}

@override
String toString() {
    return 'Bill(id: $id, name: $name, description: $description, sponsorId: $sponsorId, suggestedAmendments: $suggestedAmendments, amendments: $amendments, votedFor: $votedFor, votedAgainst: $votedAgainst)';
}


}

/// @nodoc
abstract mixin class _$BillCopyWith<$Res> implements $BillCopyWith<$Res> {
  factory _$BillCopyWith(_Bill value, $Res Function(_Bill) _then) = __$BillCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String sponsorId,@StringListConverter() List<String> suggestedAmendments,@StringListConverter() List<String> amendments,@StringListConverter() List<String> votedFor,@StringListConverter() List<String> votedAgainst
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? sponsorId = null,Object? suggestedAmendments = null,Object? amendments = null,Object? votedFor = null,Object? votedAgainst = null,}) {
  return _then(_Bill(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,sponsorId: null == sponsorId ? _self.sponsorId : sponsorId // ignore: cast_nullable_to_non_nullable
as String,suggestedAmendments: null == suggestedAmendments ? _self._suggestedAmendments : suggestedAmendments // ignore: cast_nullable_to_non_nullable
as List<String>,amendments: null == amendments ? _self._amendments : amendments // ignore: cast_nullable_to_non_nullable
as List<String>,votedFor: null == votedFor ? _self._votedFor : votedFor // ignore: cast_nullable_to_non_nullable
as List<String>,votedAgainst: null == votedAgainst ? _self._votedAgainst : votedAgainst // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
