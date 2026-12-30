// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quote.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Quote {

 UniqueId get id; NonEmptyList<Turn> get turns; CalendarDate get saidOn; DateTime get createdAt; DateTime get updatedAt; Option<QuoteSituation> get situation; Option<PlaceLabel> get place; bool get isFavorite; bool get isPrivate; List<TagName> get tags;
/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuoteCopyWith<Quote> get copyWith => _$QuoteCopyWithImpl<Quote>(this as Quote, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Quote;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Quote&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.turns, _this.turns) || other.turns == _this.turns)&&(identical(other.saidOn, _this.saidOn) || other.saidOn == _this.saidOn)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.situation, _this.situation) || other.situation == _this.situation)&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.isFavorite, _this.isFavorite) || other.isFavorite == _this.isFavorite)&&(identical(other.isPrivate, _this.isPrivate) || other.isPrivate == _this.isPrivate)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}


@override
int get hashCode {
  final _this = this as Quote;
  return Object.hash(runtimeType,_this.id,_this.turns,_this.saidOn,_this.createdAt,_this.updatedAt,_this.situation,_this.place,_this.isFavorite,_this.isPrivate,const DeepCollectionEquality().hash(_this.tags));
}

@override
String toString() {
  final _this = this as Quote;
  return 'Quote(id: ${_this.id}, turns: ${_this.turns}, saidOn: ${_this.saidOn}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, situation: ${_this.situation}, place: ${_this.place}, isFavorite: ${_this.isFavorite}, isPrivate: ${_this.isPrivate}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $QuoteCopyWith<$Res>  {
  factory $QuoteCopyWith(Quote value, $Res Function(Quote) _then) = _$QuoteCopyWithImpl;
@useResult
$Res call({
 UniqueId id, NonEmptyList<Turn> turns, CalendarDate saidOn, DateTime createdAt, DateTime updatedAt, Option<QuoteSituation> situation, Option<PlaceLabel> place, bool isFavorite, bool isPrivate, List<TagName> tags
});




}
/// @nodoc
class _$QuoteCopyWithImpl<$Res>
    implements $QuoteCopyWith<$Res> {
  _$QuoteCopyWithImpl(this._self, this._then);

  final Quote _self;
  final $Res Function(Quote) _then;

/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? turns = null,Object? saidOn = null,Object? createdAt = null,Object? updatedAt = null,Object? situation = null,Object? place = null,Object? isFavorite = null,Object? isPrivate = null,Object? tags = null,}) {
  return _then(Quote(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UniqueId,turns: null == turns ? _self.turns : turns // ignore: cast_nullable_to_non_nullable
as NonEmptyList<Turn>,saidOn: null == saidOn ? _self.saidOn : saidOn // ignore: cast_nullable_to_non_nullable
as CalendarDate,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,situation: null == situation ? _self.situation : situation // ignore: cast_nullable_to_non_nullable
as Option<QuoteSituation>,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as Option<PlaceLabel>,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,isPrivate: null == isPrivate ? _self.isPrivate : isPrivate // ignore: cast_nullable_to_non_nullable
as bool,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagName>,
  ));
}

}


