// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_quote.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NewQuote {

 NonEmptyList<Turn> get turns; CalendarDate get saidOn; Option<QuoteSituation> get situation; Option<PlaceLabel> get place; bool get isPrivate; List<TagName> get tags;
/// Create a copy of NewQuote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewQuoteCopyWith<NewQuote> get copyWith => _$NewQuoteCopyWithImpl<NewQuote>(this as NewQuote, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NewQuote;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewQuote&&(identical(other.turns, _this.turns) || other.turns == _this.turns)&&(identical(other.saidOn, _this.saidOn) || other.saidOn == _this.saidOn)&&(identical(other.situation, _this.situation) || other.situation == _this.situation)&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.isPrivate, _this.isPrivate) || other.isPrivate == _this.isPrivate)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}


@override
int get hashCode {
  final _this = this as NewQuote;
  return Object.hash(runtimeType,_this.turns,_this.saidOn,_this.situation,_this.place,_this.isPrivate,const DeepCollectionEquality().hash(_this.tags));
}

@override
String toString() {
  final _this = this as NewQuote;
  return 'NewQuote(turns: ${_this.turns}, saidOn: ${_this.saidOn}, situation: ${_this.situation}, place: ${_this.place}, isPrivate: ${_this.isPrivate}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $NewQuoteCopyWith<$Res>  {
  factory $NewQuoteCopyWith(NewQuote value, $Res Function(NewQuote) _then) = _$NewQuoteCopyWithImpl;
@useResult
$Res call({
 NonEmptyList<Turn> turns, CalendarDate saidOn, Option<QuoteSituation> situation, Option<PlaceLabel> place, bool isPrivate, List<TagName> tags
});




}
/// @nodoc
class _$NewQuoteCopyWithImpl<$Res>
    implements $NewQuoteCopyWith<$Res> {
  _$NewQuoteCopyWithImpl(this._self, this._then);

  final NewQuote _self;
  final $Res Function(NewQuote) _then;

/// Create a copy of NewQuote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? turns = null,Object? saidOn = null,Object? situation = null,Object? place = null,Object? isPrivate = null,Object? tags = null,}) {
  return _then(NewQuote(
turns: null == turns ? _self.turns : turns // ignore: cast_nullable_to_non_nullable
as NonEmptyList<Turn>,saidOn: null == saidOn ? _self.saidOn : saidOn // ignore: cast_nullable_to_non_nullable
as CalendarDate,situation: null == situation ? _self.situation : situation // ignore: cast_nullable_to_non_nullable
as Option<QuoteSituation>,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as Option<PlaceLabel>,isPrivate: null == isPrivate ? _self.isPrivate : isPrivate // ignore: cast_nullable_to_non_nullable
as bool,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagName>,
  ));
}

}


/// Adds pattern-matching-related methods to [NewQuote].
extension NewQuotePatterns on NewQuote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewQuote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewQuote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewQuote value)  $default,){
final _that = this;
switch (_that) {
case _NewQuote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewQuote value)?  $default,){
final _that = this;
switch (_that) {
case _NewQuote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NonEmptyList<Turn> turns,  CalendarDate saidOn,  Option<QuoteSituation> situation,  Option<PlaceLabel> place,  bool isPrivate,  List<TagName> tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewQuote() when $default != null:
return $default(_that.turns,_that.saidOn,_that.situation,_that.place,_that.isPrivate,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NonEmptyList<Turn> turns,  CalendarDate saidOn,  Option<QuoteSituation> situation,  Option<PlaceLabel> place,  bool isPrivate,  List<TagName> tags)  $default,) {final _that = this;
switch (_that) {
case _NewQuote():
return $default(_that.turns,_that.saidOn,_that.situation,_that.place,_that.isPrivate,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NonEmptyList<Turn> turns,  CalendarDate saidOn,  Option<QuoteSituation> situation,  Option<PlaceLabel> place,  bool isPrivate,  List<TagName> tags)?  $default,) {final _that = this;
switch (_that) {
case _NewQuote() when $default != null:
return $default(_that.turns,_that.saidOn,_that.situation,_that.place,_that.isPrivate,_that.tags);case _:
  return null;

}
}

}

/// @nodoc


class _NewQuote extends NewQuote {
  const _NewQuote({required this.turns, required this.saidOn, this.situation = const None(), this.place = const None(), this.isPrivate = false,  List<TagName> tags = const []}): _tags = tags,super._();
  

@override final  NonEmptyList<Turn> turns;
@override final  CalendarDate saidOn;
@override@JsonKey() final  Option<QuoteSituation> situation;
@override@JsonKey() final  Option<PlaceLabel> place;
@override@JsonKey() final  bool isPrivate;
 final  List<TagName> _tags;
@override@JsonKey() List<TagName> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of NewQuote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewQuoteCopyWith<_NewQuote> get copyWith => __$NewQuoteCopyWithImpl<_NewQuote>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewQuote&&(identical(other.turns, turns) || other.turns == turns)&&(identical(other.saidOn, saidOn) || other.saidOn == saidOn)&&(identical(other.situation, situation) || other.situation == situation)&&(identical(other.place, place) || other.place == place)&&(identical(other.isPrivate, isPrivate) || other.isPrivate == isPrivate)&&const DeepCollectionEquality().equals(other.tags, _tags));
}


@override
int get hashCode {
    return Object.hash(runtimeType,turns,saidOn,situation,place,isPrivate,const DeepCollectionEquality().hash(_tags));
}

@override
String toString() {
    return 'NewQuote(turns: $turns, saidOn: $saidOn, situation: $situation, place: $place, isPrivate: $isPrivate, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$NewQuoteCopyWith<$Res> implements $NewQuoteCopyWith<$Res> {
  factory _$NewQuoteCopyWith(_NewQuote value, $Res Function(_NewQuote) _then) = __$NewQuoteCopyWithImpl;
@override @useResult
$Res call({
 NonEmptyList<Turn> turns, CalendarDate saidOn, Option<QuoteSituation> situation, Option<PlaceLabel> place, bool isPrivate, List<TagName> tags
});




}
/// @nodoc
class __$NewQuoteCopyWithImpl<$Res>
    implements _$NewQuoteCopyWith<$Res> {
  __$NewQuoteCopyWithImpl(this._self, this._then);

  final _NewQuote _self;
  final $Res Function(_NewQuote) _then;

/// Create a copy of NewQuote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? turns = null,Object? saidOn = null,Object? situation = null,Object? place = null,Object? isPrivate = null,Object? tags = null,}) {
  return _then(_NewQuote(
turns: null == turns ? _self.turns : turns // ignore: cast_nullable_to_non_nullable
as NonEmptyList<Turn>,saidOn: null == saidOn ? _self.saidOn : saidOn // ignore: cast_nullable_to_non_nullable
as CalendarDate,situation: null == situation ? _self.situation : situation // ignore: cast_nullable_to_non_nullable
as Option<QuoteSituation>,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as Option<PlaceLabel>,isPrivate: null == isPrivate ? _self.isPrivate : isPrivate // ignore: cast_nullable_to_non_nullable
as bool,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagName>,
  ));
}


}

// dart format on
