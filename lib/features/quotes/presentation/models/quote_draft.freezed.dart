// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quote_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TurnDraft {

 int get key; String get words; String get speaker; String get verb; String get saidTo;
/// Create a copy of TurnDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TurnDraftCopyWith<TurnDraft> get copyWith => _$TurnDraftCopyWithImpl<TurnDraft>(this as TurnDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TurnDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TurnDraft&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.words, _this.words) || other.words == _this.words)&&(identical(other.speaker, _this.speaker) || other.speaker == _this.speaker)&&(identical(other.verb, _this.verb) || other.verb == _this.verb)&&(identical(other.saidTo, _this.saidTo) || other.saidTo == _this.saidTo));
}


@override
int get hashCode {
  final _this = this as TurnDraft;
  return Object.hash(runtimeType,_this.key,_this.words,_this.speaker,_this.verb,_this.saidTo);
}

@override
String toString() {
  final _this = this as TurnDraft;
  return 'TurnDraft(key: ${_this.key}, words: ${_this.words}, speaker: ${_this.speaker}, verb: ${_this.verb}, saidTo: ${_this.saidTo})';
}


}

/// @nodoc
abstract mixin class $TurnDraftCopyWith<$Res>  {
  factory $TurnDraftCopyWith(TurnDraft value, $Res Function(TurnDraft) _then) = _$TurnDraftCopyWithImpl;
@useResult
$Res call({
 int key, String words, String speaker, String verb, String saidTo
});




}
/// @nodoc
class _$TurnDraftCopyWithImpl<$Res>
    implements $TurnDraftCopyWith<$Res> {
  _$TurnDraftCopyWithImpl(this._self, this._then);

  final TurnDraft _self;
  final $Res Function(TurnDraft) _then;

/// Create a copy of TurnDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? words = null,Object? speaker = null,Object? verb = null,Object? saidTo = null,}) {
  return _then(TurnDraft(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as int,words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as String,speaker: null == speaker ? _self.speaker : speaker // ignore: cast_nullable_to_non_nullable
as String,verb: null == verb ? _self.verb : verb // ignore: cast_nullable_to_non_nullable
as String,saidTo: null == saidTo ? _self.saidTo : saidTo // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TurnDraft].
extension TurnDraftPatterns on TurnDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TurnDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TurnDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TurnDraft value)  $default,){
final _that = this;
switch (_that) {
case _TurnDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TurnDraft value)?  $default,){
final _that = this;
switch (_that) {
case _TurnDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int key,  String words,  String speaker,  String verb,  String saidTo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TurnDraft() when $default != null:
return $default(_that.key,_that.words,_that.speaker,_that.verb,_that.saidTo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int key,  String words,  String speaker,  String verb,  String saidTo)  $default,) {final _that = this;
switch (_that) {
case _TurnDraft():
return $default(_that.key,_that.words,_that.speaker,_that.verb,_that.saidTo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int key,  String words,  String speaker,  String verb,  String saidTo)?  $default,) {final _that = this;
switch (_that) {
case _TurnDraft() when $default != null:
return $default(_that.key,_that.words,_that.speaker,_that.verb,_that.saidTo);case _:
  return null;

}
}

}

/// @nodoc


class _TurnDraft extends TurnDraft {
  const _TurnDraft({required this.key, this.words = '', this.speaker = '', this.verb = '', this.saidTo = ''}): super._();
  

@override final  int key;
@override@JsonKey() final  String words;
@override@JsonKey() final  String speaker;
@override@JsonKey() final  String verb;
@override@JsonKey() final  String saidTo;

/// Create a copy of TurnDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TurnDraftCopyWith<_TurnDraft> get copyWith => __$TurnDraftCopyWithImpl<_TurnDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TurnDraft&&(identical(other.key, key) || other.key == key)&&(identical(other.words, words) || other.words == words)&&(identical(other.speaker, speaker) || other.speaker == speaker)&&(identical(other.verb, verb) || other.verb == verb)&&(identical(other.saidTo, saidTo) || other.saidTo == saidTo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key,words,speaker,verb,saidTo);
}

@override
String toString() {
    return 'TurnDraft(key: $key, words: $words, speaker: $speaker, verb: $verb, saidTo: $saidTo)';
}


}

/// @nodoc
abstract mixin class _$TurnDraftCopyWith<$Res> implements $TurnDraftCopyWith<$Res> {
  factory _$TurnDraftCopyWith(_TurnDraft value, $Res Function(_TurnDraft) _then) = __$TurnDraftCopyWithImpl;
@override @useResult
$Res call({
 int key, String words, String speaker, String verb, String saidTo
});




}
/// @nodoc
class __$TurnDraftCopyWithImpl<$Res>
    implements _$TurnDraftCopyWith<$Res> {
  __$TurnDraftCopyWithImpl(this._self, this._then);

  final _TurnDraft _self;
  final $Res Function(_TurnDraft) _then;

/// Create a copy of TurnDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? words = null,Object? speaker = null,Object? verb = null,Object? saidTo = null,}) {
  return _then(_TurnDraft(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as int,words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as String,speaker: null == speaker ? _self.speaker : speaker // ignore: cast_nullable_to_non_nullable
as String,verb: null == verb ? _self.verb : verb // ignore: cast_nullable_to_non_nullable
as String,saidTo: null == saidTo ? _self.saidTo : saidTo // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$QuoteDraft {

 CalendarDate get saidOn; List<TurnDraft> get turns; String get situation; String get place; bool get isPrivate; List<TagName> get tags;
/// Create a copy of QuoteDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuoteDraftCopyWith<QuoteDraft> get copyWith => _$QuoteDraftCopyWithImpl<QuoteDraft>(this as QuoteDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as QuoteDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuoteDraft&&(identical(other.saidOn, _this.saidOn) || other.saidOn == _this.saidOn)&&const DeepCollectionEquality().equals(other.turns, _this.turns)&&(identical(other.situation, _this.situation) || other.situation == _this.situation)&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.isPrivate, _this.isPrivate) || other.isPrivate == _this.isPrivate)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}


@override
int get hashCode {
  final _this = this as QuoteDraft;
  return Object.hash(runtimeType,_this.saidOn,const DeepCollectionEquality().hash(_this.turns),_this.situation,_this.place,_this.isPrivate,const DeepCollectionEquality().hash(_this.tags));
}

@override
String toString() {
  final _this = this as QuoteDraft;
  return 'QuoteDraft(saidOn: ${_this.saidOn}, turns: ${_this.turns}, situation: ${_this.situation}, place: ${_this.place}, isPrivate: ${_this.isPrivate}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $QuoteDraftCopyWith<$Res>  {
  factory $QuoteDraftCopyWith(QuoteDraft value, $Res Function(QuoteDraft) _then) = _$QuoteDraftCopyWithImpl;
@useResult
$Res call({
 CalendarDate saidOn, List<TurnDraft> turns, String situation, String place, bool isPrivate, List<TagName> tags
});




}
/// @nodoc
class _$QuoteDraftCopyWithImpl<$Res>
    implements $QuoteDraftCopyWith<$Res> {
  _$QuoteDraftCopyWithImpl(this._self, this._then);

  final QuoteDraft _self;
  final $Res Function(QuoteDraft) _then;

/// Create a copy of QuoteDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? saidOn = null,Object? turns = null,Object? situation = null,Object? place = null,Object? isPrivate = null,Object? tags = null,}) {
  return _then(QuoteDraft(
saidOn: null == saidOn ? _self.saidOn : saidOn // ignore: cast_nullable_to_non_nullable
as CalendarDate,turns: null == turns ? _self.turns : turns // ignore: cast_nullable_to_non_nullable
as List<TurnDraft>,situation: null == situation ? _self.situation : situation // ignore: cast_nullable_to_non_nullable
as String,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,isPrivate: null == isPrivate ? _self.isPrivate : isPrivate // ignore: cast_nullable_to_non_nullable
as bool,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagName>,
  ));
}

}


/// Adds pattern-matching-related methods to [QuoteDraft].
extension QuoteDraftPatterns on QuoteDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuoteDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuoteDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuoteDraft value)  $default,){
final _that = this;
switch (_that) {
case _QuoteDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuoteDraft value)?  $default,){
final _that = this;
switch (_that) {
case _QuoteDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CalendarDate saidOn,  List<TurnDraft> turns,  String situation,  String place,  bool isPrivate,  List<TagName> tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuoteDraft() when $default != null:
return $default(_that.saidOn,_that.turns,_that.situation,_that.place,_that.isPrivate,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CalendarDate saidOn,  List<TurnDraft> turns,  String situation,  String place,  bool isPrivate,  List<TagName> tags)  $default,) {final _that = this;
switch (_that) {
case _QuoteDraft():
return $default(_that.saidOn,_that.turns,_that.situation,_that.place,_that.isPrivate,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CalendarDate saidOn,  List<TurnDraft> turns,  String situation,  String place,  bool isPrivate,  List<TagName> tags)?  $default,) {final _that = this;
switch (_that) {
case _QuoteDraft() when $default != null:
return $default(_that.saidOn,_that.turns,_that.situation,_that.place,_that.isPrivate,_that.tags);case _:
  return null;

}
}

}

/// @nodoc


class _QuoteDraft extends QuoteDraft {
  const _QuoteDraft({required this.saidOn,  List<TurnDraft> turns = const [TurnDraft(key: 0)], this.situation = '', this.place = '', this.isPrivate = false,  List<TagName> tags = const []}): _turns = turns,_tags = tags,super._();
  

@override final  CalendarDate saidOn;
 final  List<TurnDraft> _turns;
@override@JsonKey() List<TurnDraft> get turns {
  if (_turns is EqualUnmodifiableListView) return _turns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_turns);
}

@override@JsonKey() final  String situation;
@override@JsonKey() final  String place;
@override@JsonKey() final  bool isPrivate;
 final  List<TagName> _tags;
@override@JsonKey() List<TagName> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of QuoteDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuoteDraftCopyWith<_QuoteDraft> get copyWith => __$QuoteDraftCopyWithImpl<_QuoteDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuoteDraft&&(identical(other.saidOn, saidOn) || other.saidOn == saidOn)&&const DeepCollectionEquality().equals(other.turns, _turns)&&(identical(other.situation, situation) || other.situation == situation)&&(identical(other.place, place) || other.place == place)&&(identical(other.isPrivate, isPrivate) || other.isPrivate == isPrivate)&&const DeepCollectionEquality().equals(other.tags, _tags));
}


