// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
PlayerAction _$PlayerActionFromJson(
  Map<String, dynamic> json
) {
        switch (json['type']) {
                  case 'startWeek':
          return StartWeek.fromJson(
            json
          );
                case 'meet':
          return Meet.fromJson(
            json
          );
                case 'move':
          return MakeMove.fromJson(
            json
          );
                case 'fundraise':
          return Fundraise.fromJson(
            json
          );
                case 'goPublic':
          return GoPublic.fromJson(
            json
          );
                case 'dig':
          return Dig.fromJson(
            json
          );
                case 'leak':
          return Leak.fromJson(
            json
          );
                case 'draft':
          return Draft.fromJson(
            json
          );
                case 'chooseSite':
          return ChooseSite.fromJson(
            json
          );
                case 'chooseFunder':
          return ChooseFunder.fromJson(
            json
          );
                case 'dropClause':
          return DropClause.fromJson(
            json
          );
                case 'toVote':
          return ToVote.fromJson(
            json
          );
                case 'castVote':
          return CastVote.fromJson(
            json
          );
                case 'nextWeek':
          return NextWeek.fromJson(
            json
          );
                case 'holdElection':
          return HoldElection.fromJson(
            json
          );
                case 'promote':
          return Promote.fromJson(
            json
          );
                case 'debate':
          return DebateAnswer.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'type',
  'PlayerAction',
  'Invalid union type "${json['type']}"!'
);
        }
      
}

/// @nodoc
mixin _$PlayerAction {



  /// Serializes this PlayerAction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayerAction);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlayerAction()';
}


}

/// @nodoc
class $PlayerActionCopyWith<$Res>  {
$PlayerActionCopyWith(PlayerAction _, $Res Function(PlayerAction) __);
}


