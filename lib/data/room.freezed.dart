// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RoomFurniture {

 String get type; RoomFurniturePosition get position;
/// Create a copy of RoomFurniture
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoomFurnitureCopyWith<RoomFurniture> get copyWith => _$RoomFurnitureCopyWithImpl<RoomFurniture>(this as RoomFurniture, _$identity);

  /// Serializes this RoomFurniture to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RoomFurniture;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RoomFurniture&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.position, _this.position) || other.position == _this.position));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RoomFurniture;
  return Object.hash(runtimeType,_this.type,_this.position);
}

@override
String toString() {
  final _this = this as RoomFurniture;
  return 'RoomFurniture(type: ${_this.type}, position: ${_this.position})';
}


}

/// @nodoc
abstract mixin class $RoomFurnitureCopyWith<$Res>  {
  factory $RoomFurnitureCopyWith(RoomFurniture value, $Res Function(RoomFurniture) _then) = _$RoomFurnitureCopyWithImpl;
@useResult
$Res call({
 String type, RoomFurniturePosition position
});




}
/// @nodoc
class _$RoomFurnitureCopyWithImpl<$Res>
    implements $RoomFurnitureCopyWith<$Res> {
  _$RoomFurnitureCopyWithImpl(this._self, this._then);

  final RoomFurniture _self;
  final $Res Function(RoomFurniture) _then;

/// Create a copy of RoomFurniture
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? position = null,}) {
  return _then(RoomFurniture(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as RoomFurniturePosition,
  ));
}

}


/// Adds pattern-matching-related methods to [RoomFurniture].
extension RoomFurniturePatterns on RoomFurniture {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RoomFurniture value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RoomFurniture() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RoomFurniture value)  $default,){
final _that = this;
switch (_that) {
case _RoomFurniture():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RoomFurniture value)?  $default,){
final _that = this;
switch (_that) {
case _RoomFurniture() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  RoomFurniturePosition position)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RoomFurniture() when $default != null:
return $default(_that.type,_that.position);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  RoomFurniturePosition position)  $default,) {final _that = this;
switch (_that) {
case _RoomFurniture():
return $default(_that.type,_that.position);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  RoomFurniturePosition position)?  $default,) {final _that = this;
switch (_that) {
case _RoomFurniture() when $default != null:
return $default(_that.type,_that.position);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RoomFurniture implements RoomFurniture {
  const _RoomFurniture({required this.type, required this.position});
  factory _RoomFurniture.fromJson(Map<String, dynamic> json) => _$RoomFurnitureFromJson(json);

@override final  String type;
@override final  RoomFurniturePosition position;

/// Create a copy of RoomFurniture
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoomFurnitureCopyWith<_RoomFurniture> get copyWith => __$RoomFurnitureCopyWithImpl<_RoomFurniture>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoomFurnitureToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RoomFurniture&&(identical(other.type, type) || other.type == type)&&(identical(other.position, position) || other.position == position));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,position);
}

@override
String toString() {
    return 'RoomFurniture(type: $type, position: $position)';
}


}

/// @nodoc
abstract mixin class _$RoomFurnitureCopyWith<$Res> implements $RoomFurnitureCopyWith<$Res> {
  factory _$RoomFurnitureCopyWith(_RoomFurniture value, $Res Function(_RoomFurniture) _then) = __$RoomFurnitureCopyWithImpl;
@override @useResult
$Res call({
 String type, RoomFurniturePosition position
});




}
/// @nodoc
class __$RoomFurnitureCopyWithImpl<$Res>
    implements _$RoomFurnitureCopyWith<$Res> {
  __$RoomFurnitureCopyWithImpl(this._self, this._then);

  final _RoomFurniture _self;
  final $Res Function(_RoomFurniture) _then;

/// Create a copy of RoomFurniture
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? position = null,}) {
  return _then(_RoomFurniture(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as RoomFurniturePosition,
  ));
}


}


/// @nodoc
mixin _$RoomWindows {

 String get type; int get count;
/// Create a copy of RoomWindows
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoomWindowsCopyWith<RoomWindows> get copyWith => _$RoomWindowsCopyWithImpl<RoomWindows>(this as RoomWindows, _$identity);

  /// Serializes this RoomWindows to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RoomWindows;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RoomWindows&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RoomWindows;
  return Object.hash(runtimeType,_this.type,_this.count);
}

