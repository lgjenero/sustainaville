// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'move.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
Move _$MoveFromJson(
  Map<String, dynamic> json
) {
        switch (json['type']) {
                  case 'appeal':
          return MoveAppeal.fromJson(
            json
          );
                case 'rapport':
          return MoveRapport.fromJson(
            json
          );
                case 'probe':
          return MoveProbe.fromJson(
            json
          );
                case 'cutClause':
          return MoveCutClause.fromJson(
            json
          );
                case 'addClause':
          return MoveAddClause.fromJson(
            json
          );
                case 'offerRider':
          return MoveOfferRider.fromJson(
            json
          );
                case 'promiseFavour':
          return MovePromiseFavour.fromJson(
            json
          );
                case 'callInFavour':
          return MoveCallInFavour.fromJson(
            json
          );
                case 'offerMoney':
          return MoveOfferMoney.fromJson(
            json
          );
                case 'askSupport':
          return MoveAskSupport.fromJson(
            json
          );
                case 'leave':
          return MoveLeave.fromJson(
            json
          );
                case 'outOfLine':
          return MoveOutOfLine.fromJson(
            json
          );
                case 'threaten':
          return MoveThreaten.fromJson(
            json
          );
                case 'offerToBury':
          return MoveOfferToBury.fromJson(
            json
          );
                case 'feedDirt':
          return MoveFeedDirt.fromJson(
            json
          );
                case 'payJournalist':
          return MovePayJournalist.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'type',
  'Move',
  'Invalid union type "${json['type']}"!'
);
        }
      
}

/// @nodoc
mixin _$Move {



  /// Serializes this Move to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Move);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Move()';
}


}

/// @nodoc
class $MoveCopyWith<$Res>  {
$MoveCopyWith(Move _, $Res Function(Move) __);
}


