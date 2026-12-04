// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_save_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameSaveData {

 GameSatateData get gameData; GameStatus get status; String get slot; String? get name;@DateTimeConverter() DateTime? get createdAt;
/// Create a copy of GameSaveData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameSaveDataCopyWith<GameSaveData> get copyWith => _$GameSaveDataCopyWithImpl<GameSaveData>(this as GameSaveData, _$identity);

  /// Serializes this GameSaveData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameSaveData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameSaveData&&(identical(other.gameData, _this.gameData) || other.gameData == _this.gameData)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.slot, _this.slot) || other.slot == _this.slot)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameSaveData;
  return Object.hash(runtimeType,_this.gameData,_this.status,_this.slot,_this.name,_this.createdAt);
}

@override
String toString() {
  final _this = this as GameSaveData;
  return 'GameSaveData(gameData: ${_this.gameData}, status: ${_this.status}, slot: ${_this.slot}, name: ${_this.name}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $GameSaveDataCopyWith<$Res>  {
  factory $GameSaveDataCopyWith(GameSaveData value, $Res Function(GameSaveData) _then) = _$GameSaveDataCopyWithImpl;
@useResult
$Res call({
 GameSatateData gameData, GameStatus status, String slot, String? name,@DateTimeConverter() DateTime? createdAt
});


$GameSatateDataCopyWith<$Res> get gameData;

}
/// @nodoc
class _$GameSaveDataCopyWithImpl<$Res>
    implements $GameSaveDataCopyWith<$Res> {
  _$GameSaveDataCopyWithImpl(this._self, this._then);

  final GameSaveData _self;
  final $Res Function(GameSaveData) _then;

/// Create a copy of GameSaveData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gameData = null,Object? status = null,Object? slot = null,Object? name = freezed,Object? createdAt = freezed,}) {
  return _then(GameSaveData(
gameData: null == gameData ? _self.gameData : gameData // ignore: cast_nullable_to_non_nullable
as GameSatateData,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GameStatus,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of GameSaveData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameSatateDataCopyWith<$Res> get gameData {
  
  return $GameSatateDataCopyWith<$Res>(_self.gameData, (value) {
    return _then(_self.copyWith(gameData: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameSaveData].
extension GameSaveDataPatterns on GameSaveData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameSaveData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameSaveData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameSaveData value)  $default,){
final _that = this;
switch (_that) {
case _GameSaveData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameSaveData value)?  $default,){
final _that = this;
switch (_that) {
case _GameSaveData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GameSatateData gameData,  GameStatus status,  String slot,  String? name, @DateTimeConverter()  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameSaveData() when $default != null:
return $default(_that.gameData,_that.status,_that.slot,_that.name,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GameSatateData gameData,  GameStatus status,  String slot,  String? name, @DateTimeConverter()  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _GameSaveData():
return $default(_that.gameData,_that.status,_that.slot,_that.name,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GameSatateData gameData,  GameStatus status,  String slot,  String? name, @DateTimeConverter()  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _GameSaveData() when $default != null:
return $default(_that.gameData,_that.status,_that.slot,_that.name,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameSaveData implements GameSaveData {
  const _GameSaveData({required this.gameData, required this.status, required this.slot, this.name, @DateTimeConverter() this.createdAt});
  factory _GameSaveData.fromJson(Map<String, dynamic> json) => _$GameSaveDataFromJson(json);

@override final  GameSatateData gameData;
@override final  GameStatus status;
@override final  String slot;
@override final  String? name;
@override@DateTimeConverter() final  DateTime? createdAt;

/// Create a copy of GameSaveData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameSaveDataCopyWith<_GameSaveData> get copyWith => __$GameSaveDataCopyWithImpl<_GameSaveData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameSaveDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameSaveData&&(identical(other.gameData, gameData) || other.gameData == gameData)&&(identical(other.status, status) || other.status == status)&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.name, name) || other.name == name)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,gameData,status,slot,name,createdAt);
}

@override
String toString() {
    return 'GameSaveData(gameData: $gameData, status: $status, slot: $slot, name: $name, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$GameSaveDataCopyWith<$Res> implements $GameSaveDataCopyWith<$Res> {
  factory _$GameSaveDataCopyWith(_GameSaveData value, $Res Function(_GameSaveData) _then) = __$GameSaveDataCopyWithImpl;
@override @useResult
$Res call({
 GameSatateData gameData, GameStatus status, String slot, String? name,@DateTimeConverter() DateTime? createdAt
});


@override $GameSatateDataCopyWith<$Res> get gameData;

}
/// @nodoc
class __$GameSaveDataCopyWithImpl<$Res>
    implements _$GameSaveDataCopyWith<$Res> {
  __$GameSaveDataCopyWithImpl(this._self, this._then);

  final _GameSaveData _self;
  final $Res Function(_GameSaveData) _then;

/// Create a copy of GameSaveData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gameData = null,Object? status = null,Object? slot = null,Object? name = freezed,Object? createdAt = freezed,}) {
  return _then(_GameSaveData(
gameData: null == gameData ? _self.gameData : gameData // ignore: cast_nullable_to_non_nullable
as GameSatateData,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GameStatus,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of GameSaveData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameSatateDataCopyWith<$Res> get gameData {
  
  return $GameSatateDataCopyWith<$Res>(_self.gameData, (value) {
    return _then(_self.copyWith(gameData: value));
  });
}
}

// dart format on
