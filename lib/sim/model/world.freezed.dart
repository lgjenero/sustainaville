// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'world.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorldStats {

 double get emissions; double get airWater; double get nature; double get jobs; double get costOfLiving;
/// Create a copy of WorldStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorldStatsCopyWith<WorldStats> get copyWith => _$WorldStatsCopyWithImpl<WorldStats>(this as WorldStats, _$identity);

  /// Serializes this WorldStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorldStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorldStats&&(identical(other.emissions, _this.emissions) || other.emissions == _this.emissions)&&(identical(other.airWater, _this.airWater) || other.airWater == _this.airWater)&&(identical(other.nature, _this.nature) || other.nature == _this.nature)&&(identical(other.jobs, _this.jobs) || other.jobs == _this.jobs)&&(identical(other.costOfLiving, _this.costOfLiving) || other.costOfLiving == _this.costOfLiving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorldStats;
  return Object.hash(runtimeType,_this.emissions,_this.airWater,_this.nature,_this.jobs,_this.costOfLiving);
}

@override
String toString() {
  final _this = this as WorldStats;
  return 'WorldStats(emissions: ${_this.emissions}, airWater: ${_this.airWater}, nature: ${_this.nature}, jobs: ${_this.jobs}, costOfLiving: ${_this.costOfLiving})';
}


}

/// @nodoc
abstract mixin class $WorldStatsCopyWith<$Res>  {
  factory $WorldStatsCopyWith(WorldStats value, $Res Function(WorldStats) _then) = _$WorldStatsCopyWithImpl;
@useResult
$Res call({
 double emissions, double airWater, double nature, double jobs, double costOfLiving
});




}
/// @nodoc
class _$WorldStatsCopyWithImpl<$Res>
    implements $WorldStatsCopyWith<$Res> {
  _$WorldStatsCopyWithImpl(this._self, this._then);

  final WorldStats _self;
  final $Res Function(WorldStats) _then;

/// Create a copy of WorldStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? emissions = null,Object? airWater = null,Object? nature = null,Object? jobs = null,Object? costOfLiving = null,}) {
  return _then(WorldStats(
emissions: null == emissions ? _self.emissions : emissions // ignore: cast_nullable_to_non_nullable
as double,airWater: null == airWater ? _self.airWater : airWater // ignore: cast_nullable_to_non_nullable
as double,nature: null == nature ? _self.nature : nature // ignore: cast_nullable_to_non_nullable
as double,jobs: null == jobs ? _self.jobs : jobs // ignore: cast_nullable_to_non_nullable
as double,costOfLiving: null == costOfLiving ? _self.costOfLiving : costOfLiving // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [WorldStats].
extension WorldStatsPatterns on WorldStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorldStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorldStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorldStats value)  $default,){
final _that = this;
switch (_that) {
case _WorldStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorldStats value)?  $default,){
final _that = this;
switch (_that) {
case _WorldStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double emissions,  double airWater,  double nature,  double jobs,  double costOfLiving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorldStats() when $default != null:
return $default(_that.emissions,_that.airWater,_that.nature,_that.jobs,_that.costOfLiving);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double emissions,  double airWater,  double nature,  double jobs,  double costOfLiving)  $default,) {final _that = this;
switch (_that) {
case _WorldStats():
return $default(_that.emissions,_that.airWater,_that.nature,_that.jobs,_that.costOfLiving);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double emissions,  double airWater,  double nature,  double jobs,  double costOfLiving)?  $default,) {final _that = this;
switch (_that) {
case _WorldStats() when $default != null:
return $default(_that.emissions,_that.airWater,_that.nature,_that.jobs,_that.costOfLiving);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorldStats extends WorldStats {
  const _WorldStats({required this.emissions, required this.airWater, required this.nature, required this.jobs, required this.costOfLiving}): super._();
  factory _WorldStats.fromJson(Map<String, dynamic> json) => _$WorldStatsFromJson(json);

@override final  double emissions;
@override final  double airWater;
@override final  double nature;
@override final  double jobs;
@override final  double costOfLiving;

/// Create a copy of WorldStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorldStatsCopyWith<_WorldStats> get copyWith => __$WorldStatsCopyWithImpl<_WorldStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorldStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorldStats&&(identical(other.emissions, emissions) || other.emissions == emissions)&&(identical(other.airWater, airWater) || other.airWater == airWater)&&(identical(other.nature, nature) || other.nature == nature)&&(identical(other.jobs, jobs) || other.jobs == jobs)&&(identical(other.costOfLiving, costOfLiving) || other.costOfLiving == costOfLiving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,emissions,airWater,nature,jobs,costOfLiving);
}

@override
String toString() {
    return 'WorldStats(emissions: $emissions, airWater: $airWater, nature: $nature, jobs: $jobs, costOfLiving: $costOfLiving)';
}


}

/// @nodoc
abstract mixin class _$WorldStatsCopyWith<$Res> implements $WorldStatsCopyWith<$Res> {
  factory _$WorldStatsCopyWith(_WorldStats value, $Res Function(_WorldStats) _then) = __$WorldStatsCopyWithImpl;
@override @useResult
$Res call({
 double emissions, double airWater, double nature, double jobs, double costOfLiving
});




}
/// @nodoc
class __$WorldStatsCopyWithImpl<$Res>
    implements _$WorldStatsCopyWith<$Res> {
  __$WorldStatsCopyWithImpl(this._self, this._then);

  final _WorldStats _self;
  final $Res Function(_WorldStats) _then;

/// Create a copy of WorldStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? emissions = null,Object? airWater = null,Object? nature = null,Object? jobs = null,Object? costOfLiving = null,}) {
  return _then(_WorldStats(
emissions: null == emissions ? _self.emissions : emissions // ignore: cast_nullable_to_non_nullable
as double,airWater: null == airWater ? _self.airWater : airWater // ignore: cast_nullable_to_non_nullable
as double,nature: null == nature ? _self.nature : nature // ignore: cast_nullable_to_non_nullable
as double,jobs: null == jobs ? _self.jobs : jobs // ignore: cast_nullable_to_non_nullable
as double,costOfLiving: null == costOfLiving ? _self.costOfLiving : costOfLiving // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
