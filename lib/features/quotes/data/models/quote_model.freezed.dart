// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quote_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TurnModel {

 String get words; String? get speaker; String? get verb; String? get saidTo;
/// Create a copy of TurnModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TurnModelCopyWith<TurnModel> get copyWith => _$TurnModelCopyWithImpl<TurnModel>(this as TurnModel, _$identity);

  /// Serializes this TurnModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TurnModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TurnModel&&(identical(other.words, _this.words) || other.words == _this.words)&&(identical(other.speaker, _this.speaker) || other.speaker == _this.speaker)&&(identical(other.verb, _this.verb) || other.verb == _this.verb)&&(identical(other.saidTo, _this.saidTo) || other.saidTo == _this.saidTo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TurnModel;
  return Object.hash(runtimeType,_this.words,_this.speaker,_this.verb,_this.saidTo);
}

@override
String toString() {
  final _this = this as TurnModel;
  return 'TurnModel(words: ${_this.words}, speaker: ${_this.speaker}, verb: ${_this.verb}, saidTo: ${_this.saidTo})';
}


}

/// @nodoc
abstract mixin class $TurnModelCopyWith<$Res>  {
  factory $TurnModelCopyWith(TurnModel value, $Res Function(TurnModel) _then) = _$TurnModelCopyWithImpl;
@useResult
$Res call({
 String words, String? speaker, String? verb, String? saidTo
});




}
/// @nodoc
class _$TurnModelCopyWithImpl<$Res>
    implements $TurnModelCopyWith<$Res> {
  _$TurnModelCopyWithImpl(this._self, this._then);

  final TurnModel _self;
  final $Res Function(TurnModel) _then;

/// Create a copy of TurnModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? words = null,Object? speaker = freezed,Object? verb = freezed,Object? saidTo = freezed,}) {
  return _then(TurnModel(
words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as String,speaker: freezed == speaker ? _self.speaker : speaker // ignore: cast_nullable_to_non_nullable
as String?,verb: freezed == verb ? _self.verb : verb // ignore: cast_nullable_to_non_nullable
as String?,saidTo: freezed == saidTo ? _self.saidTo : saidTo // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TurnModel].
extension TurnModelPatterns on TurnModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TurnModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TurnModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TurnModel value)  $default,){
final _that = this;
switch (_that) {
case _TurnModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TurnModel value)?  $default,){
final _that = this;
switch (_that) {
case _TurnModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String words,  String? speaker,  String? verb,  String? saidTo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TurnModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String words,  String? speaker,  String? verb,  String? saidTo)  $default,) {final _that = this;
switch (_that) {
case _TurnModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String words,  String? speaker,  String? verb,  String? saidTo)?  $default,) {final _that = this;
switch (_that) {
case _TurnModel() when $default != null:
return $default(_that.words,_that.speaker,_that.verb,_that.saidTo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TurnModel extends TurnModel {
  const _TurnModel({required this.words, this.speaker, this.verb, this.saidTo}): super._();
  factory _TurnModel.fromJson(Map<String, dynamic> json) => _$TurnModelFromJson(json);

@override final  String words;
@override final  String? speaker;
@override final  String? verb;
@override final  String? saidTo;

/// Create a copy of TurnModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TurnModelCopyWith<_TurnModel> get copyWith => __$TurnModelCopyWithImpl<_TurnModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TurnModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TurnModel&&(identical(other.words, words) || other.words == words)&&(identical(other.speaker, speaker) || other.speaker == speaker)&&(identical(other.verb, verb) || other.verb == verb)&&(identical(other.saidTo, saidTo) || other.saidTo == saidTo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,words,speaker,verb,saidTo);
}

@override
String toString() {
    return 'TurnModel(words: $words, speaker: $speaker, verb: $verb, saidTo: $saidTo)';
}


}

/// @nodoc
abstract mixin class _$TurnModelCopyWith<$Res> implements $TurnModelCopyWith<$Res> {
  factory _$TurnModelCopyWith(_TurnModel value, $Res Function(_TurnModel) _then) = __$TurnModelCopyWithImpl;
@override @useResult
$Res call({
 String words, String? speaker, String? verb, String? saidTo
});




}
/// @nodoc
class __$TurnModelCopyWithImpl<$Res>
    implements _$TurnModelCopyWith<$Res> {
  __$TurnModelCopyWithImpl(this._self, this._then);

  final _TurnModel _self;
  final $Res Function(_TurnModel) _then;

/// Create a copy of TurnModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? words = null,Object? speaker = freezed,Object? verb = freezed,Object? saidTo = freezed,}) {
  return _then(_TurnModel(
words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as String,speaker: freezed == speaker ? _self.speaker : speaker // ignore: cast_nullable_to_non_nullable
as String?,verb: freezed == verb ? _self.verb : verb // ignore: cast_nullable_to_non_nullable
as String?,saidTo: freezed == saidTo ? _self.saidTo : saidTo // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$QuoteModel {

 String get id; List<TurnModel> get turns; String get saidOn; String get createdAt; String get updatedAt; String? get situation; String? get place; bool get isFavorite; bool get isPrivate; List<String> get tags;
/// Create a copy of QuoteModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuoteModelCopyWith<QuoteModel> get copyWith => _$QuoteModelCopyWithImpl<QuoteModel>(this as QuoteModel, _$identity);

  /// Serializes this QuoteModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuoteModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuoteModel&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.turns, _this.turns)&&(identical(other.saidOn, _this.saidOn) || other.saidOn == _this.saidOn)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.situation, _this.situation) || other.situation == _this.situation)&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.isFavorite, _this.isFavorite) || other.isFavorite == _this.isFavorite)&&(identical(other.isPrivate, _this.isPrivate) || other.isPrivate == _this.isPrivate)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuoteModel;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.turns),_this.saidOn,_this.createdAt,_this.updatedAt,_this.situation,_this.place,_this.isFavorite,_this.isPrivate,const DeepCollectionEquality().hash(_this.tags));
}

@override
String toString() {
  final _this = this as QuoteModel;
  return 'QuoteModel(id: ${_this.id}, turns: ${_this.turns}, saidOn: ${_this.saidOn}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, situation: ${_this.situation}, place: ${_this.place}, isFavorite: ${_this.isFavorite}, isPrivate: ${_this.isPrivate}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $QuoteModelCopyWith<$Res>  {
  factory $QuoteModelCopyWith(QuoteModel value, $Res Function(QuoteModel) _then) = _$QuoteModelCopyWithImpl;
@useResult
$Res call({
 String id, List<TurnModel> turns, String saidOn, String createdAt, String updatedAt, String? situation, String? place, bool isFavorite, bool isPrivate, List<String> tags
});




}
/// @nodoc
class _$QuoteModelCopyWithImpl<$Res>
    implements $QuoteModelCopyWith<$Res> {
  _$QuoteModelCopyWithImpl(this._self, this._then);

  final QuoteModel _self;
  final $Res Function(QuoteModel) _then;

/// Create a copy of QuoteModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? turns = null,Object? saidOn = null,Object? createdAt = null,Object? updatedAt = null,Object? situation = freezed,Object? place = freezed,Object? isFavorite = null,Object? isPrivate = null,Object? tags = null,}) {
  return _then(QuoteModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,turns: null == turns ? _self.turns : turns // ignore: cast_nullable_to_non_nullable
as List<TurnModel>,saidOn: null == saidOn ? _self.saidOn : saidOn // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,situation: freezed == situation ? _self.situation : situation // ignore: cast_nullable_to_non_nullable
as String?,place: freezed == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String?,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,isPrivate: null == isPrivate ? _self.isPrivate : isPrivate // ignore: cast_nullable_to_non_nullable
as bool,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [QuoteModel].
extension QuoteModelPatterns on QuoteModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuoteModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuoteModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuoteModel value)  $default,){
final _that = this;
switch (_that) {
case _QuoteModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuoteModel value)?  $default,){
final _that = this;
switch (_that) {
case _QuoteModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  List<TurnModel> turns,  String saidOn,  String createdAt,  String updatedAt,  String? situation,  String? place,  bool isFavorite,  bool isPrivate,  List<String> tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuoteModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  List<TurnModel> turns,  String saidOn,  String createdAt,  String updatedAt,  String? situation,  String? place,  bool isFavorite,  bool isPrivate,  List<String> tags)  $default,) {final _that = this;
switch (_that) {
case _QuoteModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  List<TurnModel> turns,  String saidOn,  String createdAt,  String updatedAt,  String? situation,  String? place,  bool isFavorite,  bool isPrivate,  List<String> tags)?  $default,) {final _that = this;
switch (_that) {
case _QuoteModel() when $default != null:
return $default(_that.id,_that.turns,_that.saidOn,_that.createdAt,_that.updatedAt,_that.situation,_that.place,_that.isFavorite,_that.isPrivate,_that.tags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuoteModel extends QuoteModel {
  const _QuoteModel({required this.id, required  List<TurnModel> turns, required this.saidOn, required this.createdAt, required this.updatedAt, this.situation, this.place, this.isFavorite = false, this.isPrivate = false,  List<String> tags = const []}): _turns = turns,_tags = tags,super._();
  factory _QuoteModel.fromJson(Map<String, dynamic> json) => _$QuoteModelFromJson(json);

@override final  String id;
 final  List<TurnModel> _turns;
@override List<TurnModel> get turns {
  if (_turns is EqualUnmodifiableListView) return _turns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_turns);
}

@override final  String saidOn;
@override final  String createdAt;
@override final  String updatedAt;
@override final  String? situation;
@override final  String? place;
@override@JsonKey() final  bool isFavorite;
@override@JsonKey() final  bool isPrivate;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of QuoteModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuoteModelCopyWith<_QuoteModel> get copyWith => __$QuoteModelCopyWithImpl<_QuoteModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuoteModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuoteModel&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.turns, _turns)&&(identical(other.saidOn, saidOn) || other.saidOn == saidOn)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.situation, situation) || other.situation == situation)&&(identical(other.place, place) || other.place == place)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.isPrivate, isPrivate) || other.isPrivate == isPrivate)&&const DeepCollectionEquality().equals(other.tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_turns),saidOn,createdAt,updatedAt,situation,place,isFavorite,isPrivate,const DeepCollectionEquality().hash(_tags));
}

@override
String toString() {
    return 'QuoteModel(id: $id, turns: $turns, saidOn: $saidOn, createdAt: $createdAt, updatedAt: $updatedAt, situation: $situation, place: $place, isFavorite: $isFavorite, isPrivate: $isPrivate, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$QuoteModelCopyWith<$Res> implements $QuoteModelCopyWith<$Res> {
  factory _$QuoteModelCopyWith(_QuoteModel value, $Res Function(_QuoteModel) _then) = __$QuoteModelCopyWithImpl;
@override @useResult
$Res call({
 String id, List<TurnModel> turns, String saidOn, String createdAt, String updatedAt, String? situation, String? place, bool isFavorite, bool isPrivate, List<String> tags
});




}
/// @nodoc
class __$QuoteModelCopyWithImpl<$Res>
    implements _$QuoteModelCopyWith<$Res> {
  __$QuoteModelCopyWithImpl(this._self, this._then);

  final _QuoteModel _self;
  final $Res Function(_QuoteModel) _then;

/// Create a copy of QuoteModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? turns = null,Object? saidOn = null,Object? createdAt = null,Object? updatedAt = null,Object? situation = freezed,Object? place = freezed,Object? isFavorite = null,Object? isPrivate = null,Object? tags = null,}) {
  return _then(_QuoteModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,turns: null == turns ? _self._turns : turns // ignore: cast_nullable_to_non_nullable
as List<TurnModel>,saidOn: null == saidOn ? _self.saidOn : saidOn // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,situation: freezed == situation ? _self.situation : situation // ignore: cast_nullable_to_non_nullable
as String?,place: freezed == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String?,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,isPrivate: null == isPrivate ? _self.isPrivate : isPrivate // ignore: cast_nullable_to_non_nullable
as bool,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
