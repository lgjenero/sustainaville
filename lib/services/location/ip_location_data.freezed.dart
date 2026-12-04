// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ip_location_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$IpLocationData {

 String? get ip; String? get hostname;@JsonKey(name: 'continent_code') String? get continentCode;@JsonKey(name: 'continent_name') String? get continentName;@JsonKey(name: 'country_code2') String? get countryCode2;@JsonKey(name: 'country_code3') String? get countryCode3;@JsonKey(name: 'country_name') String? get countryName;@JsonKey(name: 'country_capital') String? get countryCapital;@JsonKey(name: 'state_prov') String? get stateProv; String? get district; String? get city; String? get zipcode; String? get latitude; String? get longitude;@JsonKey(name: 'is_eu') bool? get isEu;@JsonKey(name: 'calling_code') String? get callingCode;@JsonKey(name: 'country_tld') String? get countryTld; String? get languages;@JsonKey(name: 'country_flag') String? get countryFlag;@JsonKey(name: 'geoname_id') String? get geonameId; String? get isp;@JsonKey(name: 'connection_type') String? get connectionType; String? get organization; String? get asn; Currency? get currency;@JsonKey(name: 'time_zone') TimeZone? get timeZone;
/// Create a copy of IpLocationData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IpLocationDataCopyWith<IpLocationData> get copyWith => _$IpLocationDataCopyWithImpl<IpLocationData>(this as IpLocationData, _$identity);

  /// Serializes this IpLocationData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IpLocationData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IpLocationData&&(identical(other.ip, _this.ip) || other.ip == _this.ip)&&(identical(other.hostname, _this.hostname) || other.hostname == _this.hostname)&&(identical(other.continentCode, _this.continentCode) || other.continentCode == _this.continentCode)&&(identical(other.continentName, _this.continentName) || other.continentName == _this.continentName)&&(identical(other.countryCode2, _this.countryCode2) || other.countryCode2 == _this.countryCode2)&&(identical(other.countryCode3, _this.countryCode3) || other.countryCode3 == _this.countryCode3)&&(identical(other.countryName, _this.countryName) || other.countryName == _this.countryName)&&(identical(other.countryCapital, _this.countryCapital) || other.countryCapital == _this.countryCapital)&&(identical(other.stateProv, _this.stateProv) || other.stateProv == _this.stateProv)&&(identical(other.district, _this.district) || other.district == _this.district)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.zipcode, _this.zipcode) || other.zipcode == _this.zipcode)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.isEu, _this.isEu) || other.isEu == _this.isEu)&&(identical(other.callingCode, _this.callingCode) || other.callingCode == _this.callingCode)&&(identical(other.countryTld, _this.countryTld) || other.countryTld == _this.countryTld)&&(identical(other.languages, _this.languages) || other.languages == _this.languages)&&(identical(other.countryFlag, _this.countryFlag) || other.countryFlag == _this.countryFlag)&&(identical(other.geonameId, _this.geonameId) || other.geonameId == _this.geonameId)&&(identical(other.isp, _this.isp) || other.isp == _this.isp)&&(identical(other.connectionType, _this.connectionType) || other.connectionType == _this.connectionType)&&(identical(other.organization, _this.organization) || other.organization == _this.organization)&&(identical(other.asn, _this.asn) || other.asn == _this.asn)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.timeZone, _this.timeZone) || other.timeZone == _this.timeZone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IpLocationData;
  return Object.hashAll([runtimeType,_this.ip,_this.hostname,_this.continentCode,_this.continentName,_this.countryCode2,_this.countryCode3,_this.countryName,_this.countryCapital,_this.stateProv,_this.district,_this.city,_this.zipcode,_this.latitude,_this.longitude,_this.isEu,_this.callingCode,_this.countryTld,_this.languages,_this.countryFlag,_this.geonameId,_this.isp,_this.connectionType,_this.organization,_this.asn,_this.currency,_this.timeZone]);
}

@override
String toString() {
  final _this = this as IpLocationData;
  return 'IpLocationData(ip: ${_this.ip}, hostname: ${_this.hostname}, continentCode: ${_this.continentCode}, continentName: ${_this.continentName}, countryCode2: ${_this.countryCode2}, countryCode3: ${_this.countryCode3}, countryName: ${_this.countryName}, countryCapital: ${_this.countryCapital}, stateProv: ${_this.stateProv}, district: ${_this.district}, city: ${_this.city}, zipcode: ${_this.zipcode}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, isEu: ${_this.isEu}, callingCode: ${_this.callingCode}, countryTld: ${_this.countryTld}, languages: ${_this.languages}, countryFlag: ${_this.countryFlag}, geonameId: ${_this.geonameId}, isp: ${_this.isp}, connectionType: ${_this.connectionType}, organization: ${_this.organization}, asn: ${_this.asn}, currency: ${_this.currency}, timeZone: ${_this.timeZone})';
}


}