@override
String toString() {
  final _this = this as RoomWindows;
  return 'RoomWindows(type: ${_this.type}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $RoomWindowsCopyWith<$Res>  {
  factory $RoomWindowsCopyWith(RoomWindows value, $Res Function(RoomWindows) _then) = _$RoomWindowsCopyWithImpl;
@useResult
$Res call({
 String type, int count
});




}
/// @nodoc
class _$RoomWindowsCopyWithImpl<$Res>
    implements $RoomWindowsCopyWith<$Res> {
  _$RoomWindowsCopyWithImpl(this._self, this._then);

  final RoomWindows _self;
  final $Res Function(RoomWindows) _then;

/// Create a copy of RoomWindows
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? count = null,}) {
  return _then(RoomWindows(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RoomWindows].
extension RoomWindowsPatterns on RoomWindows {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RoomWindows value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RoomWindows() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RoomWindows value)  $default,){
final _that = this;
switch (_that) {
case _RoomWindows():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RoomWindows value)?  $default,){
final _that = this;
switch (_that) {
case _RoomWindows() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RoomWindows() when $default != null:
return $default(_that.type,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  int count)  $default,) {final _that = this;
switch (_that) {
case _RoomWindows():
return $default(_that.type,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  int count)?  $default,) {final _that = this;
switch (_that) {
case _RoomWindows() when $default != null:
return $default(_that.type,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RoomWindows implements RoomWindows {
  const _RoomWindows({required this.type, required this.count});
  factory _RoomWindows.fromJson(Map<String, dynamic> json) => _$RoomWindowsFromJson(json);

@override final  String type;
@override final  int count;

/// Create a copy of RoomWindows
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoomWindowsCopyWith<_RoomWindows> get copyWith => __$RoomWindowsCopyWithImpl<_RoomWindows>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoomWindowsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RoomWindows&&(identical(other.type, type) || other.type == type)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,count);
}

@override
String toString() {
    return 'RoomWindows(type: $type, count: $count)';
}


}

/// @nodoc
abstract mixin class _$RoomWindowsCopyWith<$Res> implements $RoomWindowsCopyWith<$Res> {
  factory _$RoomWindowsCopyWith(_RoomWindows value, $Res Function(_RoomWindows) _then) = __$RoomWindowsCopyWithImpl;
@override @useResult
$Res call({
 String type, int count
});




}
/// @nodoc
class __$RoomWindowsCopyWithImpl<$Res>
    implements _$RoomWindowsCopyWith<$Res> {
  __$RoomWindowsCopyWithImpl(this._self, this._then);

  final _RoomWindows _self;
  final $Res Function(_RoomWindows) _then;

/// Create a copy of RoomWindows
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? count = null,}) {
  return _then(_RoomWindows(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$RoomDesign {

 String get size; String get walls; String get floor; RoomWindows get windows; List<RoomFurniture> get furniture;
/// Create a copy of RoomDesign
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoomDesignCopyWith<RoomDesign> get copyWith => _$RoomDesignCopyWithImpl<RoomDesign>(this as RoomDesign, _$identity);

  /// Serializes this RoomDesign to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RoomDesign;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RoomDesign&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.walls, _this.walls) || other.walls == _this.walls)&&(identical(other.floor, _this.floor) || other.floor == _this.floor)&&(identical(other.windows, _this.windows) || other.windows == _this.windows)&&const DeepCollectionEquality().equals(other.furniture, _this.furniture));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RoomDesign;
  return Object.hash(runtimeType,_this.size,_this.walls,_this.floor,_this.windows,const DeepCollectionEquality().hash(_this.furniture));
}

@override
String toString() {
  final _this = this as RoomDesign;
  return 'RoomDesign(size: ${_this.size}, walls: ${_this.walls}, floor: ${_this.floor}, windows: ${_this.windows}, furniture: ${_this.furniture})';
}


}

/// @nodoc
abstract mixin class $RoomDesignCopyWith<$Res>  {
  factory $RoomDesignCopyWith(RoomDesign value, $Res Function(RoomDesign) _then) = _$RoomDesignCopyWithImpl;
@useResult
$Res call({
 String size, String walls, String floor, RoomWindows windows, List<RoomFurniture> furniture
});


$RoomWindowsCopyWith<$Res> get windows;

}
/// @nodoc
class _$RoomDesignCopyWithImpl<$Res>
    implements $RoomDesignCopyWith<$Res> {
  _$RoomDesignCopyWithImpl(this._self, this._then);

  final RoomDesign _self;
  final $Res Function(RoomDesign) _then;

/// Create a copy of RoomDesign
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? size = null,Object? walls = null,Object? floor = null,Object? windows = null,Object? furniture = null,}) {
  return _then(RoomDesign(
size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String,walls: null == walls ? _self.walls : walls // ignore: cast_nullable_to_non_nullable
as String,floor: null == floor ? _self.floor : floor // ignore: cast_nullable_to_non_nullable
as String,windows: null == windows ? _self.windows : windows // ignore: cast_nullable_to_non_nullable
as RoomWindows,furniture: null == furniture ? _self.furniture : furniture // ignore: cast_nullable_to_non_nullable
as List<RoomFurniture>,
  ));
}
/// Create a copy of RoomDesign
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RoomWindowsCopyWith<$Res> get windows {
  
  return $RoomWindowsCopyWith<$Res>(_self.windows, (value) {
    return _then(_self.copyWith(windows: value));
  });
}
}


/// Adds pattern-matching-related methods to [RoomDesign].
extension RoomDesignPatterns on RoomDesign {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RoomDesign value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RoomDesign() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RoomDesign value)  $default,){
final _that = this;
switch (_that) {
case _RoomDesign():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RoomDesign value)?  $default,){
final _that = this;
switch (_that) {
case _RoomDesign() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String size,  String walls,  String floor,  RoomWindows windows,  List<RoomFurniture> furniture)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RoomDesign() when $default != null:
return $default(_that.size,_that.walls,_that.floor,_that.windows,_that.furniture);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String size,  String walls,  String floor,  RoomWindows windows,  List<RoomFurniture> furniture)  $default,) {final _that = this;
switch (_that) {
case _RoomDesign():
return $default(_that.size,_that.walls,_that.floor,_that.windows,_that.furniture);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String size,  String walls,  String floor,  RoomWindows windows,  List<RoomFurniture> furniture)?  $default,) {final _that = this;
switch (_that) {
case _RoomDesign() when $default != null:
return $default(_that.size,_that.walls,_that.floor,_that.windows,_that.furniture);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RoomDesign implements RoomDesign {
  const _RoomDesign({required this.size, required this.walls, required this.floor, required this.windows,  List<RoomFurniture> furniture = const []}): _furniture = furniture;
  factory _RoomDesign.fromJson(Map<String, dynamic> json) => _$RoomDesignFromJson(json);

@override final  String size;
@override final  String walls;
@override final  String floor;
@override final  RoomWindows windows;
 final  List<RoomFurniture> _furniture;
@override@JsonKey() List<RoomFurniture> get furniture {
  if (_furniture is EqualUnmodifiableListView) return _furniture;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_furniture);
}


/// Create a copy of RoomDesign
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoomDesignCopyWith<_RoomDesign> get copyWith => __$RoomDesignCopyWithImpl<_RoomDesign>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoomDesignToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RoomDesign&&(identical(other.size, size) || other.size == size)&&(identical(other.walls, walls) || other.walls == walls)&&(identical(other.floor, floor) || other.floor == floor)&&(identical(other.windows, windows) || other.windows == windows)&&const DeepCollectionEquality().equals(other.furniture, _furniture));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,size,walls,floor,windows,const DeepCollectionEquality().hash(_furniture));
}

