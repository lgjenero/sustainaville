// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_state_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameView {

 GameViewType get type; String? get typeId;
/// Create a copy of GameView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameViewCopyWith<GameView> get copyWith => _$GameViewCopyWithImpl<GameView>(this as GameView, _$identity);

  /// Serializes this GameView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameView&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.typeId, _this.typeId) || other.typeId == _this.typeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameView;
  return Object.hash(runtimeType,_this.type,_this.typeId);
}

@override
String toString() {
  final _this = this as GameView;
  return 'GameView(type: ${_this.type}, typeId: ${_this.typeId})';
}


}

/// @nodoc
abstract mixin class $GameViewCopyWith<$Res>  {
  factory $GameViewCopyWith(GameView value, $Res Function(GameView) _then) = _$GameViewCopyWithImpl;
@useResult
$Res call({
 GameViewType type, String? typeId
});




}
/// @nodoc
class _$GameViewCopyWithImpl<$Res>
    implements $GameViewCopyWith<$Res> {
  _$GameViewCopyWithImpl(this._self, this._then);

  final GameView _self;
  final $Res Function(GameView) _then;

/// Create a copy of GameView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? typeId = freezed,}) {
  return _then(GameView(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as GameViewType,typeId: freezed == typeId ? _self.typeId : typeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GameView].
extension GameViewPatterns on GameView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameView value)  $default,){
final _that = this;
switch (_that) {
case _GameView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameView value)?  $default,){
final _that = this;
switch (_that) {
case _GameView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GameViewType type,  String? typeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameView() when $default != null:
return $default(_that.type,_that.typeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GameViewType type,  String? typeId)  $default,) {final _that = this;
switch (_that) {
case _GameView():
return $default(_that.type,_that.typeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GameViewType type,  String? typeId)?  $default,) {final _that = this;
switch (_that) {
case _GameView() when $default != null:
return $default(_that.type,_that.typeId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameView implements GameView {
  const _GameView({required this.type, this.typeId});
  factory _GameView.fromJson(Map<String, dynamic> json) => _$GameViewFromJson(json);

@override final  GameViewType type;
@override final  String? typeId;

/// Create a copy of GameView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameViewCopyWith<_GameView> get copyWith => __$GameViewCopyWithImpl<_GameView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameViewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameView&&(identical(other.type, type) || other.type == type)&&(identical(other.typeId, typeId) || other.typeId == typeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,typeId);
}

@override
String toString() {
    return 'GameView(type: $type, typeId: $typeId)';
}


}

/// @nodoc
abstract mixin class _$GameViewCopyWith<$Res> implements $GameViewCopyWith<$Res> {
  factory _$GameViewCopyWith(_GameView value, $Res Function(_GameView) _then) = __$GameViewCopyWithImpl;
@override @useResult
$Res call({
 GameViewType type, String? typeId
});




}
/// @nodoc
class __$GameViewCopyWithImpl<$Res>
    implements _$GameViewCopyWith<$Res> {
  __$GameViewCopyWithImpl(this._self, this._then);

  final _GameView _self;
  final $Res Function(_GameView) _then;

/// Create a copy of GameView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? typeId = freezed,}) {
  return _then(_GameView(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as GameViewType,typeId: freezed == typeId ? _self.typeId : typeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$GameSatateData {

 GameStatus get status; GameCreationPhase get creationPhase; GameView get view; List<Representative> get representatives; List<Constituency> get constituencies; List<LobbyingGroup> get lobbyingGroups; List<Party> get parties; List<Bill> get bills; num get constituency; num get publicOpinion; num get funds; num get sustainabiliyScore; num get greenScore; List<String> get history; List<Campaign> get campaigns;
/// Create a copy of GameSatateData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameSatateDataCopyWith<GameSatateData> get copyWith => _$GameSatateDataCopyWithImpl<GameSatateData>(this as GameSatateData, _$identity);

  /// Serializes this GameSatateData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameSatateData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameSatateData&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.creationPhase, _this.creationPhase) || other.creationPhase == _this.creationPhase)&&(identical(other.view, _this.view) || other.view == _this.view)&&const DeepCollectionEquality().equals(other.representatives, _this.representatives)&&const DeepCollectionEquality().equals(other.constituencies, _this.constituencies)&&const DeepCollectionEquality().equals(other.lobbyingGroups, _this.lobbyingGroups)&&const DeepCollectionEquality().equals(other.parties, _this.parties)&&const DeepCollectionEquality().equals(other.bills, _this.bills)&&(identical(other.constituency, _this.constituency) || other.constituency == _this.constituency)&&(identical(other.publicOpinion, _this.publicOpinion) || other.publicOpinion == _this.publicOpinion)&&(identical(other.funds, _this.funds) || other.funds == _this.funds)&&(identical(other.sustainabiliyScore, _this.sustainabiliyScore) || other.sustainabiliyScore == _this.sustainabiliyScore)&&(identical(other.greenScore, _this.greenScore) || other.greenScore == _this.greenScore)&&const DeepCollectionEquality().equals(other.history, _this.history)&&const DeepCollectionEquality().equals(other.campaigns, _this.campaigns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameSatateData;
  return Object.hash(runtimeType,_this.status,_this.creationPhase,_this.view,const DeepCollectionEquality().hash(_this.representatives),const DeepCollectionEquality().hash(_this.constituencies),const DeepCollectionEquality().hash(_this.lobbyingGroups),const DeepCollectionEquality().hash(_this.parties),const DeepCollectionEquality().hash(_this.bills),_this.constituency,_this.publicOpinion,_this.funds,_this.sustainabiliyScore,_this.greenScore,const DeepCollectionEquality().hash(_this.history),const DeepCollectionEquality().hash(_this.campaigns));
}

@override
String toString() {
  final _this = this as GameSatateData;
  return 'GameSatateData(status: ${_this.status}, creationPhase: ${_this.creationPhase}, view: ${_this.view}, representatives: ${_this.representatives}, constituencies: ${_this.constituencies}, lobbyingGroups: ${_this.lobbyingGroups}, parties: ${_this.parties}, bills: ${_this.bills}, constituency: ${_this.constituency}, publicOpinion: ${_this.publicOpinion}, funds: ${_this.funds}, sustainabiliyScore: ${_this.sustainabiliyScore}, greenScore: ${_this.greenScore}, history: ${_this.history}, campaigns: ${_this.campaigns})';
}


}

/// @nodoc
abstract mixin class $GameSatateDataCopyWith<$Res>  {
  factory $GameSatateDataCopyWith(GameSatateData value, $Res Function(GameSatateData) _then) = _$GameSatateDataCopyWithImpl;
@useResult
$Res call({
 GameStatus status, GameCreationPhase creationPhase, GameView view, List<Representative> representatives, List<Constituency> constituencies, List<LobbyingGroup> lobbyingGroups, List<Party> parties, List<Bill> bills, num constituency, num publicOpinion, num funds, num sustainabiliyScore, num greenScore, List<String> history, List<Campaign> campaigns
});


$GameViewCopyWith<$Res> get view;

}
/// @nodoc
class _$GameSatateDataCopyWithImpl<$Res>
    implements $GameSatateDataCopyWith<$Res> {
  _$GameSatateDataCopyWithImpl(this._self, this._then);

  final GameSatateData _self;
  final $Res Function(GameSatateData) _then;

/// Create a copy of GameSatateData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? creationPhase = null,Object? view = null,Object? representatives = null,Object? constituencies = null,Object? lobbyingGroups = null,Object? parties = null,Object? bills = null,Object? constituency = null,Object? publicOpinion = null,Object? funds = null,Object? sustainabiliyScore = null,Object? greenScore = null,Object? history = null,Object? campaigns = null,}) {
  return _then(GameSatateData(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GameStatus,creationPhase: null == creationPhase ? _self.creationPhase : creationPhase // ignore: cast_nullable_to_non_nullable
as GameCreationPhase,view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as GameView,representatives: null == representatives ? _self.representatives : representatives // ignore: cast_nullable_to_non_nullable
as List<Representative>,constituencies: null == constituencies ? _self.constituencies : constituencies // ignore: cast_nullable_to_non_nullable
as List<Constituency>,lobbyingGroups: null == lobbyingGroups ? _self.lobbyingGroups : lobbyingGroups // ignore: cast_nullable_to_non_nullable
as List<LobbyingGroup>,parties: null == parties ? _self.parties : parties // ignore: cast_nullable_to_non_nullable
as List<Party>,bills: null == bills ? _self.bills : bills // ignore: cast_nullable_to_non_nullable
as List<Bill>,constituency: null == constituency ? _self.constituency : constituency // ignore: cast_nullable_to_non_nullable
as num,publicOpinion: null == publicOpinion ? _self.publicOpinion : publicOpinion // ignore: cast_nullable_to_non_nullable
as num,funds: null == funds ? _self.funds : funds // ignore: cast_nullable_to_non_nullable
as num,sustainabiliyScore: null == sustainabiliyScore ? _self.sustainabiliyScore : sustainabiliyScore // ignore: cast_nullable_to_non_nullable
as num,greenScore: null == greenScore ? _self.greenScore : greenScore // ignore: cast_nullable_to_non_nullable
as num,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<String>,campaigns: null == campaigns ? _self.campaigns : campaigns // ignore: cast_nullable_to_non_nullable
as List<Campaign>,
  ));
}
/// Create a copy of GameSatateData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameViewCopyWith<$Res> get view {
  
  return $GameViewCopyWith<$Res>(_self.view, (value) {
    return _then(_self.copyWith(view: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameSatateData].
extension GameSatateDataPatterns on GameSatateData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameSatateData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameSatateData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameSatateData value)  $default,){
final _that = this;
switch (_that) {
case _GameSatateData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameSatateData value)?  $default,){
final _that = this;
switch (_that) {
case _GameSatateData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GameStatus status,  GameCreationPhase creationPhase,  GameView view,  List<Representative> representatives,  List<Constituency> constituencies,  List<LobbyingGroup> lobbyingGroups,  List<Party> parties,  List<Bill> bills,  num constituency,  num publicOpinion,  num funds,  num sustainabiliyScore,  num greenScore,  List<String> history,  List<Campaign> campaigns)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameSatateData() when $default != null:
return $default(_that.status,_that.creationPhase,_that.view,_that.representatives,_that.constituencies,_that.lobbyingGroups,_that.parties,_that.bills,_that.constituency,_that.publicOpinion,_that.funds,_that.sustainabiliyScore,_that.greenScore,_that.history,_that.campaigns);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GameStatus status,  GameCreationPhase creationPhase,  GameView view,  List<Representative> representatives,  List<Constituency> constituencies,  List<LobbyingGroup> lobbyingGroups,  List<Party> parties,  List<Bill> bills,  num constituency,  num publicOpinion,  num funds,  num sustainabiliyScore,  num greenScore,  List<String> history,  List<Campaign> campaigns)  $default,) {final _that = this;
switch (_that) {
case _GameSatateData():
return $default(_that.status,_that.creationPhase,_that.view,_that.representatives,_that.constituencies,_that.lobbyingGroups,_that.parties,_that.bills,_that.constituency,_that.publicOpinion,_that.funds,_that.sustainabiliyScore,_that.greenScore,_that.history,_that.campaigns);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GameStatus status,  GameCreationPhase creationPhase,  GameView view,  List<Representative> representatives,  List<Constituency> constituencies,  List<LobbyingGroup> lobbyingGroups,  List<Party> parties,  List<Bill> bills,  num constituency,  num publicOpinion,  num funds,  num sustainabiliyScore,  num greenScore,  List<String> history,  List<Campaign> campaigns)?  $default,) {final _that = this;
switch (_that) {
case _GameSatateData() when $default != null:
return $default(_that.status,_that.creationPhase,_that.view,_that.representatives,_that.constituencies,_that.lobbyingGroups,_that.parties,_that.bills,_that.constituency,_that.publicOpinion,_that.funds,_that.sustainabiliyScore,_that.greenScore,_that.history,_that.campaigns);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameSatateData implements GameSatateData {
  const _GameSatateData({required this.status, required this.creationPhase, required this.view, required  List<Representative> representatives, required  List<Constituency> constituencies, required  List<LobbyingGroup> lobbyingGroups, required  List<Party> parties, required  List<Bill> bills, required this.constituency, required this.publicOpinion, required this.funds, required this.sustainabiliyScore, required this.greenScore,  List<String> history = const [],  List<Campaign> campaigns = const []}): _representatives = representatives,_constituencies = constituencies,_lobbyingGroups = lobbyingGroups,_parties = parties,_bills = bills,_history = history,_campaigns = campaigns;
  factory _GameSatateData.fromJson(Map<String, dynamic> json) => _$GameSatateDataFromJson(json);

@override final  GameStatus status;
@override final  GameCreationPhase creationPhase;
@override final  GameView view;
 final  List<Representative> _representatives;
@override List<Representative> get representatives {
  if (_representatives is EqualUnmodifiableListView) return _representatives;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_representatives);
}

 final  List<Constituency> _constituencies;
@override List<Constituency> get constituencies {
  if (_constituencies is EqualUnmodifiableListView) return _constituencies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_constituencies);
}

 final  List<LobbyingGroup> _lobbyingGroups;
@override List<LobbyingGroup> get lobbyingGroups {
  if (_lobbyingGroups is EqualUnmodifiableListView) return _lobbyingGroups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lobbyingGroups);
}

 final  List<Party> _parties;
@override List<Party> get parties {
  if (_parties is EqualUnmodifiableListView) return _parties;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parties);
}

 final  List<Bill> _bills;
@override List<Bill> get bills {
  if (_bills is EqualUnmodifiableListView) return _bills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bills);
}

@override final  num constituency;
@override final  num publicOpinion;
@override final  num funds;
@override final  num sustainabiliyScore;
@override final  num greenScore;
 final  List<String> _history;
@override@JsonKey() List<String> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}

 final  List<Campaign> _campaigns;
@override@JsonKey() List<Campaign> get campaigns {
  if (_campaigns is EqualUnmodifiableListView) return _campaigns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_campaigns);
}


/// Create a copy of GameSatateData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameSatateDataCopyWith<_GameSatateData> get copyWith => __$GameSatateDataCopyWithImpl<_GameSatateData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameSatateDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameSatateData&&(identical(other.status, status) || other.status == status)&&(identical(other.creationPhase, creationPhase) || other.creationPhase == creationPhase)&&(identical(other.view, view) || other.view == view)&&const DeepCollectionEquality().equals(other.representatives, _representatives)&&const DeepCollectionEquality().equals(other.constituencies, _constituencies)&&const DeepCollectionEquality().equals(other.lobbyingGroups, _lobbyingGroups)&&const DeepCollectionEquality().equals(other.parties, _parties)&&const DeepCollectionEquality().equals(other.bills, _bills)&&(identical(other.constituency, constituency) || other.constituency == constituency)&&(identical(other.publicOpinion, publicOpinion) || other.publicOpinion == publicOpinion)&&(identical(other.funds, funds) || other.funds == funds)&&(identical(other.sustainabiliyScore, sustainabiliyScore) || other.sustainabiliyScore == sustainabiliyScore)&&(identical(other.greenScore, greenScore) || other.greenScore == greenScore)&&const DeepCollectionEquality().equals(other.history, _history)&&const DeepCollectionEquality().equals(other.campaigns, _campaigns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,creationPhase,view,const DeepCollectionEquality().hash(_representatives),const DeepCollectionEquality().hash(_constituencies),const DeepCollectionEquality().hash(_lobbyingGroups),const DeepCollectionEquality().hash(_parties),const DeepCollectionEquality().hash(_bills),constituency,publicOpinion,funds,sustainabiliyScore,greenScore,const DeepCollectionEquality().hash(_history),const DeepCollectionEquality().hash(_campaigns));
}

@override
String toString() {
    return 'GameSatateData(status: $status, creationPhase: $creationPhase, view: $view, representatives: $representatives, constituencies: $constituencies, lobbyingGroups: $lobbyingGroups, parties: $parties, bills: $bills, constituency: $constituency, publicOpinion: $publicOpinion, funds: $funds, sustainabiliyScore: $sustainabiliyScore, greenScore: $greenScore, history: $history, campaigns: $campaigns)';
}


}