/// Adds pattern-matching-related methods to [Quote].
extension QuotePatterns on Quote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Quote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Quote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Quote value)  $default,){
final _that = this;
switch (_that) {
case _Quote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Quote value)?  $default,){
final _that = this;
switch (_that) {
case _Quote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UniqueId id,  NonEmptyList<Turn> turns,  CalendarDate saidOn,  DateTime createdAt,  DateTime updatedAt,  Option<QuoteSituation> situation,  Option<PlaceLabel> place,  bool isFavorite,  bool isPrivate,  List<TagName> tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Quote() when $default != null:
return $default(_that.id,_that.turns,_that.saidOn,_that.createdAt,_that.updatedAt,_that.situation,_that.place,_that.isFavorite,_that.isPrivate,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UniqueId id,  NonEmptyList<Turn> turns,  CalendarDate saidOn,  DateTime createdAt,  DateTime updatedAt,  Option<QuoteSituation> situation,  Option<PlaceLabel> place,  bool isFavorite,  bool isPrivate,  List<TagName> tags)  $default,) {final _that = this;
switch (_that) {
case _Quote():
return $default(_that.id,_that.turns,_that.saidOn,_that.createdAt,_that.updatedAt,_that.situation,_that.place,_that.isFavorite,_that.isPrivate,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UniqueId id,  NonEmptyList<Turn> turns,  CalendarDate saidOn,  DateTime createdAt,  DateTime updatedAt,  Option<QuoteSituation> situation,  Option<PlaceLabel> place,  bool isFavorite,  bool isPrivate,  List<TagName> tags)?  $default,) {final _that = this;
switch (_that) {
case _Quote() when $default != null:
return $default(_that.id,_that.turns,_that.saidOn,_that.createdAt,_that.updatedAt,_that.situation,_that.place,_that.isFavorite,_that.isPrivate,_that.tags);case _:
  return null;

}
}

}

/// @nodoc


class _Quote extends Quote {
  const _Quote({required this.id, required this.turns, required this.saidOn, required this.createdAt, required this.updatedAt, this.situation = const None(), this.place = const None(), this.isFavorite = false, this.isPrivate = false,  List<TagName> tags = const []}): _tags = tags,super._();
  

@override final  UniqueId id;
@override final  NonEmptyList<Turn> turns;
@override final  CalendarDate saidOn;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override@JsonKey() final  Option<QuoteSituation> situation;
@override@JsonKey() final  Option<PlaceLabel> place;
@override@JsonKey() final  bool isFavorite;
@override@JsonKey() final  bool isPrivate;
 final  List<TagName> _tags;
@override@JsonKey() List<TagName> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuoteCopyWith<_Quote> get copyWith => __$QuoteCopyWithImpl<_Quote>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Quote&&(identical(other.id, id) || other.id == id)&&(identical(other.turns, turns) || other.turns == turns)&&(identical(other.saidOn, saidOn) || other.saidOn == saidOn)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.situation, situation) || other.situation == situation)&&(identical(other.place, place) || other.place == place)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.isPrivate, isPrivate) || other.isPrivate == isPrivate)&&const DeepCollectionEquality().equals(other.tags, _tags));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,turns,saidOn,createdAt,updatedAt,situation,place,isFavorite,isPrivate,const DeepCollectionEquality().hash(_tags));
}

@override
String toString() {
    return 'Quote(id: $id, turns: $turns, saidOn: $saidOn, createdAt: $createdAt, updatedAt: $updatedAt, situation: $situation, place: $place, isFavorite: $isFavorite, isPrivate: $isPrivate, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$QuoteCopyWith<$Res> implements $QuoteCopyWith<$Res> {
  factory _$QuoteCopyWith(_Quote value, $Res Function(_Quote) _then) = __$QuoteCopyWithImpl;
@override @useResult
$Res call({
 UniqueId id, NonEmptyList<Turn> turns, CalendarDate saidOn, DateTime createdAt, DateTime updatedAt, Option<QuoteSituation> situation, Option<PlaceLabel> place, bool isFavorite, bool isPrivate, List<TagName> tags
});




}
/// @nodoc
class __$QuoteCopyWithImpl<$Res>
    implements _$QuoteCopyWith<$Res> {
  __$QuoteCopyWithImpl(this._self, this._then);

  final _Quote _self;
  final $Res Function(_Quote) _then;

/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? turns = null,Object? saidOn = null,Object? createdAt = null,Object? updatedAt = null,Object? situation = null,Object? place = null,Object? isFavorite = null,Object? isPrivate = null,Object? tags = null,}) {
  return _then(_Quote(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UniqueId,turns: null == turns ? _self.turns : turns // ignore: cast_nullable_to_non_nullable
as NonEmptyList<Turn>,saidOn: null == saidOn ? _self.saidOn : saidOn // ignore: cast_nullable_to_non_nullable
as CalendarDate,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,situation: null == situation ? _self.situation : situation // ignore: cast_nullable_to_non_nullable
as Option<QuoteSituation>,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as Option<PlaceLabel>,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,isPrivate: null == isPrivate ? _self.isPrivate : isPrivate // ignore: cast_nullable_to_non_nullable
as bool,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagName>,
  ));
}


}

// dart format on