/// @nodoc
abstract mixin class $IpLocationDataCopyWith<$Res>  {
  factory $IpLocationDataCopyWith(IpLocationData value, $Res Function(IpLocationData) _then) = _$IpLocationDataCopyWithImpl;
@useResult
$Res call({
 String? ip, String? hostname,@JsonKey(name: 'continent_code') String? continentCode,@JsonKey(name: 'continent_name') String? continentName,@JsonKey(name: 'country_code2') String? countryCode2,@JsonKey(name: 'country_code3') String? countryCode3,@JsonKey(name: 'country_name') String? countryName,@JsonKey(name: 'country_capital') String? countryCapital,@JsonKey(name: 'state_prov') String? stateProv, String? district, String? city, String? zipcode, String? latitude, String? longitude,@JsonKey(name: 'is_eu') bool? isEu,@JsonKey(name: 'calling_code') String? callingCode,@JsonKey(name: 'country_tld') String? countryTld, String? languages,@JsonKey(name: 'country_flag') String? countryFlag,@JsonKey(name: 'geoname_id') String? geonameId, String? isp,@JsonKey(name: 'connection_type') String? connectionType, String? organization, String? asn, Currency? currency,@JsonKey(name: 'time_zone') TimeZone? timeZone
});


$CurrencyCopyWith<$Res>? get currency;$TimeZoneCopyWith<$Res>? get timeZone;

}
/// @nodoc
class _$IpLocationDataCopyWithImpl<$Res>
    implements $IpLocationDataCopyWith<$Res> {
  _$IpLocationDataCopyWithImpl(this._self, this._then);

  final IpLocationData _self;
  final $Res Function(IpLocationData) _then;

/// Create a copy of IpLocationData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ip = freezed,Object? hostname = freezed,Object? continentCode = freezed,Object? continentName = freezed,Object? countryCode2 = freezed,Object? countryCode3 = freezed,Object? countryName = freezed,Object? countryCapital = freezed,Object? stateProv = freezed,Object? district = freezed,Object? city = freezed,Object? zipcode = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? isEu = freezed,Object? callingCode = freezed,Object? countryTld = freezed,Object? languages = freezed,Object? countryFlag = freezed,Object? geonameId = freezed,Object? isp = freezed,Object? connectionType = freezed,Object? organization = freezed,Object? asn = freezed,Object? currency = freezed,Object? timeZone = freezed,}) {
  return _then(IpLocationData(
ip: freezed == ip ? _self.ip : ip // ignore: cast_nullable_to_non_nullable
as String?,hostname: freezed == hostname ? _self.hostname : hostname // ignore: cast_nullable_to_non_nullable
as String?,continentCode: freezed == continentCode ? _self.continentCode : continentCode // ignore: cast_nullable_to_non_nullable
as String?,continentName: freezed == continentName ? _self.continentName : continentName // ignore: cast_nullable_to_non_nullable
as String?,countryCode2: freezed == countryCode2 ? _self.countryCode2 : countryCode2 // ignore: cast_nullable_to_non_nullable
as String?,countryCode3: freezed == countryCode3 ? _self.countryCode3 : countryCode3 // ignore: cast_nullable_to_non_nullable
as String?,countryName: freezed == countryName ? _self.countryName : countryName // ignore: cast_nullable_to_non_nullable
as String?,countryCapital: freezed == countryCapital ? _self.countryCapital : countryCapital // ignore: cast_nullable_to_non_nullable
as String?,stateProv: freezed == stateProv ? _self.stateProv : stateProv // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,zipcode: freezed == zipcode ? _self.zipcode : zipcode // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as String?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as String?,isEu: freezed == isEu ? _self.isEu : isEu // ignore: cast_nullable_to_non_nullable
as bool?,callingCode: freezed == callingCode ? _self.callingCode : callingCode // ignore: cast_nullable_to_non_nullable
as String?,countryTld: freezed == countryTld ? _self.countryTld : countryTld // ignore: cast_nullable_to_non_nullable
as String?,languages: freezed == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as String?,countryFlag: freezed == countryFlag ? _self.countryFlag : countryFlag // ignore: cast_nullable_to_non_nullable
as String?,geonameId: freezed == geonameId ? _self.geonameId : geonameId // ignore: cast_nullable_to_non_nullable
as String?,isp: freezed == isp ? _self.isp : isp // ignore: cast_nullable_to_non_nullable
as String?,connectionType: freezed == connectionType ? _self.connectionType : connectionType // ignore: cast_nullable_to_non_nullable
as String?,organization: freezed == organization ? _self.organization : organization // ignore: cast_nullable_to_non_nullable
as String?,asn: freezed == asn ? _self.asn : asn // ignore: cast_nullable_to_non_nullable
as String?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency?,timeZone: freezed == timeZone ? _self.timeZone : timeZone // ignore: cast_nullable_to_non_nullable
as TimeZone?,
  ));
}
/// Create a copy of IpLocationData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CurrencyCopyWith<$Res>? get currency {
    if (_self.currency == null) {
    return null;
  }

  return $CurrencyCopyWith<$Res>(_self.currency!, (value) {
    return _then(_self.copyWith(currency: value));
  });
}/// Create a copy of IpLocationData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeZoneCopyWith<$Res>? get timeZone {
    if (_self.timeZone == null) {
    return null;
  }

  return $TimeZoneCopyWith<$Res>(_self.timeZone!, (value) {
    return _then(_self.copyWith(timeZone: value));
  });
}
}