@override
int get hashCode {
    return Object.hash(runtimeType,saidOn,const DeepCollectionEquality().hash(_turns),situation,place,isPrivate,const DeepCollectionEquality().hash(_tags));
}

@override
String toString() {
    return 'QuoteDraft(saidOn: $saidOn, turns: $turns, situation: $situation, place: $place, isPrivate: $isPrivate, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$QuoteDraftCopyWith<$Res> implements $QuoteDraftCopyWith<$Res> {
  factory _$QuoteDraftCopyWith(_QuoteDraft value, $Res Function(_QuoteDraft) _then) = __$QuoteDraftCopyWithImpl;
@override @useResult
$Res call({
 CalendarDate saidOn, List<TurnDraft> turns, String situation, String place, bool isPrivate, List<TagName> tags
});




}
/// @nodoc
class __$QuoteDraftCopyWithImpl<$Res>
    implements _$QuoteDraftCopyWith<$Res> {
  __$QuoteDraftCopyWithImpl(this._self, this._then);

  final _QuoteDraft _self;
  final $Res Function(_QuoteDraft) _then;

/// Create a copy of QuoteDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? saidOn = null,Object? turns = null,Object? situation = null,Object? place = null,Object? isPrivate = null,Object? tags = null,}) {
  return _then(_QuoteDraft(
saidOn: null == saidOn ? _self.saidOn : saidOn // ignore: cast_nullable_to_non_nullable
as CalendarDate,turns: null == turns ? _self._turns : turns // ignore: cast_nullable_to_non_nullable
as List<TurnDraft>,situation: null == situation ? _self.situation : situation // ignore: cast_nullable_to_non_nullable
as String,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,isPrivate: null == isPrivate ? _self.isPrivate : isPrivate // ignore: cast_nullable_to_non_nullable
as bool,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagName>,
  ));
}


}

// dart format on