/// Adds pattern-matching-related methods to [PlayerAction].
extension PlayerActionPatterns on PlayerAction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartWeek value)?  startWeek,TResult Function( Meet value)?  meet,TResult Function( MakeMove value)?  move,TResult Function( Fundraise value)?  fundraise,TResult Function( GoPublic value)?  goPublic,TResult Function( Dig value)?  dig,TResult Function( Leak value)?  leak,TResult Function( Draft value)?  draft,TResult Function( ChooseSite value)?  chooseSite,TResult Function( ChooseFunder value)?  chooseFunder,TResult Function( DropClause value)?  dropClause,TResult Function( ToVote value)?  toVote,TResult Function( CastVote value)?  castVote,TResult Function( NextWeek value)?  nextWeek,TResult Function( HoldElection value)?  holdElection,TResult Function( Promote value)?  promote,TResult Function( DebateAnswer value)?  debate,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartWeek() when startWeek != null:
return startWeek(_that);case Meet() when meet != null:
return meet(_that);case MakeMove() when move != null:
return move(_that);case Fundraise() when fundraise != null:
return fundraise(_that);case GoPublic() when goPublic != null:
return goPublic(_that);case Dig() when dig != null:
return dig(_that);case Leak() when leak != null:
return leak(_that);case Draft() when draft != null:
return draft(_that);case ChooseSite() when chooseSite != null:
return chooseSite(_that);case ChooseFunder() when chooseFunder != null:
return chooseFunder(_that);case DropClause() when dropClause != null:
return dropClause(_that);case ToVote() when toVote != null:
return toVote(_that);case CastVote() when castVote != null:
return castVote(_that);case NextWeek() when nextWeek != null:
return nextWeek(_that);case HoldElection() when holdElection != null:
return holdElection(_that);case Promote() when promote != null:
return promote(_that);case DebateAnswer() when debate != null:
return debate(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartWeek value)  startWeek,required TResult Function( Meet value)  meet,required TResult Function( MakeMove value)  move,required TResult Function( Fundraise value)  fundraise,required TResult Function( GoPublic value)  goPublic,required TResult Function( Dig value)  dig,required TResult Function( Leak value)  leak,required TResult Function( Draft value)  draft,required TResult Function( ChooseSite value)  chooseSite,required TResult Function( ChooseFunder value)  chooseFunder,required TResult Function( DropClause value)  dropClause,required TResult Function( ToVote value)  toVote,required TResult Function( CastVote value)  castVote,required TResult Function( NextWeek value)  nextWeek,required TResult Function( HoldElection value)  holdElection,required TResult Function( Promote value)  promote,required TResult Function( DebateAnswer value)  debate,}){
final _that = this;
switch (_that) {
case StartWeek():
return startWeek(_that);case Meet():
return meet(_that);case MakeMove():
return move(_that);case Fundraise():
return fundraise(_that);case GoPublic():
return goPublic(_that);case Dig():
return dig(_that);case Leak():
return leak(_that);case Draft():
return draft(_that);case ChooseSite():
return chooseSite(_that);case ChooseFunder():
return chooseFunder(_that);case DropClause():
return dropClause(_that);case ToVote():
return toVote(_that);case CastVote():
return castVote(_that);case NextWeek():
return nextWeek(_that);case HoldElection():
return holdElection(_that);case Promote():
return promote(_that);case DebateAnswer():
return debate(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartWeek value)?  startWeek,TResult? Function( Meet value)?  meet,TResult? Function( MakeMove value)?  move,TResult? Function( Fundraise value)?  fundraise,TResult? Function( GoPublic value)?  goPublic,TResult? Function( Dig value)?  dig,TResult? Function( Leak value)?  leak,TResult? Function( Draft value)?  draft,TResult? Function( ChooseSite value)?  chooseSite,TResult? Function( ChooseFunder value)?  chooseFunder,TResult? Function( DropClause value)?  dropClause,TResult? Function( ToVote value)?  toVote,TResult? Function( CastVote value)?  castVote,TResult? Function( NextWeek value)?  nextWeek,TResult? Function( HoldElection value)?  holdElection,TResult? Function( Promote value)?  promote,TResult? Function( DebateAnswer value)?  debate,}){
final _that = this;
switch (_that) {
case StartWeek() when startWeek != null:
return startWeek(_that);case Meet() when meet != null:
return meet(_that);case MakeMove() when move != null:
return move(_that);case Fundraise() when fundraise != null:
return fundraise(_that);case GoPublic() when goPublic != null:
return goPublic(_that);case Dig() when dig != null:
return dig(_that);case Leak() when leak != null:
return leak(_that);case Draft() when draft != null:
return draft(_that);case ChooseSite() when chooseSite != null:
return chooseSite(_that);case ChooseFunder() when chooseFunder != null:
return chooseFunder(_that);case DropClause() when dropClause != null:
return dropClause(_that);case ToVote() when toVote != null:
return toVote(_that);case CastVote() when castVote != null:
return castVote(_that);case NextWeek() when nextWeek != null:
return nextWeek(_that);case HoldElection() when holdElection != null:
return holdElection(_that);case Promote() when promote != null:
return promote(_that);case DebateAnswer() when debate != null:
return debate(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  startWeek,TResult Function( String characterId)?  meet,TResult Function( Move move)?  move,TResult Function( String donorId)?  fundraise,TResult Function( String campaignId)?  goPublic,TResult Function( String characterId,  int spend)?  dig,TResult Function( String characterId)?  leak,TResult Function( List<String> clauseIds)?  draft,TResult Function( String placeId)?  chooseSite,TResult Function( String? funderId)?  chooseFunder,TResult Function( String clauseId)?  dropClause,TResult Function()?  toVote,TResult Function( bool yes)?  castVote,TResult Function()?  nextWeek,TResult Function()?  holdElection,TResult Function()?  promote,TResult Function( DebateMove move)?  debate,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartWeek() when startWeek != null:
return startWeek();case Meet() when meet != null:
return meet(_that.characterId);case MakeMove() when move != null:
return move(_that.move);case Fundraise() when fundraise != null:
return fundraise(_that.donorId);case GoPublic() when goPublic != null:
return goPublic(_that.campaignId);case Dig() when dig != null:
return dig(_that.characterId,_that.spend);case Leak() when leak != null:
return leak(_that.characterId);case Draft() when draft != null:
return draft(_that.clauseIds);case ChooseSite() when chooseSite != null:
return chooseSite(_that.placeId);case ChooseFunder() when chooseFunder != null:
return chooseFunder(_that.funderId);case DropClause() when dropClause != null:
return dropClause(_that.clauseId);case ToVote() when toVote != null:
return toVote();case CastVote() when castVote != null:
return castVote(_that.yes);case NextWeek() when nextWeek != null:
return nextWeek();case HoldElection() when holdElection != null:
return holdElection();case Promote() when promote != null:
return promote();case DebateAnswer() when debate != null:
return debate(_that.move);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  startWeek,required TResult Function( String characterId)  meet,required TResult Function( Move move)  move,required TResult Function( String donorId)  fundraise,required TResult Function( String campaignId)  goPublic,required TResult Function( String characterId,  int spend)  dig,required TResult Function( String characterId)  leak,required TResult Function( List<String> clauseIds)  draft,required TResult Function( String placeId)  chooseSite,required TResult Function( String? funderId)  chooseFunder,required TResult Function( String clauseId)  dropClause,required TResult Function()  toVote,required TResult Function( bool yes)  castVote,required TResult Function()  nextWeek,required TResult Function()  holdElection,required TResult Function()  promote,required TResult Function( DebateMove move)  debate,}) {final _that = this;
switch (_that) {
case StartWeek():
return startWeek();case Meet():
return meet(_that.characterId);case MakeMove():
return move(_that.move);case Fundraise():
return fundraise(_that.donorId);case GoPublic():
return goPublic(_that.campaignId);case Dig():
return dig(_that.characterId,_that.spend);case Leak():
return leak(_that.characterId);case Draft():
return draft(_that.clauseIds);case ChooseSite():
return chooseSite(_that.placeId);case ChooseFunder():
return chooseFunder(_that.funderId);case DropClause():
return dropClause(_that.clauseId);case ToVote():
return toVote();case CastVote():
return castVote(_that.yes);case NextWeek():
return nextWeek();case HoldElection():
return holdElection();case Promote():
return promote();case DebateAnswer():
return debate(_that.move);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  startWeek,TResult? Function( String characterId)?  meet,TResult? Function( Move move)?  move,TResult? Function( String donorId)?  fundraise,TResult? Function( String campaignId)?  goPublic,TResult? Function( String characterId,  int spend)?  dig,TResult? Function( String characterId)?  leak,TResult? Function( List<String> clauseIds)?  draft,TResult? Function( String placeId)?  chooseSite,TResult? Function( String? funderId)?  chooseFunder,TResult? Function( String clauseId)?  dropClause,TResult? Function()?  toVote,TResult? Function( bool yes)?  castVote,TResult? Function()?  nextWeek,TResult? Function()?  holdElection,TResult? Function()?  promote,TResult? Function( DebateMove move)?  debate,}) {final _that = this;
switch (_that) {
case StartWeek() when startWeek != null:
return startWeek();case Meet() when meet != null:
return meet(_that.characterId);case MakeMove() when move != null:
return move(_that.move);case Fundraise() when fundraise != null:
return fundraise(_that.donorId);case GoPublic() when goPublic != null:
return goPublic(_that.campaignId);case Dig() when dig != null:
return dig(_that.characterId,_that.spend);case Leak() when leak != null:
return leak(_that.characterId);case Draft() when draft != null:
return draft(_that.clauseIds);case ChooseSite() when chooseSite != null:
return chooseSite(_that.placeId);case ChooseFunder() when chooseFunder != null:
return chooseFunder(_that.funderId);case DropClause() when dropClause != null:
return dropClause(_that.clauseId);case ToVote() when toVote != null:
return toVote();case CastVote() when castVote != null:
return castVote(_that.yes);case NextWeek() when nextWeek != null:
return nextWeek();case HoldElection() when holdElection != null:
return holdElection();case Promote() when promote != null:
return promote();case DebateAnswer() when debate != null:
return debate(_that.move);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class StartWeek implements PlayerAction {
  const StartWeek({ String? $type}): $type = $type ?? 'startWeek';
  factory StartWeek.fromJson(Map<String, dynamic> json) => _$StartWeekFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$StartWeekToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StartWeek);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlayerAction.startWeek()';
}


}




/// @nodoc
@JsonSerializable()

class Meet implements PlayerAction {
  const Meet(this.characterId, { String? $type}): $type = $type ?? 'meet';
  factory Meet.fromJson(Map<String, dynamic> json) => _$MeetFromJson(json);

 final  String characterId;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeetCopyWith<Meet> get copyWith => _$MeetCopyWithImpl<Meet>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Meet&&(identical(other.characterId, characterId) || other.characterId == characterId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,characterId);
}

@override
String toString() {
    return 'PlayerAction.meet(characterId: $characterId)';
}


}