/// Adds pattern-matching-related methods to [IpLocationData].
extension IpLocationDataPatterns on IpLocationData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IpLocationData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IpLocationData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IpLocationData value)  $default,){
final _that = this;
switch (_that) {
case _IpLocationData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IpLocationData value)?  $default,){
final _that = this;
switch (_that) {
case _IpLocationData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? ip,  String? hostname, @JsonKey(name: 'continent_code')  String? continentCode, @JsonKey(name: 'continent_name')  String? continentName, @JsonKey(name: 'country_code2')  String? countryCode2, @JsonKey(name: 'country_code3')  String? countryCode3, @JsonKey(name: 'country_name')  String? countryName, @JsonKey(name: 'country_capital')  String? countryCapital, @JsonKey(name: 'state_prov')  String? stateProv,  String? district,  String? city,  String? zipcode,  String? latitude,  String? longitude, @JsonKey(name: 'is_eu')  bool? isEu, @JsonKey(name: 'calling_code')  String? callingCode, @JsonKey(name: 'country_tld')  String? countryTld,  String? languages, @JsonKey(name: 'country_flag')  String? countryFlag, @JsonKey(name: 'geoname_id')  String? geonameId,  String? isp, @JsonKey(name: 'connection_type')  String? connectionType,  String? organization,  String? asn,  Currency? currency, @JsonKey(name: 'time_zone')  TimeZone? timeZone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IpLocationData() when $default != null:
return $default(_that.ip,_that.hostname,_that.continentCode,_that.continentName,_that.countryCode2,_that.countryCode3,_that.countryName,_that.countryCapital,_that.stateProv,_that.district,_that.city,_that.zipcode,_that.latitude,_that.longitude,_that.isEu,_that.callingCode,_that.countryTld,_that.languages,_that.countryFlag,_that.geonameId,_that.isp,_that.connectionType,_that.organization,_that.asn,_that.currency,_that.timeZone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? ip,  String? hostname, @JsonKey(name: 'continent_code')  String? continentCode, @JsonKey(name: 'continent_name')  String? continentName, @JsonKey(name: 'country_code2')  String? countryCode2, @JsonKey(name: 'country_code3')  String? countryCode3, @JsonKey(name: 'country_name')  String? countryName, @JsonKey(name: 'country_capital')  String? countryCapital, @JsonKey(name: 'state_prov')  String? stateProv,  String? district,  String? city,  String? zipcode,  String? latitude,  String? longitude, @JsonKey(name: 'is_eu')  bool? isEu, @JsonKey(name: 'calling_code')  String? callingCode, @JsonKey(name: 'country_tld')  String? countryTld,  String? languages, @JsonKey(name: 'country_flag')  String? countryFlag, @JsonKey(name: 'geoname_id')  String? geonameId,  String? isp, @JsonKey(name: 'connection_type')  String? connectionType,  String? organization,  String? asn,  Currency? currency, @JsonKey(name: 'time_zone')  TimeZone? timeZone)  $default,) {final _that = this;
switch (_that) {
case _IpLocationData():
return $default(_that.ip,_that.hostname,_that.continentCode,_that.continentName,_that.countryCode2,_that.countryCode3,_that.countryName,_that.countryCapital,_that.stateProv,_that.district,_that.city,_that.zipcode,_that.latitude,_that.longitude,_that.isEu,_that.callingCode,_that.countryTld,_that.languages,_that.countryFlag,_that.geonameId,_that.isp,_that.connectionType,_that.organization,_that.asn,_that.currency,_that.timeZone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? ip,  String? hostname, @JsonKey(name: 'continent_code')  String? continentCode, @JsonKey(name: 'continent_name')  String? continentName, @JsonKey(name: 'country_code2')  String? countryCode2, @JsonKey(name: 'country_code3')  String? countryCode3, @JsonKey(name: 'country_name')  String? countryName, @JsonKey(name: 'country_capital')  String? countryCapital, @JsonKey(name: 'state_prov')  String? stateProv,  String? district,  String? city,  String? zipcode,  String? latitude,  String? longitude, @JsonKey(name: 'is_eu')  bool? isEu, @JsonKey(name: 'calling_code')  String? callingCode, @JsonKey(name: 'country_tld')  String? countryTld,  String? languages, @JsonKey(name: 'country_flag')  String? countryFlag, @JsonKey(name: 'geoname_id')  String? geonameId,  String? isp, @JsonKey(name: 'connection_type')  String? connectionType,  String? organization,  String? asn,  Currency? currency, @JsonKey(name: 'time_zone')  TimeZone? timeZone)?  $default,) {final _that = this;
switch (_that) {
case _IpLocationData() when $default != null:
return $default(_that.ip,_that.hostname,_that.continentCode,_that.continentName,_that.countryCode2,_that.countryCode3,_that.countryName,_that.countryCapital,_that.stateProv,_that.district,_that.city,_that.zipcode,_that.latitude,_that.longitude,_that.isEu,_that.callingCode,_that.countryTld,_that.languages,_that.countryFlag,_that.geonameId,_that.isp,_that.connectionType,_that.organization,_that.asn,_that.currency,_that.timeZone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IpLocationData implements IpLocationData {
  const _IpLocationData({this.ip, this.hostname, @JsonKey(name: 'continent_code') this.continentCode, @JsonKey(name: 'continent_name') this.continentName, @JsonKey(name: 'country_code2') this.countryCode2, @JsonKey(name: 'country_code3') this.countryCode3, @JsonKey(name: 'country_name') this.countryName, @JsonKey(name: 'country_capital') this.countryCapital, @JsonKey(name: 'state_prov') this.stateProv, this.district, this.city, this.zipcode, this.latitude, this.longitude, @JsonKey(name: 'is_eu') this.isEu, @JsonKey(name: 'calling_code') this.callingCode, @JsonKey(name: 'country_tld') this.countryTld, this.languages, @JsonKey(name: 'country_flag') this.countryFlag, @JsonKey(name: 'geoname_id') this.geonameId, this.isp, @JsonKey(name: 'connection_type') this.connectionType, this.organization, this.asn, this.currency, @JsonKey(name: 'time_zone') this.timeZone});
  factory _IpLocationData.fromJson(Map<String, dynamic> json) => _$IpLocationDataFromJson(json);

@override final  String? ip;
@override final  String? hostname;
@override@JsonKey(name: 'continent_code') final  String? continentCode;
@override@JsonKey(name: 'continent_name') final  String? continentName;
@override@JsonKey(name: 'country_code2') final  String? countryCode2;
@override@JsonKey(name: 'country_code3') final  String? countryCode3;
@override@JsonKey(name: 'country_name') final  String? countryName;
@override@JsonKey(name: 'country_capital') final  String? countryCapital;
@override@JsonKey(name: 'state_prov') final  String? stateProv;
@override final  String? district;
@override final  String? city;
@override final  String? zipcode;
@override final  String? latitude;
@override final  String? longitude;
@override@JsonKey(name: 'is_eu') final  bool? isEu;
@override@JsonKey(name: 'calling_code') final  String? callingCode;
@override@JsonKey(name: 'country_tld') final  String? countryTld;
@override final  String? languages;
@override@JsonKey(name: 'country_flag') final  String? countryFlag;
@override@JsonKey(name: 'geoname_id') final  String? geonameId;
@override final  String? isp;
@override@JsonKey(name: 'connection_type') final  String? connectionType;
@override final  String? organization;
@override final  String? asn;
@override final  Currency? currency;
@override@JsonKey(name: 'time_zone') final  TimeZone? timeZone;

/// Create a copy of IpLocationData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IpLocationDataCopyWith<_IpLocationData> get copyWith => __$IpLocationDataCopyWithImpl<_IpLocationData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IpLocationDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IpLocationData&&(identical(other.ip, ip) || other.ip == ip)&&(identical(other.hostname, hostname) || other.hostname == hostname)&&(identical(other.continentCode, continentCode) || other.continentCode == continentCode)&&(identical(other.continentName, continentName) || other.continentName == continentName)&&(identical(other.countryCode2, countryCode2) || other.countryCode2 == countryCode2)&&(identical(other.countryCode3, countryCode3) || other.countryCode3 == countryCode3)&&(identical(other.countryName, countryName) || other.countryName == countryName)&&(identical(other.countryCapital, countryCapital) || other.countryCapital == countryCapital)&&(identical(other.stateProv, stateProv) || other.stateProv == stateProv)&&(identical(other.district, district) || other.district == district)&&(identical(other.city, city) || other.city == city)&&(identical(other.zipcode, zipcode) || other.zipcode == zipcode)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.isEu, isEu) || other.isEu == isEu)&&(identical(other.callingCode, callingCode) || other.callingCode == callingCode)&&(identical(other.countryTld, countryTld) || other.countryTld == countryTld)&&(identical(other.languages, languages) || other.languages == languages)&&(identical(other.countryFlag, countryFlag) || other.countryFlag == countryFlag)&&(identical(other.geonameId, geonameId) || other.geonameId == geonameId)&&(identical(other.isp, isp) || other.isp == isp)&&(identical(other.connectionType, connectionType) || other.connectionType == connectionType)&&(identical(other.organization, organization) || other.organization == organization)&&(identical(other.asn, asn) || other.asn == asn)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.timeZone, timeZone) || other.timeZone == timeZone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,ip,hostname,continentCode,continentName,countryCode2,countryCode3,countryName,countryCapital,stateProv,district,city,zipcode,latitude,longitude,isEu,callingCode,countryTld,languages,countryFlag,geonameId,isp,connectionType,organization,asn,currency,timeZone]);
}

@override
String toString() {
    return 'IpLocationData(ip: $ip, hostname: $hostname, continentCode: $continentCode, continentName: $continentName, countryCode2: $countryCode2, countryCode3: $countryCode3, countryName: $countryName, countryCapital: $countryCapital, stateProv: $stateProv, district: $district, city: $city, zipcode: $zipcode, latitude: $latitude, longitude: $longitude, isEu: $isEu, callingCode: $callingCode, countryTld: $countryTld, languages: $languages, countryFlag: $countryFlag, geonameId: $geonameId, isp: $isp, connectionType: $connectionType, organization: $organization, asn: $asn, currency: $currency, timeZone: $timeZone)';
}


}

/// @nodoc
abstract mixin class _$IpLocationDataCopyWith<$Res> implements $IpLocationDataCopyWith<$Res> {
  factory _$IpLocationDataCopyWith(_IpLocationData value, $Res Function(_IpLocationData) _then) = __$IpLocationDataCopyWithImpl;
@override @useResult
$Res call({
 String? ip, String? hostname,@JsonKey(name: 'continent_code') String? continentCode,@JsonKey(name: 'continent_name') String? continentName,@JsonKey(name: 'country_code2') String? countryCode2,@JsonKey(name: 'country_code3') String? countryCode3,@JsonKey(name: 'country_name') String? countryName,@JsonKey(name: 'country_capital') String? countryCapital,@JsonKey(name: 'state_prov') String? stateProv, String? district, String? city, String? zipcode, String? latitude, String? longitude,@JsonKey(name: 'is_eu') bool? isEu,@JsonKey(name: 'calling_code') String? callingCode,@JsonKey(name: 'country_tld') String? countryTld, String? languages,@JsonKey(name: 'country_flag') String? countryFlag,@JsonKey(name: 'geoname_id') String? geonameId, String? isp,@JsonKey(name: 'connection_type') String? connectionType, String? organization, String? asn, Currency? currency,@JsonKey(name: 'time_zone') TimeZone? timeZone
});


@override $CurrencyCopyWith<$Res>? get currency;@override $TimeZoneCopyWith<$Res>? get timeZone;

}
/// @nodoc
class __$IpLocationDataCopyWithImpl<$Res>
    implements _$IpLocationDataCopyWith<$Res> {
  __$IpLocationDataCopyWithImpl(this._self, this._then);

  final _IpLocationData _self;
  final $Res Function(_IpLocationData) _then;

/// Create a copy of IpLocationData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ip = freezed,Object? hostname = freezed,Object? continentCode = freezed,Object? continentName = freezed,Object? countryCode2 = freezed,Object? countryCode3 = freezed,Object? countryName = freezed,Object? countryCapital = freezed,Object? stateProv = freezed,Object? district = freezed,Object? city = freezed,Object? zipcode = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? isEu = freezed,Object? callingCode = freezed,Object? countryTld = freezed,Object? languages = freezed,Object? countryFlag = freezed,Object? geonameId = freezed,Object? isp = freezed,Object? connectionType = freezed,Object? organization = freezed,Object? asn = freezed,Object? currency = freezed,Object? timeZone = freezed,}) {
  return _then(_IpLocationData(
ip: freezed == ip ? _self.ip : ip // ignore: cast_nullable_to_non_nullable
as String?,hostname: freezed == hostname ? _self.hostname : hostname // ignore: cast_nullable_to_non_nullable
as String?,continentCode: freezed == continentCode ? _self.continentCode : continentCode // ignore: cast_nullable_to_non_nullable
as String?,continentName: freezed == continentName ? _self.continentName : continentName // ignore: cast_nullable_to_non_nullable
as String?,countryCode2: freezed == countryCode2 ? _self.countryCode2 : countryCode2 // ignore: cast_nullable_to_non_nullable
as String?,countryCode3: freezed == countryCode3 ? _self.countryCode3 : countryCode3 // ignore: cast_nullable_to_non_nullable
as String?,countryName: freezed == countryName ? _self.countryName : countryName // ignore: cast_nullable_to_non_nullable
as String?,countryCapital: freezed == countryCapital ? _self.countryCapital : countryCapital // ignore: cast_nullable_to_non_nullable
as String?,stateProv: freezed == stateProv ? _self.stateProv : stateProv // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,zipcode: freezed == zipcode ? _self.zipcode : zipcode // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as String?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as String?,isEu: freezed == isEu ? _self.isEu : isEu // ignore: cast_nullable_to_non_nullable
as bool?,callingCode: freezed == callingCode ? _self.callingCode : callingCode // ignore: cast_nullable_to_non_nullable
as String?,countryTld: freezed == countryTld ? _self.countryTld : countryTld // ignore: cast_nullable_to_non_nullable
as String?,languages: freezed == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as String?,countryFlag: freezed == countryFlag ? _self.countryFlag : countryFlag // ignore: cast_nullable_to_non_nullable
as String?,geonameId: freezed == geonameId ? _self.geonameId : geonameId // ignore: cast_nullable_to_non_nullable
as String?,isp: freezed == isp ? _self.isp : isp // ignore: cast_nullable_to_non_nullable
as String?,connectionType: freezed == connectionType ? _self.connectionType : connectionType // ignore: cast_nullable_to_non_nullable
as String?,organization: freezed == organization ? _self.organization : organization // ignore: cast_nullable_to_non_nullable
as String?,asn: freezed == asn ? _self.asn : asn // ignore: cast_nullable_to_non_nullable
as String?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency?,timeZone: freezed == timeZone ? _self.timeZone : timeZone // ignore: cast_nullable_to_non_nullable
as TimeZone?,
  ));
}

/// Create a copy of IpLocationData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CurrencyCopyWith<$Res>? get currency {
    if (_self.currency == null) {
    return null;
  }

  return $CurrencyCopyWith<$Res>(_self.currency!, (value) {
    return _then(_self.copyWith(currency: value));
  });
}/// Create a copy of IpLocationData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeZoneCopyWith<$Res>? get timeZone {
    if (_self.timeZone == null) {
    return null;
  }

  return $TimeZoneCopyWith<$Res>(_self.timeZone!, (value) {
    return _then(_self.copyWith(timeZone: value));
  });
}
}


/// @nodoc
mixin _$Currency {

 String? get code; String? get name; String? get symbol;
/// Create a copy of Currency
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CurrencyCopyWith<Currency> get copyWith => _$CurrencyCopyWithImpl<Currency>(this as Currency, _$identity);

  /// Serializes this Currency to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Currency;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Currency&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.symbol, _this.symbol) || other.symbol == _this.symbol));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Currency;
  return Object.hash(runtimeType,_this.code,_this.name,_this.symbol);
}

@override
String toString() {
  final _this = this as Currency;
  return 'Currency(code: ${_this.code}, name: ${_this.name}, symbol: ${_this.symbol})';
}


}