/// Adds pattern-matching-related methods to [Move].
extension MovePatterns on Move {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MoveAppeal value)?  appeal,TResult Function( MoveRapport value)?  rapport,TResult Function( MoveProbe value)?  probe,TResult Function( MoveCutClause value)?  cutClause,TResult Function( MoveAddClause value)?  addClause,TResult Function( MoveOfferRider value)?  offerRider,TResult Function( MovePromiseFavour value)?  promiseFavour,TResult Function( MoveCallInFavour value)?  callInFavour,TResult Function( MoveOfferMoney value)?  offerMoney,TResult Function( MoveAskSupport value)?  askSupport,TResult Function( MoveLeave value)?  leave,TResult Function( MoveOutOfLine value)?  outOfLine,TResult Function( MoveThreaten value)?  threaten,TResult Function( MoveOfferToBury value)?  offerToBury,TResult Function( MoveFeedDirt value)?  feedDirt,TResult Function( MovePayJournalist value)?  payJournalist,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MoveAppeal() when appeal != null:
return appeal(_that);case MoveRapport() when rapport != null:
return rapport(_that);case MoveProbe() when probe != null:
return probe(_that);case MoveCutClause() when cutClause != null:
return cutClause(_that);case MoveAddClause() when addClause != null:
return addClause(_that);case MoveOfferRider() when offerRider != null:
return offerRider(_that);case MovePromiseFavour() when promiseFavour != null:
return promiseFavour(_that);case MoveCallInFavour() when callInFavour != null:
return callInFavour(_that);case MoveOfferMoney() when offerMoney != null:
return offerMoney(_that);case MoveAskSupport() when askSupport != null:
return askSupport(_that);case MoveLeave() when leave != null:
return leave(_that);case MoveOutOfLine() when outOfLine != null:
return outOfLine(_that);case MoveThreaten() when threaten != null:
return threaten(_that);case MoveOfferToBury() when offerToBury != null:
return offerToBury(_that);case MoveFeedDirt() when feedDirt != null:
return feedDirt(_that);case MovePayJournalist() when payJournalist != null:
return payJournalist(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MoveAppeal value)  appeal,required TResult Function( MoveRapport value)  rapport,required TResult Function( MoveProbe value)  probe,required TResult Function( MoveCutClause value)  cutClause,required TResult Function( MoveAddClause value)  addClause,required TResult Function( MoveOfferRider value)  offerRider,required TResult Function( MovePromiseFavour value)  promiseFavour,required TResult Function( MoveCallInFavour value)  callInFavour,required TResult Function( MoveOfferMoney value)  offerMoney,required TResult Function( MoveAskSupport value)  askSupport,required TResult Function( MoveLeave value)  leave,required TResult Function( MoveOutOfLine value)  outOfLine,required TResult Function( MoveThreaten value)  threaten,required TResult Function( MoveOfferToBury value)  offerToBury,required TResult Function( MoveFeedDirt value)  feedDirt,required TResult Function( MovePayJournalist value)  payJournalist,}){
final _that = this;
switch (_that) {
case MoveAppeal():
return appeal(_that);case MoveRapport():
return rapport(_that);case MoveProbe():
return probe(_that);case MoveCutClause():
return cutClause(_that);case MoveAddClause():
return addClause(_that);case MoveOfferRider():
return offerRider(_that);case MovePromiseFavour():
return promiseFavour(_that);case MoveCallInFavour():
return callInFavour(_that);case MoveOfferMoney():
return offerMoney(_that);case MoveAskSupport():
return askSupport(_that);case MoveLeave():
return leave(_that);case MoveOutOfLine():
return outOfLine(_that);case MoveThreaten():
return threaten(_that);case MoveOfferToBury():
return offerToBury(_that);case MoveFeedDirt():
return feedDirt(_that);case MovePayJournalist():
return payJournalist(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MoveAppeal value)?  appeal,TResult? Function( MoveRapport value)?  rapport,TResult? Function( MoveProbe value)?  probe,TResult? Function( MoveCutClause value)?  cutClause,TResult? Function( MoveAddClause value)?  addClause,TResult? Function( MoveOfferRider value)?  offerRider,TResult? Function( MovePromiseFavour value)?  promiseFavour,TResult? Function( MoveCallInFavour value)?  callInFavour,TResult? Function( MoveOfferMoney value)?  offerMoney,TResult? Function( MoveAskSupport value)?  askSupport,TResult? Function( MoveLeave value)?  leave,TResult? Function( MoveOutOfLine value)?  outOfLine,TResult? Function( MoveThreaten value)?  threaten,TResult? Function( MoveOfferToBury value)?  offerToBury,TResult? Function( MoveFeedDirt value)?  feedDirt,TResult? Function( MovePayJournalist value)?  payJournalist,}){
final _that = this;
switch (_that) {
case MoveAppeal() when appeal != null:
return appeal(_that);case MoveRapport() when rapport != null:
return rapport(_that);case MoveProbe() when probe != null:
return probe(_that);case MoveCutClause() when cutClause != null:
return cutClause(_that);case MoveAddClause() when addClause != null:
return addClause(_that);case MoveOfferRider() when offerRider != null:
return offerRider(_that);case MovePromiseFavour() when promiseFavour != null:
return promiseFavour(_that);case MoveCallInFavour() when callInFavour != null:
return callInFavour(_that);case MoveOfferMoney() when offerMoney != null:
return offerMoney(_that);case MoveAskSupport() when askSupport != null:
return askSupport(_that);case MoveLeave() when leave != null:
return leave(_that);case MoveOutOfLine() when outOfLine != null:
return outOfLine(_that);case MoveThreaten() when threaten != null:
return threaten(_that);case MoveOfferToBury() when offerToBury != null:
return offerToBury(_that);case MoveFeedDirt() when feedDirt != null:
return feedDirt(_that);case MovePayJournalist() when payJournalist != null:
return payJournalist(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  appeal,TResult Function()?  rapport,TResult Function()?  probe,TResult Function( String clauseId)?  cutClause,TResult Function( String clauseId)?  addClause,TResult Function( String clauseId)?  offerRider,TResult Function()?  promiseFavour,TResult Function( String iouId)?  callInFavour,TResult Function( String size)?  offerMoney,TResult Function()?  askSupport,TResult Function()?  leave,TResult Function()?  outOfLine,TResult Function()?  threaten,TResult Function()?  offerToBury,TResult Function( String targetId)?  feedDirt,TResult Function()?  payJournalist,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MoveAppeal() when appeal != null:
return appeal();case MoveRapport() when rapport != null:
return rapport();case MoveProbe() when probe != null:
return probe();case MoveCutClause() when cutClause != null:
return cutClause(_that.clauseId);case MoveAddClause() when addClause != null:
return addClause(_that.clauseId);case MoveOfferRider() when offerRider != null:
return offerRider(_that.clauseId);case MovePromiseFavour() when promiseFavour != null:
return promiseFavour();case MoveCallInFavour() when callInFavour != null:
return callInFavour(_that.iouId);case MoveOfferMoney() when offerMoney != null:
return offerMoney(_that.size);case MoveAskSupport() when askSupport != null:
return askSupport();case MoveLeave() when leave != null:
return leave();case MoveOutOfLine() when outOfLine != null:
return outOfLine();case MoveThreaten() when threaten != null:
return threaten();case MoveOfferToBury() when offerToBury != null:
return offerToBury();case MoveFeedDirt() when feedDirt != null:
return feedDirt(_that.targetId);case MovePayJournalist() when payJournalist != null:
return payJournalist();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  appeal,required TResult Function()  rapport,required TResult Function()  probe,required TResult Function( String clauseId)  cutClause,required TResult Function( String clauseId)  addClause,required TResult Function( String clauseId)  offerRider,required TResult Function()  promiseFavour,required TResult Function( String iouId)  callInFavour,required TResult Function( String size)  offerMoney,required TResult Function()  askSupport,required TResult Function()  leave,required TResult Function()  outOfLine,required TResult Function()  threaten,required TResult Function()  offerToBury,required TResult Function( String targetId)  feedDirt,required TResult Function()  payJournalist,}) {final _that = this;
switch (_that) {
case MoveAppeal():
return appeal();case MoveRapport():
return rapport();case MoveProbe():
return probe();case MoveCutClause():
return cutClause(_that.clauseId);case MoveAddClause():
return addClause(_that.clauseId);case MoveOfferRider():
return offerRider(_that.clauseId);case MovePromiseFavour():
return promiseFavour();case MoveCallInFavour():
return callInFavour(_that.iouId);case MoveOfferMoney():
return offerMoney(_that.size);case MoveAskSupport():
return askSupport();case MoveLeave():
return leave();case MoveOutOfLine():
return outOfLine();case MoveThreaten():
return threaten();case MoveOfferToBury():
return offerToBury();case MoveFeedDirt():
return feedDirt(_that.targetId);case MovePayJournalist():
return payJournalist();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  appeal,TResult? Function()?  rapport,TResult? Function()?  probe,TResult? Function( String clauseId)?  cutClause,TResult? Function( String clauseId)?  addClause,TResult? Function( String clauseId)?  offerRider,TResult? Function()?  promiseFavour,TResult? Function( String iouId)?  callInFavour,TResult? Function( String size)?  offerMoney,TResult? Function()?  askSupport,TResult? Function()?  leave,TResult? Function()?  outOfLine,TResult? Function()?  threaten,TResult? Function()?  offerToBury,TResult? Function( String targetId)?  feedDirt,TResult? Function()?  payJournalist,}) {final _that = this;
switch (_that) {
case MoveAppeal() when appeal != null:
return appeal();case MoveRapport() when rapport != null:
return rapport();case MoveProbe() when probe != null:
return probe();case MoveCutClause() when cutClause != null:
return cutClause(_that.clauseId);case MoveAddClause() when addClause != null:
return addClause(_that.clauseId);case MoveOfferRider() when offerRider != null:
return offerRider(_that.clauseId);case MovePromiseFavour() when promiseFavour != null:
return promiseFavour();case MoveCallInFavour() when callInFavour != null:
return callInFavour(_that.iouId);case MoveOfferMoney() when offerMoney != null:
return offerMoney(_that.size);case MoveAskSupport() when askSupport != null:
return askSupport();case MoveLeave() when leave != null:
return leave();case MoveOutOfLine() when outOfLine != null:
return outOfLine();case MoveThreaten() when threaten != null:
return threaten();case MoveOfferToBury() when offerToBury != null:
return offerToBury();case MoveFeedDirt() when feedDirt != null:
return feedDirt(_that.targetId);case MovePayJournalist() when payJournalist != null:
return payJournalist();case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class MoveAppeal implements Move {
  const MoveAppeal({ String? $type}): $type = $type ?? 'appeal';
  factory MoveAppeal.fromJson(Map<String, dynamic> json) => _$MoveAppealFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$MoveAppealToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MoveAppeal);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Move.appeal()';
}


}




/// @nodoc
@JsonSerializable()

class MoveRapport implements Move {
  const MoveRapport({ String? $type}): $type = $type ?? 'rapport';
  factory MoveRapport.fromJson(Map<String, dynamic> json) => _$MoveRapportFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$MoveRapportToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MoveRapport);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Move.rapport()';
}


}