/// @nodoc
abstract mixin class $MeetCopyWith<$Res> implements $PlayerActionCopyWith<$Res> {
  factory $MeetCopyWith(Meet value, $Res Function(Meet) _then) = _$MeetCopyWithImpl;
@useResult
$Res call({
 String characterId
});




}
/// @nodoc
class _$MeetCopyWithImpl<$Res>
    implements $MeetCopyWith<$Res> {
  _$MeetCopyWithImpl(this._self, this._then);

  final Meet _self;
  final $Res Function(Meet) _then;

/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? characterId = null,}) {
  return _then(Meet(
null == characterId ? _self.characterId : characterId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class MakeMove implements PlayerAction {
  const MakeMove(this.move, { String? $type}): $type = $type ?? 'move';
  factory MakeMove.fromJson(Map<String, dynamic> json) => _$MakeMoveFromJson(json);

 final  Move move;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MakeMoveCopyWith<MakeMove> get copyWith => _$MakeMoveCopyWithImpl<MakeMove>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MakeMoveToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MakeMove&&(identical(other.move, move) || other.move == move));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,move);
}

@override
String toString() {
    return 'PlayerAction.move(move: $move)';
}


}

/// @nodoc
abstract mixin class $MakeMoveCopyWith<$Res> implements $PlayerActionCopyWith<$Res> {
  factory $MakeMoveCopyWith(MakeMove value, $Res Function(MakeMove) _then) = _$MakeMoveCopyWithImpl;
@useResult
$Res call({
 Move move
});


$MoveCopyWith<$Res> get move;

}
/// @nodoc
class _$MakeMoveCopyWithImpl<$Res>
    implements $MakeMoveCopyWith<$Res> {
  _$MakeMoveCopyWithImpl(this._self, this._then);

  final MakeMove _self;
  final $Res Function(MakeMove) _then;

/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? move = null,}) {
  return _then(MakeMove(
null == move ? _self.move : move // ignore: cast_nullable_to_non_nullable
as Move,
  ));
}