/// @nodoc
abstract mixin class $CurrencyCopyWith<$Res>  {
  factory $CurrencyCopyWith(Currency value, $Res Function(Currency) _then) = _$CurrencyCopyWithImpl;
@useResult
$Res call({
 String? code, String? name, String? symbol
});




}
/// @nodoc
class _$CurrencyCopyWithImpl<$Res>
    implements $CurrencyCopyWith<$Res> {
  _$CurrencyCopyWithImpl(this._self, this._then);

  final Currency _self;
  final $Res Function(Currency) _then;

/// Create a copy of Currency
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = freezed,Object? name = freezed,Object? symbol = freezed,}) {
  return _then(Currency(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,symbol: freezed == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Currency].
extension CurrencyPatterns on Currency {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Currency value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Currency() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Currency value)  $default,){
final _that = this;
switch (_that) {
case _Currency():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Currency value)?  $default,){
final _that = this;
switch (_that) {
case _Currency() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? code,  String? name,  String? symbol)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Currency() when $default != null:
return $default(_that.code,_that.name,_that.symbol);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? code,  String? name,  String? symbol)  $default,) {final _that = this;
switch (_that) {
case _Currency():
return $default(_that.code,_that.name,_that.symbol);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? code,  String? name,  String? symbol)?  $default,) {final _that = this;
switch (_that) {
case _Currency() when $default != null:
return $default(_that.code,_that.name,_that.symbol);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Currency implements Currency {
  const _Currency({this.code, this.name, this.symbol});
  factory _Currency.fromJson(Map<String, dynamic> json) => _$CurrencyFromJson(json);

@override final  String? code;
@override final  String? name;
@override final  String? symbol;

/// Create a copy of Currency
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CurrencyCopyWith<_Currency> get copyWith => __$CurrencyCopyWithImpl<_Currency>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CurrencyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Currency&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.symbol, symbol) || other.symbol == symbol));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,name,symbol);
}