@override
String toString() {
    return 'RoomDesign(size: $size, walls: $walls, floor: $floor, windows: $windows, furniture: $furniture)';
}


}

/// @nodoc
abstract mixin class _$RoomDesignCopyWith<$Res> implements $RoomDesignCopyWith<$Res> {
  factory _$RoomDesignCopyWith(_RoomDesign value, $Res Function(_RoomDesign) _then) = __$RoomDesignCopyWithImpl;
@override @useResult
$Res call({
 String size, String walls, String floor, RoomWindows windows, List<RoomFurniture> furniture
});


@override $RoomWindowsCopyWith<$Res> get windows;

}
/// @nodoc
class __$RoomDesignCopyWithImpl<$Res>
    implements _$RoomDesignCopyWith<$Res> {
  __$RoomDesignCopyWithImpl(this._self, this._then);

  final _RoomDesign _self;
  final $Res Function(_RoomDesign) _then;

/// Create a copy of RoomDesign
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? size = null,Object? walls = null,Object? floor = null,Object? windows = null,Object? furniture = null,}) {
  return _then(_RoomDesign(
size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String,walls: null == walls ? _self.walls : walls // ignore: cast_nullable_to_non_nullable
as String,floor: null == floor ? _self.floor : floor // ignore: cast_nullable_to_non_nullable
as String,windows: null == windows ? _self.windows : windows // ignore: cast_nullable_to_non_nullable
as RoomWindows,furniture: null == furniture ? _self._furniture : furniture // ignore: cast_nullable_to_non_nullable
as List<RoomFurniture>,
  ));
}