/// Create a copy of PlayerAction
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
@JsonSerializable()

class Fundraise implements PlayerAction {
  const Fundraise(this.donorId, { String? $type}): $type = $type ?? 'fundraise';
  factory Fundraise.fromJson(Map<String, dynamic> json) => _$FundraiseFromJson(json);

 final  String donorId;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FundraiseCopyWith<Fundraise> get copyWith => _$FundraiseCopyWithImpl<Fundraise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FundraiseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Fundraise&&(identical(other.donorId, donorId) || other.donorId == donorId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,donorId);
}

@override
String toString() {
    return 'PlayerAction.fundraise(donorId: $donorId)';
}


}

/// @nodoc
abstract mixin class $FundraiseCopyWith<$Res> implements $PlayerActionCopyWith<$Res> {
  factory $FundraiseCopyWith(Fundraise value, $Res Function(Fundraise) _then) = _$FundraiseCopyWithImpl;
@useResult
$Res call({
 String donorId
});




}
/// @nodoc
class _$FundraiseCopyWithImpl<$Res>
    implements $FundraiseCopyWith<$Res> {
  _$FundraiseCopyWithImpl(this._self, this._then);

  final Fundraise _self;
  final $Res Function(Fundraise) _then;

/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? donorId = null,}) {
  return _then(Fundraise(
null == donorId ? _self.donorId : donorId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class GoPublic implements PlayerAction {
  const GoPublic(this.campaignId, { String? $type}): $type = $type ?? 'goPublic';
  factory GoPublic.fromJson(Map<String, dynamic> json) => _$GoPublicFromJson(json);

 final  String campaignId;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoPublicCopyWith<GoPublic> get copyWith => _$GoPublicCopyWithImpl<GoPublic>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoPublicToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GoPublic&&(identical(other.campaignId, campaignId) || other.campaignId == campaignId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,campaignId);
}

@override
String toString() {
    return 'PlayerAction.goPublic(campaignId: $campaignId)';
}


}

/// @nodoc
abstract mixin class $GoPublicCopyWith<$Res> implements $PlayerActionCopyWith<$Res> {
  factory $GoPublicCopyWith(GoPublic value, $Res Function(GoPublic) _then) = _$GoPublicCopyWithImpl;
@useResult
$Res call({
 String campaignId
});




}
/// @nodoc
class _$GoPublicCopyWithImpl<$Res>
    implements $GoPublicCopyWith<$Res> {
  _$GoPublicCopyWithImpl(this._self, this._then);

  final GoPublic _self;
  final $Res Function(GoPublic) _then;

/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? campaignId = null,}) {
  return _then(GoPublic(
null == campaignId ? _self.campaignId : campaignId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class Dig implements PlayerAction {
  const Dig(this.characterId, this.spend, { String? $type}): $type = $type ?? 'dig';
  factory Dig.fromJson(Map<String, dynamic> json) => _$DigFromJson(json);

 final  String characterId;
 final  int spend;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DigCopyWith<Dig> get copyWith => _$DigCopyWithImpl<Dig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Dig&&(identical(other.characterId, characterId) || other.characterId == characterId)&&(identical(other.spend, spend) || other.spend == spend));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,characterId,spend);
}

@override
String toString() {
    return 'PlayerAction.dig(characterId: $characterId, spend: $spend)';
}


}

/// @nodoc
abstract mixin class $DigCopyWith<$Res> implements $PlayerActionCopyWith<$Res> {
  factory $DigCopyWith(Dig value, $Res Function(Dig) _then) = _$DigCopyWithImpl;
@useResult
$Res call({
 String characterId, int spend
});




}
/// @nodoc
class _$DigCopyWithImpl<$Res>
    implements $DigCopyWith<$Res> {
  _$DigCopyWithImpl(this._self, this._then);

  final Dig _self;
  final $Res Function(Dig) _then;

/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? characterId = null,Object? spend = null,}) {
  return _then(Dig(
null == characterId ? _self.characterId : characterId // ignore: cast_nullable_to_non_nullable
as String,null == spend ? _self.spend : spend // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class Leak implements PlayerAction {
  const Leak(this.characterId, { String? $type}): $type = $type ?? 'leak';
  factory Leak.fromJson(Map<String, dynamic> json) => _$LeakFromJson(json);

 final  String characterId;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeakCopyWith<Leak> get copyWith => _$LeakCopyWithImpl<Leak>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeakToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Leak&&(identical(other.characterId, characterId) || other.characterId == characterId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,characterId);
}

@override
String toString() {
    return 'PlayerAction.leak(characterId: $characterId)';
}


}

/// @nodoc
abstract mixin class $LeakCopyWith<$Res> implements $PlayerActionCopyWith<$Res> {
  factory $LeakCopyWith(Leak value, $Res Function(Leak) _then) = _$LeakCopyWithImpl;
@useResult
$Res call({
 String characterId
});




}
/// @nodoc
class _$LeakCopyWithImpl<$Res>
    implements $LeakCopyWith<$Res> {
  _$LeakCopyWithImpl(this._self, this._then);

  final Leak _self;
  final $Res Function(Leak) _then;

/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? characterId = null,}) {
  return _then(Leak(
null == characterId ? _self.characterId : characterId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class Draft implements PlayerAction {
  const Draft( List<String> clauseIds, { String? $type}): _clauseIds = clauseIds,$type = $type ?? 'draft';
  factory Draft.fromJson(Map<String, dynamic> json) => _$DraftFromJson(json);

 final  List<String> _clauseIds;
 List<String> get clauseIds {
  if (_clauseIds is EqualUnmodifiableListView) return _clauseIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clauseIds);
}


@JsonKey(name: 'type')
final String $type;


/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DraftCopyWith<Draft> get copyWith => _$DraftCopyWithImpl<Draft>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DraftToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Draft&&const DeepCollectionEquality().equals(other.clauseIds, _clauseIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_clauseIds));
}

@override
String toString() {
    return 'PlayerAction.draft(clauseIds: $clauseIds)';
}


}