@override
String toString() {
    return 'Currency(code: $code, name: $name, symbol: $symbol)';
}


}

/// @nodoc
abstract mixin class _$CurrencyCopyWith<$Res> implements $CurrencyCopyWith<$Res> {
  factory _$CurrencyCopyWith(_Currency value, $Res Function(_Currency) _then) = __$CurrencyCopyWithImpl;
@override @useResult
$Res call({
 String? code, String? name, String? symbol
});




}
/// @nodoc
class __$CurrencyCopyWithImpl<$Res>
    implements _$CurrencyCopyWith<$Res> {
  __$CurrencyCopyWithImpl(this._self, this._then);

  final _Currency _self;
  final $Res Function(_Currency) _then;

/// Create a copy of Currency
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = freezed,Object? name = freezed,Object? symbol = freezed,}) {
  return _then(_Currency(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,symbol: freezed == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TimeZone {

 String? get name; int? get offset;@JsonKey(name: 'current_time') String? get currentTime;@JsonKey(name: 'current_time_unix') double? get currentTimeUnix;@JsonKey(name: 'is_dst') bool? get isDst;@JsonKey(name: 'dst_savings') int? get dstSavings;
/// Create a copy of TimeZone
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimeZoneCopyWith<TimeZone> get copyWith => _$TimeZoneCopyWithImpl<TimeZone>(this as TimeZone, _$identity);

  /// Serializes this TimeZone to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TimeZone;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimeZone&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.offset, _this.offset) || other.offset == _this.offset)&&(identical(other.currentTime, _this.currentTime) || other.currentTime == _this.currentTime)&&(identical(other.currentTimeUnix, _this.currentTimeUnix) || other.currentTimeUnix == _this.currentTimeUnix)&&(identical(other.isDst, _this.isDst) || other.isDst == _this.isDst)&&(identical(other.dstSavings, _this.dstSavings) || other.dstSavings == _this.dstSavings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TimeZone;
  return Object.hash(runtimeType,_this.name,_this.offset,_this.currentTime,_this.currentTimeUnix,_this.isDst,_this.dstSavings);
}

@override
String toString() {
  final _this = this as TimeZone;
  return 'TimeZone(name: ${_this.name}, offset: ${_this.offset}, currentTime: ${_this.currentTime}, currentTimeUnix: ${_this.currentTimeUnix}, isDst: ${_this.isDst}, dstSavings: ${_this.dstSavings})';
}


}

/// @nodoc
abstract mixin class $TimeZoneCopyWith<$Res>  {
  factory $TimeZoneCopyWith(TimeZone value, $Res Function(TimeZone) _then) = _$TimeZoneCopyWithImpl;
@useResult
$Res call({
 String? name, int? offset,@JsonKey(name: 'current_time') String? currentTime,@JsonKey(name: 'current_time_unix') double? currentTimeUnix,@JsonKey(name: 'is_dst') bool? isDst,@JsonKey(name: 'dst_savings') int? dstSavings
});




}
/// @nodoc
class _$TimeZoneCopyWithImpl<$Res>
    implements $TimeZoneCopyWith<$Res> {
  _$TimeZoneCopyWithImpl(this._self, this._then);

  final TimeZone _self;
  final $Res Function(TimeZone) _then;

/// Create a copy of TimeZone
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? offset = freezed,Object? currentTime = freezed,Object? currentTimeUnix = freezed,Object? isDst = freezed,Object? dstSavings = freezed,}) {
  return _then(TimeZone(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,offset: freezed == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int?,currentTime: freezed == currentTime ? _self.currentTime : currentTime // ignore: cast_nullable_to_non_nullable
as String?,currentTimeUnix: freezed == currentTimeUnix ? _self.currentTimeUnix : currentTimeUnix // ignore: cast_nullable_to_non_nullable
as double?,isDst: freezed == isDst ? _self.isDst : isDst // ignore: cast_nullable_to_non_nullable
as bool?,dstSavings: freezed == dstSavings ? _self.dstSavings : dstSavings // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [TimeZone].
extension TimeZonePatterns on TimeZone {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimeZone value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimeZone() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimeZone value)  $default,){
final _that = this;
switch (_that) {
case _TimeZone():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimeZone value)?  $default,){
final _that = this;
switch (_that) {
case _TimeZone() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  int? offset, @JsonKey(name: 'current_time')  String? currentTime, @JsonKey(name: 'current_time_unix')  double? currentTimeUnix, @JsonKey(name: 'is_dst')  bool? isDst, @JsonKey(name: 'dst_savings')  int? dstSavings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimeZone() when $default != null:
return $default(_that.name,_that.offset,_that.currentTime,_that.currentTimeUnix,_that.isDst,_that.dstSavings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  int? offset, @JsonKey(name: 'current_time')  String? currentTime, @JsonKey(name: 'current_time_unix')  double? currentTimeUnix, @JsonKey(name: 'is_dst')  bool? isDst, @JsonKey(name: 'dst_savings')  int? dstSavings)  $default,) {final _that = this;
switch (_that) {
case _TimeZone():
return $default(_that.name,_that.offset,_that.currentTime,_that.currentTimeUnix,_that.isDst,_that.dstSavings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  int? offset, @JsonKey(name: 'current_time')  String? currentTime, @JsonKey(name: 'current_time_unix')  double? currentTimeUnix, @JsonKey(name: 'is_dst')  bool? isDst, @JsonKey(name: 'dst_savings')  int? dstSavings)?  $default,) {final _that = this;
switch (_that) {
case _TimeZone() when $default != null:
return $default(_that.name,_that.offset,_that.currentTime,_that.currentTimeUnix,_that.isDst,_that.dstSavings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TimeZone implements TimeZone {
  const _TimeZone({this.name, this.offset, @JsonKey(name: 'current_time') this.currentTime, @JsonKey(name: 'current_time_unix') this.currentTimeUnix, @JsonKey(name: 'is_dst') this.isDst, @JsonKey(name: 'dst_savings') this.dstSavings});
  factory _TimeZone.fromJson(Map<String, dynamic> json) => _$TimeZoneFromJson(json);

@override final  String? name;
@override final  int? offset;
@override@JsonKey(name: 'current_time') final  String? currentTime;
@override@JsonKey(name: 'current_time_unix') final  double? currentTimeUnix;
@override@JsonKey(name: 'is_dst') final  bool? isDst;
@override@JsonKey(name: 'dst_savings') final  int? dstSavings;

/// Create a copy of TimeZone
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimeZoneCopyWith<_TimeZone> get copyWith => __$TimeZoneCopyWithImpl<_TimeZone>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TimeZoneToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimeZone&&(identical(other.name, name) || other.name == name)&&(identical(other.offset, offset) || other.offset == offset)&&(identical(other.currentTime, currentTime) || other.currentTime == currentTime)&&(identical(other.currentTimeUnix, currentTimeUnix) || other.currentTimeUnix == currentTimeUnix)&&(identical(other.isDst, isDst) || other.isDst == isDst)&&(identical(other.dstSavings, dstSavings) || other.dstSavings == dstSavings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,offset,currentTime,currentTimeUnix,isDst,dstSavings);
}

@override
String toString() {
    return 'TimeZone(name: $name, offset: $offset, currentTime: $currentTime, currentTimeUnix: $currentTimeUnix, isDst: $isDst, dstSavings: $dstSavings)';
}


}

/// @nodoc
abstract mixin class _$TimeZoneCopyWith<$Res> implements $TimeZoneCopyWith<$Res> {
  factory _$TimeZoneCopyWith(_TimeZone value, $Res Function(_TimeZone) _then) = __$TimeZoneCopyWithImpl;
@override @useResult
$Res call({
 String? name, int? offset,@JsonKey(name: 'current_time') String? currentTime,@JsonKey(name: 'current_time_unix') double? currentTimeUnix,@JsonKey(name: 'is_dst') bool? isDst,@JsonKey(name: 'dst_savings') int? dstSavings
});




}
/// @nodoc
class __$TimeZoneCopyWithImpl<$Res>
    implements _$TimeZoneCopyWith<$Res> {
  __$TimeZoneCopyWithImpl(this._self, this._then);

  final _TimeZone _self;
  final $Res Function(_TimeZone) _then;

/// Create a copy of TimeZone
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? offset = freezed,Object? currentTime = freezed,Object? currentTimeUnix = freezed,Object? isDst = freezed,Object? dstSavings = freezed,}) {
  return _then(_TimeZone(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,offset: freezed == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int?,currentTime: freezed == currentTime ? _self.currentTime : currentTime // ignore: cast_nullable_to_non_nullable
as String?,currentTimeUnix: freezed == currentTimeUnix ? _self.currentTimeUnix : currentTimeUnix // ignore: cast_nullable_to_non_nullable
as double?,isDst: freezed == isDst ? _self.isDst : isDst // ignore: cast_nullable_to_non_nullable
as bool?,dstSavings: freezed == dstSavings ? _self.dstSavings : dstSavings // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