/// @nodoc
@JsonSerializable()

class MoveProbe implements Move {
  const MoveProbe({ String? $type}): $type = $type ?? 'probe';
  factory MoveProbe.fromJson(Map<String, dynamic> json) => _$MoveProbeFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$MoveProbeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MoveProbe);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Move.probe()';
}


}




/// @nodoc
@JsonSerializable()

class MoveCutClause implements Move {
  const MoveCutClause(this.clauseId, { String? $type}): $type = $type ?? 'cutClause';
  factory MoveCutClause.fromJson(Map<String, dynamic> json) => _$MoveCutClauseFromJson(json);

 final  String clauseId;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Move
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MoveCutClauseCopyWith<MoveCutClause> get copyWith => _$MoveCutClauseCopyWithImpl<MoveCutClause>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MoveCutClauseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MoveCutClause&&(identical(other.clauseId, clauseId) || other.clauseId == clauseId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clauseId);
}

@override
String toString() {
    return 'Move.cutClause(clauseId: $clauseId)';
}


}

/// @nodoc
abstract mixin class $MoveCutClauseCopyWith<$Res> implements $MoveCopyWith<$Res> {
  factory $MoveCutClauseCopyWith(MoveCutClause value, $Res Function(MoveCutClause) _then) = _$MoveCutClauseCopyWithImpl;
@useResult
$Res call({
 String clauseId
});




}
/// @nodoc
class _$MoveCutClauseCopyWithImpl<$Res>
    implements $MoveCutClauseCopyWith<$Res> {
  _$MoveCutClauseCopyWithImpl(this._self, this._then);

  final MoveCutClause _self;
  final $Res Function(MoveCutClause) _then;

/// Create a copy of Move
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? clauseId = null,}) {
  return _then(MoveCutClause(
null == clauseId ? _self.clauseId : clauseId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class MoveAddClause implements Move {
  const MoveAddClause(this.clauseId, { String? $type}): $type = $type ?? 'addClause';
  factory MoveAddClause.fromJson(Map<String, dynamic> json) => _$MoveAddClauseFromJson(json);

 final  String clauseId;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Move
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MoveAddClauseCopyWith<MoveAddClause> get copyWith => _$MoveAddClauseCopyWithImpl<MoveAddClause>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MoveAddClauseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MoveAddClause&&(identical(other.clauseId, clauseId) || other.clauseId == clauseId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clauseId);
}

@override
String toString() {
    return 'Move.addClause(clauseId: $clauseId)';
}


}

/// @nodoc
abstract mixin class $MoveAddClauseCopyWith<$Res> implements $MoveCopyWith<$Res> {
  factory $MoveAddClauseCopyWith(MoveAddClause value, $Res Function(MoveAddClause) _then) = _$MoveAddClauseCopyWithImpl;
@useResult
$Res call({
 String clauseId
});




}
/// @nodoc
class _$MoveAddClauseCopyWithImpl<$Res>
    implements $MoveAddClauseCopyWith<$Res> {
  _$MoveAddClauseCopyWithImpl(this._self, this._then);

  final MoveAddClause _self;
  final $Res Function(MoveAddClause) _then;

/// Create a copy of Move
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? clauseId = null,}) {
  return _then(MoveAddClause(
null == clauseId ? _self.clauseId : clauseId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class MoveOfferRider implements Move {
  const MoveOfferRider(this.clauseId, { String? $type}): $type = $type ?? 'offerRider';
  factory MoveOfferRider.fromJson(Map<String, dynamic> json) => _$MoveOfferRiderFromJson(json);

 final  String clauseId;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Move
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MoveOfferRiderCopyWith<MoveOfferRider> get copyWith => _$MoveOfferRiderCopyWithImpl<MoveOfferRider>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MoveOfferRiderToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MoveOfferRider&&(identical(other.clauseId, clauseId) || other.clauseId == clauseId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clauseId);
}

@override
String toString() {
    return 'Move.offerRider(clauseId: $clauseId)';
}


}

/// @nodoc
abstract mixin class $MoveOfferRiderCopyWith<$Res> implements $MoveCopyWith<$Res> {
  factory $MoveOfferRiderCopyWith(MoveOfferRider value, $Res Function(MoveOfferRider) _then) = _$MoveOfferRiderCopyWithImpl;
@useResult
$Res call({
 String clauseId
});




}
/// @nodoc
class _$MoveOfferRiderCopyWithImpl<$Res>
    implements $MoveOfferRiderCopyWith<$Res> {
  _$MoveOfferRiderCopyWithImpl(this._self, this._then);

  final MoveOfferRider _self;
  final $Res Function(MoveOfferRider) _then;

/// Create a copy of Move
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? clauseId = null,}) {
  return _then(MoveOfferRider(
null == clauseId ? _self.clauseId : clauseId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class MovePromiseFavour implements Move {
  const MovePromiseFavour({ String? $type}): $type = $type ?? 'promiseFavour';
  factory MovePromiseFavour.fromJson(Map<String, dynamic> json) => _$MovePromiseFavourFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$MovePromiseFavourToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MovePromiseFavour);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Move.promiseFavour()';
}


}




/// @nodoc
@JsonSerializable()

class MoveCallInFavour implements Move {
  const MoveCallInFavour(this.iouId, { String? $type}): $type = $type ?? 'callInFavour';
  factory MoveCallInFavour.fromJson(Map<String, dynamic> json) => _$MoveCallInFavourFromJson(json);

 final  String iouId;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Move
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MoveCallInFavourCopyWith<MoveCallInFavour> get copyWith => _$MoveCallInFavourCopyWithImpl<MoveCallInFavour>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MoveCallInFavourToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MoveCallInFavour&&(identical(other.iouId, iouId) || other.iouId == iouId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,iouId);
}

@override
String toString() {
    return 'Move.callInFavour(iouId: $iouId)';
}


}

/// @nodoc
abstract mixin class $MoveCallInFavourCopyWith<$Res> implements $MoveCopyWith<$Res> {
  factory $MoveCallInFavourCopyWith(MoveCallInFavour value, $Res Function(MoveCallInFavour) _then) = _$MoveCallInFavourCopyWithImpl;
@useResult
$Res call({
 String iouId
});




}
/// @nodoc
class _$MoveCallInFavourCopyWithImpl<$Res>
    implements $MoveCallInFavourCopyWith<$Res> {
  _$MoveCallInFavourCopyWithImpl(this._self, this._then);

  final MoveCallInFavour _self;
  final $Res Function(MoveCallInFavour) _then;

/// Create a copy of Move
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? iouId = null,}) {
  return _then(MoveCallInFavour(
null == iouId ? _self.iouId : iouId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class MoveOfferMoney implements Move {
  const MoveOfferMoney(this.size, { String? $type}): $type = $type ?? 'offerMoney';
  factory MoveOfferMoney.fromJson(Map<String, dynamic> json) => _$MoveOfferMoneyFromJson(json);

 final  String size;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Move
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MoveOfferMoneyCopyWith<MoveOfferMoney> get copyWith => _$MoveOfferMoneyCopyWithImpl<MoveOfferMoney>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MoveOfferMoneyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MoveOfferMoney&&(identical(other.size, size) || other.size == size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,size);
}

@override
String toString() {
    return 'Move.offerMoney(size: $size)';
}


}

/// @nodoc
abstract mixin class $MoveOfferMoneyCopyWith<$Res> implements $MoveCopyWith<$Res> {
  factory $MoveOfferMoneyCopyWith(MoveOfferMoney value, $Res Function(MoveOfferMoney) _then) = _$MoveOfferMoneyCopyWithImpl;
@useResult
$Res call({
 String size
});




}
/// @nodoc
class _$MoveOfferMoneyCopyWithImpl<$Res>
    implements $MoveOfferMoneyCopyWith<$Res> {
  _$MoveOfferMoneyCopyWithImpl(this._self, this._then);

  final MoveOfferMoney _self;
  final $Res Function(MoveOfferMoney) _then;

/// Create a copy of Move
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? size = null,}) {
  return _then(MoveOfferMoney(
null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class MoveAskSupport implements Move {
  const MoveAskSupport({ String? $type}): $type = $type ?? 'askSupport';
  factory MoveAskSupport.fromJson(Map<String, dynamic> json) => _$MoveAskSupportFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$MoveAskSupportToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MoveAskSupport);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Move.askSupport()';
}


}




/// @nodoc
@JsonSerializable()

class MoveLeave implements Move {
  const MoveLeave({ String? $type}): $type = $type ?? 'leave';
  factory MoveLeave.fromJson(Map<String, dynamic> json) => _$MoveLeaveFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$MoveLeaveToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MoveLeave);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Move.leave()';
}


}




/// @nodoc
@JsonSerializable()

class MoveOutOfLine implements Move {
  const MoveOutOfLine({ String? $type}): $type = $type ?? 'outOfLine';
  factory MoveOutOfLine.fromJson(Map<String, dynamic> json) => _$MoveOutOfLineFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$MoveOutOfLineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MoveOutOfLine);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Move.outOfLine()';
}


}