/// @nodoc
abstract mixin class _$GameSatateDataCopyWith<$Res> implements $GameSatateDataCopyWith<$Res> {
  factory _$GameSatateDataCopyWith(_GameSatateData value, $Res Function(_GameSatateData) _then) = __$GameSatateDataCopyWithImpl;
@override @useResult
$Res call({
 GameStatus status, GameCreationPhase creationPhase, GameView view, List<Representative> representatives, List<Constituency> constituencies, List<LobbyingGroup> lobbyingGroups, List<Party> parties, List<Bill> bills, num constituency, num publicOpinion, num funds, num sustainabiliyScore, num greenScore, List<String> history, List<Campaign> campaigns
});


@override $GameViewCopyWith<$Res> get view;

}
/// @nodoc
class __$GameSatateDataCopyWithImpl<$Res>
    implements _$GameSatateDataCopyWith<$Res> {
  __$GameSatateDataCopyWithImpl(this._self, this._then);

  final _GameSatateData _self;
  final $Res Function(_GameSatateData) _then;

/// Create a copy of GameSatateData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? creationPhase = null,Object? view = null,Object? representatives = null,Object? constituencies = null,Object? lobbyingGroups = null,Object? parties = null,Object? bills = null,Object? constituency = null,Object? publicOpinion = null,Object? funds = null,Object? sustainabiliyScore = null,Object? greenScore = null,Object? history = null,Object? campaigns = null,}) {
  return _then(_GameSatateData(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GameStatus,creationPhase: null == creationPhase ? _self.creationPhase : creationPhase // ignore: cast_nullable_to_non_nullable
as GameCreationPhase,view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as GameView,representatives: null == representatives ? _self._representatives : representatives // ignore: cast_nullable_to_non_nullable
as List<Representative>,constituencies: null == constituencies ? _self._constituencies : constituencies // ignore: cast_nullable_to_non_nullable
as List<Constituency>,lobbyingGroups: null == lobbyingGroups ? _self._lobbyingGroups : lobbyingGroups // ignore: cast_nullable_to_non_nullable
as List<LobbyingGroup>,parties: null == parties ? _self._parties : parties // ignore: cast_nullable_to_non_nullable
as List<Party>,bills: null == bills ? _self._bills : bills // ignore: cast_nullable_to_non_nullable
as List<Bill>,constituency: null == constituency ? _self.constituency : constituency // ignore: cast_nullable_to_non_nullable
as num,publicOpinion: null == publicOpinion ? _self.publicOpinion : publicOpinion // ignore: cast_nullable_to_non_nullable
as num,funds: null == funds ? _self.funds : funds // ignore: cast_nullable_to_non_nullable
as num,sustainabiliyScore: null == sustainabiliyScore ? _self.sustainabiliyScore : sustainabiliyScore // ignore: cast_nullable_to_non_nullable
as num,greenScore: null == greenScore ? _self.greenScore : greenScore // ignore: cast_nullable_to_non_nullable
as num,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<String>,campaigns: null == campaigns ? _self._campaigns : campaigns // ignore: cast_nullable_to_non_nullable
as List<Campaign>,
  ));
}

/// Create a copy of GameSatateData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameViewCopyWith<$Res> get view {
  
  return $GameViewCopyWith<$Res>(_self.view, (value) {
    return _then(_self.copyWith(view: value));
  });
}
}

// dart format on