/// Create a copy of RoomDesign
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RoomWindowsCopyWith<$Res> get windows {
  
  return $RoomWindowsCopyWith<$Res>(_self.windows, (value) {
    return _then(_self.copyWith(windows: value));
  });
}
}


/// @nodoc
mixin _$Room {

 String get id; String get name; String? get description; RoomDesign get design; List<String> get clues;
/// Create a copy of Room
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoomCopyWith<Room> get copyWith => _$RoomCopyWithImpl<Room>(this as Room, _$identity);

  /// Serializes this Room to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Room;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Room&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.design, _this.design) || other.design == _this.design)&&const DeepCollectionEquality().equals(other.clues, _this.clues));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Room;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.design,const DeepCollectionEquality().hash(_this.clues));
}

@override
String toString() {
  final _this = this as Room;
  return 'Room(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, design: ${_this.design}, clues: ${_this.clues})';
}


}

/// @nodoc
abstract mixin class $RoomCopyWith<$Res>  {
  factory $RoomCopyWith(Room value, $Res Function(Room) _then) = _$RoomCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, RoomDesign design, List<String> clues
});


$RoomDesignCopyWith<$Res> get design;

}
/// @nodoc
class _$RoomCopyWithImpl<$Res>
    implements $RoomCopyWith<$Res> {
  _$RoomCopyWithImpl(this._self, this._then);

  final Room _self;
  final $Res Function(Room) _then;

/// Create a copy of Room
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? design = null,Object? clues = null,}) {
  return _then(Room(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,design: null == design ? _self.design : design // ignore: cast_nullable_to_non_nullable
as RoomDesign,clues: null == clues ? _self.clues : clues // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of Room
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RoomDesignCopyWith<$Res> get design {
  
  return $RoomDesignCopyWith<$Res>(_self.design, (value) {
    return _then(_self.copyWith(design: value));
  });
}
}


/// Adds pattern-matching-related methods to [Room].
extension RoomPatterns on Room {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Room value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Room() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Room value)  $default,){
final _that = this;
switch (_that) {
case _Room():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Room value)?  $default,){
final _that = this;
switch (_that) {
case _Room() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  RoomDesign design,  List<String> clues)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Room() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.design,_that.clues);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  RoomDesign design,  List<String> clues)  $default,) {final _that = this;
switch (_that) {
case _Room():
return $default(_that.id,_that.name,_that.description,_that.design,_that.clues);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  RoomDesign design,  List<String> clues)?  $default,) {final _that = this;
switch (_that) {
case _Room() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.design,_that.clues);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Room implements Room {
  const _Room({required this.id, required this.name, this.description, required this.design, required  List<String> clues}): _clues = clues;
  factory _Room.fromJson(Map<String, dynamic> json) => _$RoomFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? description;
@override final  RoomDesign design;
 final  List<String> _clues;
@override List<String> get clues {
  if (_clues is EqualUnmodifiableListView) return _clues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clues);
}


/// Create a copy of Room
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoomCopyWith<_Room> get copyWith => __$RoomCopyWithImpl<_Room>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoomToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Room&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.design, design) || other.design == design)&&const DeepCollectionEquality().equals(other.clues, _clues));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,design,const DeepCollectionEquality().hash(_clues));
}

@override
String toString() {
    return 'Room(id: $id, name: $name, description: $description, design: $design, clues: $clues)';
}


}

/// @nodoc
abstract mixin class _$RoomCopyWith<$Res> implements $RoomCopyWith<$Res> {
  factory _$RoomCopyWith(_Room value, $Res Function(_Room) _then) = __$RoomCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, RoomDesign design, List<String> clues
});


@override $RoomDesignCopyWith<$Res> get design;

}
/// @nodoc
class __$RoomCopyWithImpl<$Res>
    implements _$RoomCopyWith<$Res> {
  __$RoomCopyWithImpl(this._self, this._then);

  final _Room _self;
  final $Res Function(_Room) _then;

/// Create a copy of Room
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? design = null,Object? clues = null,}) {
  return _then(_Room(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,design: null == design ? _self.design : design // ignore: cast_nullable_to_non_nullable
as RoomDesign,clues: null == clues ? _self._clues : clues // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of Room
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RoomDesignCopyWith<$Res> get design {
  
  return $RoomDesignCopyWith<$Res>(_self.design, (value) {
    return _then(_self.copyWith(design: value));
  });
}
}

// dart format on