/// @nodoc
abstract mixin class $DraftCopyWith<$Res> implements $PlayerActionCopyWith<$Res> {
  factory $DraftCopyWith(Draft value, $Res Function(Draft) _then) = _$DraftCopyWithImpl;
@useResult
$Res call({
 List<String> clauseIds
});




}
/// @nodoc
class _$DraftCopyWithImpl<$Res>
    implements $DraftCopyWith<$Res> {
  _$DraftCopyWithImpl(this._self, this._then);

  final Draft _self;
  final $Res Function(Draft) _then;

/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? clauseIds = null,}) {
  return _then(Draft(
null == clauseIds ? _self._clauseIds : clauseIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ChooseSite implements PlayerAction {
  const ChooseSite(this.placeId, { String? $type}): $type = $type ?? 'chooseSite';
  factory ChooseSite.fromJson(Map<String, dynamic> json) => _$ChooseSiteFromJson(json);

 final  String placeId;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChooseSiteCopyWith<ChooseSite> get copyWith => _$ChooseSiteCopyWithImpl<ChooseSite>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChooseSiteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChooseSite&&(identical(other.placeId, placeId) || other.placeId == placeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,placeId);
}

@override
String toString() {
    return 'PlayerAction.chooseSite(placeId: $placeId)';
}


}

/// @nodoc
abstract mixin class $ChooseSiteCopyWith<$Res> implements $PlayerActionCopyWith<$Res> {
  factory $ChooseSiteCopyWith(ChooseSite value, $Res Function(ChooseSite) _then) = _$ChooseSiteCopyWithImpl;
@useResult
$Res call({
 String placeId
});




}
/// @nodoc
class _$ChooseSiteCopyWithImpl<$Res>
    implements $ChooseSiteCopyWith<$Res> {
  _$ChooseSiteCopyWithImpl(this._self, this._then);

  final ChooseSite _self;
  final $Res Function(ChooseSite) _then;

/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? placeId = null,}) {
  return _then(ChooseSite(
null == placeId ? _self.placeId : placeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ChooseFunder implements PlayerAction {
  const ChooseFunder(this.funderId, { String? $type}): $type = $type ?? 'chooseFunder';
  factory ChooseFunder.fromJson(Map<String, dynamic> json) => _$ChooseFunderFromJson(json);

 final  String? funderId;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChooseFunderCopyWith<ChooseFunder> get copyWith => _$ChooseFunderCopyWithImpl<ChooseFunder>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChooseFunderToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChooseFunder&&(identical(other.funderId, funderId) || other.funderId == funderId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,funderId);
}

@override
String toString() {
    return 'PlayerAction.chooseFunder(funderId: $funderId)';
}


}

/// @nodoc
abstract mixin class $ChooseFunderCopyWith<$Res> implements $PlayerActionCopyWith<$Res> {
  factory $ChooseFunderCopyWith(ChooseFunder value, $Res Function(ChooseFunder) _then) = _$ChooseFunderCopyWithImpl;
@useResult
$Res call({
 String? funderId
});




}
/// @nodoc
class _$ChooseFunderCopyWithImpl<$Res>
    implements $ChooseFunderCopyWith<$Res> {
  _$ChooseFunderCopyWithImpl(this._self, this._then);

  final ChooseFunder _self;
  final $Res Function(ChooseFunder) _then;

/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? funderId = freezed,}) {
  return _then(ChooseFunder(
freezed == funderId ? _self.funderId : funderId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class DropClause implements PlayerAction {
  const DropClause(this.clauseId, { String? $type}): $type = $type ?? 'dropClause';
  factory DropClause.fromJson(Map<String, dynamic> json) => _$DropClauseFromJson(json);

 final  String clauseId;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DropClauseCopyWith<DropClause> get copyWith => _$DropClauseCopyWithImpl<DropClause>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DropClauseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DropClause&&(identical(other.clauseId, clauseId) || other.clauseId == clauseId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clauseId);
}

@override
String toString() {
    return 'PlayerAction.dropClause(clauseId: $clauseId)';
}


}

/// @nodoc
abstract mixin class $DropClauseCopyWith<$Res> implements $PlayerActionCopyWith<$Res> {
  factory $DropClauseCopyWith(DropClause value, $Res Function(DropClause) _then) = _$DropClauseCopyWithImpl;
@useResult
$Res call({
 String clauseId
});




}
/// @nodoc
class _$DropClauseCopyWithImpl<$Res>
    implements $DropClauseCopyWith<$Res> {
  _$DropClauseCopyWithImpl(this._self, this._then);

  final DropClause _self;
  final $Res Function(DropClause) _then;

/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? clauseId = null,}) {
  return _then(DropClause(
null == clauseId ? _self.clauseId : clauseId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ToVote implements PlayerAction {
  const ToVote({ String? $type}): $type = $type ?? 'toVote';
  factory ToVote.fromJson(Map<String, dynamic> json) => _$ToVoteFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$ToVoteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ToVote);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlayerAction.toVote()';
}


}




/// @nodoc
@JsonSerializable()

class CastVote implements PlayerAction {
  const CastVote(this.yes, { String? $type}): $type = $type ?? 'castVote';
  factory CastVote.fromJson(Map<String, dynamic> json) => _$CastVoteFromJson(json);

 final  bool yes;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CastVoteCopyWith<CastVote> get copyWith => _$CastVoteCopyWithImpl<CastVote>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CastVoteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CastVote&&(identical(other.yes, yes) || other.yes == yes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,yes);
}

@override
String toString() {
    return 'PlayerAction.castVote(yes: $yes)';
}


}

/// @nodoc
abstract mixin class $CastVoteCopyWith<$Res> implements $PlayerActionCopyWith<$Res> {
  factory $CastVoteCopyWith(CastVote value, $Res Function(CastVote) _then) = _$CastVoteCopyWithImpl;
@useResult
$Res call({
 bool yes
});




}
/// @nodoc
class _$CastVoteCopyWithImpl<$Res>
    implements $CastVoteCopyWith<$Res> {
  _$CastVoteCopyWithImpl(this._self, this._then);

  final CastVote _self;
  final $Res Function(CastVote) _then;

/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? yes = null,}) {
  return _then(CastVote(
null == yes ? _self.yes : yes // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
@JsonSerializable()

class NextWeek implements PlayerAction {
  const NextWeek({ String? $type}): $type = $type ?? 'nextWeek';
  factory NextWeek.fromJson(Map<String, dynamic> json) => _$NextWeekFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$NextWeekToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NextWeek);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlayerAction.nextWeek()';
}


}




/// @nodoc
@JsonSerializable()

class HoldElection implements PlayerAction {
  const HoldElection({ String? $type}): $type = $type ?? 'holdElection';
  factory HoldElection.fromJson(Map<String, dynamic> json) => _$HoldElectionFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$HoldElectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HoldElection);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlayerAction.holdElection()';
}


}




/// @nodoc
@JsonSerializable()

class Promote implements PlayerAction {
  const Promote({ String? $type}): $type = $type ?? 'promote';
  factory Promote.fromJson(Map<String, dynamic> json) => _$PromoteFromJson(json);



@JsonKey(name: 'type')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$PromoteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Promote);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlayerAction.promote()';
}


}




