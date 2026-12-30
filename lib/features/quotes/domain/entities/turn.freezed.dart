// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'turn.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Turn {

 QuoteWords get words; Option<PersonName> get speaker; Option<SpeechVerb> get verb; Option<PersonName> get saidTo;
/// Create a copy of Turn
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TurnCopyWith<Turn> get copyWith => _$TurnCopyWithImpl<Turn>(this as Turn, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Turn;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Turn&&(identical(other.words, _this.words) || other.words == _this.words)&&(identical(other.speaker, _this.speaker) || other.speaker == _this.speaker)&&(identical(other.verb, _this.verb) || other.verb == _this.verb)&&(identical(other.saidTo, _this.saidTo) || other.saidTo == _this.saidTo));
}


@override
int get hashCode {
  final _this = this as Turn;
  return Object.hash(runtimeType,_this.words,_this.speaker,_this.verb,_this.saidTo);
}

@override
String toString() {
  final _this = this as Turn;
  return 'Turn(words: ${_this.words}, speaker: ${_this.speaker}, verb: ${_this.verb}, saidTo: ${_this.saidTo})';
}


}

/// @nodoc
abstract mixin class $TurnCopyWith<$Res>  {
  factory $TurnCopyWith(Turn value, $Res Function(Turn) _then) = _$TurnCopyWithImpl;
@useResult
$Res call({
 QuoteWords words, Option<PersonName> speaker, Option<SpeechVerb> verb, Option<PersonName> saidTo
});




}
/// @nodoc
class _$TurnCopyWithImpl<$Res>
    implements $TurnCopyWith<$Res> {
  _$TurnCopyWithImpl(this._self, this._then);

  final Turn _self;
  final $Res Function(Turn) _then;

/// Create a copy of Turn
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? words = null,Object? speaker = null,Object? verb = null,Object? saidTo = null,}) {
  return _then(Turn(
words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as QuoteWords,speaker: null == speaker ? _self.speaker : speaker // ignore: cast_nullable_to_non_nullable
as Option<PersonName>,verb: null == verb ? _self.verb : verb // ignore: cast_nullable_to_non_nullable
as Option<SpeechVerb>,saidTo: null == saidTo ? _self.saidTo : saidTo // ignore: cast_nullable_to_non_nullable
as Option<PersonName>,
  ));
}

}


/// Adds pattern-matching-related methods to [Turn].
extension TurnPatterns on Turn {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Turn value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Turn() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Turn value)  $default,){
final _that = this;
switch (_that) {
case _Turn():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Turn value)?  $default,){
final _that = this;
switch (_that) {
case _Turn() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( QuoteWords words,  Option<PersonName> speaker,  Option<SpeechVerb> verb,  Option<PersonName> saidTo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Turn() when $default != null:
return $default(_that.words,_that.speaker,_that.verb,_that.saidTo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( QuoteWords words,  Option<PersonName> speaker,  Option<SpeechVerb> verb,  Option<PersonName> saidTo)  $default,) {final _that = this;
switch (_that) {
case _Turn():
return $default(_that.words,_that.speaker,_that.verb,_that.saidTo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( QuoteWords words,  Option<PersonName> speaker,  Option<SpeechVerb> verb,  Option<PersonName> saidTo)?  $default,) {final _that = this;
switch (_that) {
case _Turn() when $default != null:
return $default(_that.words,_that.speaker,_that.verb,_that.saidTo);case _:
  return null;

}
}

}

/// @nodoc


class _Turn extends Turn {
  const _Turn({required this.words, this.speaker = const None(), this.verb = const None(), this.saidTo = const None()}): super._();
  

@override final  QuoteWords words;
@override@JsonKey() final  Option<PersonName> speaker;
@override@JsonKey() final  Option<SpeechVerb> verb;
@override@JsonKey() final  Option<PersonName> saidTo;

/// Create a copy of Turn
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TurnCopyWith<_Turn> get copyWith => __$TurnCopyWithImpl<_Turn>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Turn&&(identical(other.words, words) || other.words == words)&&(identical(other.speaker, speaker) || other.speaker == speaker)&&(identical(other.verb, verb) || other.verb == verb)&&(identical(other.saidTo, saidTo) || other.saidTo == saidTo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,words,speaker,verb,saidTo);
}

@override
String toString() {
    return 'Turn(words: $words, speaker: $speaker, verb: $verb, saidTo: $saidTo)';
}


}

/// @nodoc
abstract mixin class _$TurnCopyWith<$Res> implements $TurnCopyWith<$Res> {
  factory _$TurnCopyWith(_Turn value, $Res Function(_Turn) _then) = __$TurnCopyWithImpl;
@override @useResult
$Res call({
 QuoteWords words, Option<PersonName> speaker, Option<SpeechVerb> verb, Option<PersonName> saidTo
});




}
/// @nodoc
class __$TurnCopyWithImpl<$Res>
    implements _$TurnCopyWith<$Res> {
  __$TurnCopyWithImpl(this._self, this._then);

  final _Turn _self;
  final $Res Function(_Turn) _then;

/// Create a copy of Turn
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? words = null,Object? speaker = null,Object? verb = null,Object? saidTo = null,}) {
  return _then(_Turn(
words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as QuoteWords,speaker: null == speaker ? _self.speaker : speaker // ignore: cast_nullable_to_non_nullable
as Option<PersonName>,verb: null == verb ? _self.verb : verb // ignore: cast_nullable_to_non_nullable
as Option<SpeechVerb>,saidTo: null == saidTo ? _self.saidTo : saidTo // ignore: cast_nullable_to_non_nullable
as Option<PersonName>,
  ));
}


}

// dart format on