/// @nodoc
@JsonSerializable()

class MoveThreaten implements Move {
  const MoveThreaten({ String? $type}): $type = $type ?? 'threaten';
  factory MoveThreaten.fromJson(Map<String, dynamic> json) => _$MoveThreatenFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$MoveThreatenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MoveThreaten);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Move.threaten()';
}


}




/// @nodoc
@JsonSerializable()

class MoveOfferToBury implements Move {
  const MoveOfferToBury({ String? $type}): $type = $type ?? 'offerToBury';
  factory MoveOfferToBury.fromJson(Map<String, dynamic> json) => _$MoveOfferToBuryFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$MoveOfferToBuryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MoveOfferToBury);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Move.offerToBury()';
}


}




/// @nodoc
@JsonSerializable()

class MoveFeedDirt implements Move {
  const MoveFeedDirt(this.targetId, { String? $type}): $type = $type ?? 'feedDirt';
  factory MoveFeedDirt.fromJson(Map<String, dynamic> json) => _$MoveFeedDirtFromJson(json);

 final  String targetId;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of Move
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MoveFeedDirtCopyWith<MoveFeedDirt> get copyWith => _$MoveFeedDirtCopyWithImpl<MoveFeedDirt>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MoveFeedDirtToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MoveFeedDirt&&(identical(other.targetId, targetId) || other.targetId == targetId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,targetId);
}

@override
String toString() {
    return 'Move.feedDirt(targetId: $targetId)';
}


}

/// @nodoc
abstract mixin class $MoveFeedDirtCopyWith<$Res> implements $MoveCopyWith<$Res> {
  factory $MoveFeedDirtCopyWith(MoveFeedDirt value, $Res Function(MoveFeedDirt) _then) = _$MoveFeedDirtCopyWithImpl;
@useResult
$Res call({
 String targetId
});




}
/// @nodoc
class _$MoveFeedDirtCopyWithImpl<$Res>
    implements $MoveFeedDirtCopyWith<$Res> {
  _$MoveFeedDirtCopyWithImpl(this._self, this._then);

  final MoveFeedDirt _self;
  final $Res Function(MoveFeedDirt) _then;

/// Create a copy of Move
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? targetId = null,}) {
  return _then(MoveFeedDirt(
null == targetId ? _self.targetId : targetId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class MovePayJournalist implements Move {
  const MovePayJournalist({ String? $type}): $type = $type ?? 'payJournalist';
  factory MovePayJournalist.fromJson(Map<String, dynamic> json) => _$MovePayJournalistFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$MovePayJournalistToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MovePayJournalist);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Move.payJournalist()';
}


}




// dart format on