/// @nodoc
@JsonSerializable()

class DebateAnswer implements PlayerAction {
  const DebateAnswer(this.move, { String? $type}): $type = $type ?? 'debate';
  factory DebateAnswer.fromJson(Map<String, dynamic> json) => _$DebateAnswerFromJson(json);

 final  DebateMove move;

@JsonKey(name: 'type')
final String $type;


/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebateAnswerCopyWith<DebateAnswer> get copyWith => _$DebateAnswerCopyWithImpl<DebateAnswer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DebateAnswerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DebateAnswer&&(identical(other.move, move) || other.move == move));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,move);
}

@override
String toString() {
    return 'PlayerAction.debate(move: $move)';
}


}

/// @nodoc
abstract mixin class $DebateAnswerCopyWith<$Res> implements $PlayerActionCopyWith<$Res> {
  factory $DebateAnswerCopyWith(DebateAnswer value, $Res Function(DebateAnswer) _then) = _$DebateAnswerCopyWithImpl;
@useResult
$Res call({
 DebateMove move
});




}
/// @nodoc
class _$DebateAnswerCopyWithImpl<$Res>
    implements $DebateAnswerCopyWith<$Res> {
  _$DebateAnswerCopyWithImpl(this._self, this._then);

  final DebateAnswer _self;
  final $Res Function(DebateAnswer) _then;

/// Create a copy of PlayerAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? move = null,}) {
  return _then(DebateAnswer(
null == move ? _self.move : move // ignore: cast_nullable_to_non_nullable
as DebateMove,
  ));
}


}

// dart format on
