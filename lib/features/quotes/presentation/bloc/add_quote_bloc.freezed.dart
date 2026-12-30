// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_quote_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddQuoteEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddQuoteEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddQuoteEvent()';
}


}

/// @nodoc
class $AddQuoteEventCopyWith<$Res>  {
$AddQuoteEventCopyWith(AddQuoteEvent _, $Res Function(AddQuoteEvent) __);
}


/// Adds pattern-matching-related methods to [AddQuoteEvent].
extension AddQuoteEventPatterns on AddQuoteEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AddQuoteStarted value)?  started,TResult Function( AddQuoteSaved value)?  saved,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AddQuoteStarted() when started != null:
return started(_that);case AddQuoteSaved() when saved != null:
return saved(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AddQuoteStarted value)  started,required TResult Function( AddQuoteSaved value)  saved,}){
final _that = this;
switch (_that) {
case AddQuoteStarted():
return started(_that);case AddQuoteSaved():
return saved(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AddQuoteStarted value)?  started,TResult? Function( AddQuoteSaved value)?  saved,}){
final _that = this;
switch (_that) {
case AddQuoteStarted() when started != null:
return started(_that);case AddQuoteSaved() when saved != null:
return saved(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Option<String> editing)?  started,TResult Function( NewQuote quote)?  saved,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AddQuoteStarted() when started != null:
return started(_that.editing);case AddQuoteSaved() when saved != null:
return saved(_that.quote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Option<String> editing)  started,required TResult Function( NewQuote quote)  saved,}) {final _that = this;
switch (_that) {
case AddQuoteStarted():
return started(_that.editing);case AddQuoteSaved():
return saved(_that.quote);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Option<String> editing)?  started,TResult? Function( NewQuote quote)?  saved,}) {final _that = this;
switch (_that) {
case AddQuoteStarted() when started != null:
return started(_that.editing);case AddQuoteSaved() when saved != null:
return saved(_that.quote);case _:
  return null;

}
}

}

/// @nodoc


class AddQuoteStarted implements AddQuoteEvent {
  const AddQuoteStarted({this.editing = const None()});
  

@JsonKey() final  Option<String> editing;

/// Create a copy of AddQuoteEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddQuoteStartedCopyWith<AddQuoteStarted> get copyWith => _$AddQuoteStartedCopyWithImpl<AddQuoteStarted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddQuoteStarted&&(identical(other.editing, editing) || other.editing == editing));
}


@override
int get hashCode {
    return Object.hash(runtimeType,editing);
}

@override
String toString() {
    return 'AddQuoteEvent.started(editing: $editing)';
}


}

/// @nodoc
abstract mixin class $AddQuoteStartedCopyWith<$Res> implements $AddQuoteEventCopyWith<$Res> {
  factory $AddQuoteStartedCopyWith(AddQuoteStarted value, $Res Function(AddQuoteStarted) _then) = _$AddQuoteStartedCopyWithImpl;
@useResult
$Res call({
 Option<String> editing
});




}
/// @nodoc
class _$AddQuoteStartedCopyWithImpl<$Res>
    implements $AddQuoteStartedCopyWith<$Res> {
  _$AddQuoteStartedCopyWithImpl(this._self, this._then);

  final AddQuoteStarted _self;
  final $Res Function(AddQuoteStarted) _then;

/// Create a copy of AddQuoteEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? editing = null,}) {
  return _then(AddQuoteStarted(
editing: null == editing ? _self.editing : editing // ignore: cast_nullable_to_non_nullable
as Option<String>,
  ));
}


}

/// @nodoc


class AddQuoteSaved implements AddQuoteEvent {
  const AddQuoteSaved(this.quote);
  

 final  NewQuote quote;

/// Create a copy of AddQuoteEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddQuoteSavedCopyWith<AddQuoteSaved> get copyWith => _$AddQuoteSavedCopyWithImpl<AddQuoteSaved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddQuoteSaved&&(identical(other.quote, quote) || other.quote == quote));
}


@override
int get hashCode {
    return Object.hash(runtimeType,quote);
}

@override
String toString() {
    return 'AddQuoteEvent.saved(quote: $quote)';
}


}

/// @nodoc
abstract mixin class $AddQuoteSavedCopyWith<$Res> implements $AddQuoteEventCopyWith<$Res> {
  factory $AddQuoteSavedCopyWith(AddQuoteSaved value, $Res Function(AddQuoteSaved) _then) = _$AddQuoteSavedCopyWithImpl;
@useResult
$Res call({
 NewQuote quote
});


$NewQuoteCopyWith<$Res> get quote;

}
/// @nodoc
class _$AddQuoteSavedCopyWithImpl<$Res>
    implements $AddQuoteSavedCopyWith<$Res> {
  _$AddQuoteSavedCopyWithImpl(this._self, this._then);

  final AddQuoteSaved _self;
  final $Res Function(AddQuoteSaved) _then;

/// Create a copy of AddQuoteEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quote = null,}) {
  return _then(AddQuoteSaved(
null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as NewQuote,
  ));
}

/// Create a copy of AddQuoteEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewQuoteCopyWith<$Res> get quote {
  
  return $NewQuoteCopyWith<$Res>(_self.quote, (value) {
    return _then(_self.copyWith(quote: value));
  });
}
}

/// @nodoc
mixin _$AddQuoteState {

 AddQuoteTarget get target; List<PersonName> get recentSpeakers; List<TagName> get knownTags; PeopleDirectory get people; AddQuoteStatus get status;
/// Create a copy of AddQuoteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddQuoteStateCopyWith<AddQuoteState> get copyWith => _$AddQuoteStateCopyWithImpl<AddQuoteState>(this as AddQuoteState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AddQuoteState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddQuoteState&&(identical(other.target, _this.target) || other.target == _this.target)&&const DeepCollectionEquality().equals(other.recentSpeakers, _this.recentSpeakers)&&const DeepCollectionEquality().equals(other.knownTags, _this.knownTags)&&(identical(other.people, _this.people) || other.people == _this.people)&&(identical(other.status, _this.status) || other.status == _this.status));
}


@override
int get hashCode {
  final _this = this as AddQuoteState;
  return Object.hash(runtimeType,_this.target,const DeepCollectionEquality().hash(_this.recentSpeakers),const DeepCollectionEquality().hash(_this.knownTags),_this.people,_this.status);
}

@override
String toString() {
  final _this = this as AddQuoteState;
  return 'AddQuoteState(target: ${_this.target}, recentSpeakers: ${_this.recentSpeakers}, knownTags: ${_this.knownTags}, people: ${_this.people}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $AddQuoteStateCopyWith<$Res>  {
  factory $AddQuoteStateCopyWith(AddQuoteState value, $Res Function(AddQuoteState) _then) = _$AddQuoteStateCopyWithImpl;
@useResult
$Res call({
 AddQuoteTarget target, List<PersonName> recentSpeakers, List<TagName> knownTags, PeopleDirectory people, AddQuoteStatus status
});


$AddQuoteTargetCopyWith<$Res> get target;$PeopleDirectoryCopyWith<$Res> get people;$AddQuoteStatusCopyWith<$Res> get status;

}
/// @nodoc
class _$AddQuoteStateCopyWithImpl<$Res>
    implements $AddQuoteStateCopyWith<$Res> {
  _$AddQuoteStateCopyWithImpl(this._self, this._then);

  final AddQuoteState _self;
  final $Res Function(AddQuoteState) _then;

/// Create a copy of AddQuoteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? target = null,Object? recentSpeakers = null,Object? knownTags = null,Object? people = null,Object? status = null,}) {
  return _then(AddQuoteState(
target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as AddQuoteTarget,recentSpeakers: null == recentSpeakers ? _self.recentSpeakers : recentSpeakers // ignore: cast_nullable_to_non_nullable
as List<PersonName>,knownTags: null == knownTags ? _self.knownTags : knownTags // ignore: cast_nullable_to_non_nullable
as List<TagName>,people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as PeopleDirectory,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AddQuoteStatus,
  ));
}
/// Create a copy of AddQuoteState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddQuoteTargetCopyWith<$Res> get target {
  
  return $AddQuoteTargetCopyWith<$Res>(_self.target, (value) {
    return _then(_self.copyWith(target: value));
  });
}/// Create a copy of AddQuoteState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeopleDirectoryCopyWith<$Res> get people {
  
  return $PeopleDirectoryCopyWith<$Res>(_self.people, (value) {
    return _then(_self.copyWith(people: value));
  });
}/// Create a copy of AddQuoteState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddQuoteStatusCopyWith<$Res> get status {
  
  return $AddQuoteStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// Adds pattern-matching-related methods to [AddQuoteState].
extension AddQuoteStatePatterns on AddQuoteState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddQuoteState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddQuoteState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddQuoteState value)  $default,){
final _that = this;
switch (_that) {
case _AddQuoteState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddQuoteState value)?  $default,){
final _that = this;
switch (_that) {
case _AddQuoteState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AddQuoteTarget target,  List<PersonName> recentSpeakers,  List<TagName> knownTags,  PeopleDirectory people,  AddQuoteStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddQuoteState() when $default != null:
return $default(_that.target,_that.recentSpeakers,_that.knownTags,_that.people,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AddQuoteTarget target,  List<PersonName> recentSpeakers,  List<TagName> knownTags,  PeopleDirectory people,  AddQuoteStatus status)  $default,) {final _that = this;
switch (_that) {
case _AddQuoteState():
return $default(_that.target,_that.recentSpeakers,_that.knownTags,_that.people,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AddQuoteTarget target,  List<PersonName> recentSpeakers,  List<TagName> knownTags,  PeopleDirectory people,  AddQuoteStatus status)?  $default,) {final _that = this;
switch (_that) {
case _AddQuoteState() when $default != null:
return $default(_that.target,_that.recentSpeakers,_that.knownTags,_that.people,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _AddQuoteState implements AddQuoteState {
  const _AddQuoteState({this.target = const AddQuoteTarget.newQuote(),  List<PersonName> recentSpeakers = const [],  List<TagName> knownTags = const [], this.people = PeopleDirectory.empty, this.status = const AddQuoteStatus.editing()}): _recentSpeakers = recentSpeakers,_knownTags = knownTags;
  

@override@JsonKey() final  AddQuoteTarget target;
 final  List<PersonName> _recentSpeakers;
@override@JsonKey() List<PersonName> get recentSpeakers {
  if (_recentSpeakers is EqualUnmodifiableListView) return _recentSpeakers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentSpeakers);
}

 final  List<TagName> _knownTags;
@override@JsonKey() List<TagName> get knownTags {
  if (_knownTags is EqualUnmodifiableListView) return _knownTags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_knownTags);
}

@override@JsonKey() final  PeopleDirectory people;
@override@JsonKey() final  AddQuoteStatus status;

/// Create a copy of AddQuoteState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddQuoteStateCopyWith<_AddQuoteState> get copyWith => __$AddQuoteStateCopyWithImpl<_AddQuoteState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddQuoteState&&(identical(other.target, target) || other.target == target)&&const DeepCollectionEquality().equals(other.recentSpeakers, _recentSpeakers)&&const DeepCollectionEquality().equals(other.knownTags, _knownTags)&&(identical(other.people, people) || other.people == people)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,target,const DeepCollectionEquality().hash(_recentSpeakers),const DeepCollectionEquality().hash(_knownTags),people,status);
}

@override
String toString() {
    return 'AddQuoteState(target: $target, recentSpeakers: $recentSpeakers, knownTags: $knownTags, people: $people, status: $status)';
}


}

/// @nodoc
abstract mixin class _$AddQuoteStateCopyWith<$Res> implements $AddQuoteStateCopyWith<$Res> {
  factory _$AddQuoteStateCopyWith(_AddQuoteState value, $Res Function(_AddQuoteState) _then) = __$AddQuoteStateCopyWithImpl;
@override @useResult
$Res call({
 AddQuoteTarget target, List<PersonName> recentSpeakers, List<TagName> knownTags, PeopleDirectory people, AddQuoteStatus status
});


@override $AddQuoteTargetCopyWith<$Res> get target;@override $PeopleDirectoryCopyWith<$Res> get people;@override $AddQuoteStatusCopyWith<$Res> get status;

}
/// @nodoc
class __$AddQuoteStateCopyWithImpl<$Res>
    implements _$AddQuoteStateCopyWith<$Res> {
  __$AddQuoteStateCopyWithImpl(this._self, this._then);

  final _AddQuoteState _self;
  final $Res Function(_AddQuoteState) _then;

/// Create a copy of AddQuoteState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? target = null,Object? recentSpeakers = null,Object? knownTags = null,Object? people = null,Object? status = null,}) {
  return _then(_AddQuoteState(
target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as AddQuoteTarget,recentSpeakers: null == recentSpeakers ? _self._recentSpeakers : recentSpeakers // ignore: cast_nullable_to_non_nullable
as List<PersonName>,knownTags: null == knownTags ? _self._knownTags : knownTags // ignore: cast_nullable_to_non_nullable
as List<TagName>,people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as PeopleDirectory,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AddQuoteStatus,
  ));
}

/// Create a copy of AddQuoteState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddQuoteTargetCopyWith<$Res> get target {
  
  return $AddQuoteTargetCopyWith<$Res>(_self.target, (value) {
    return _then(_self.copyWith(target: value));
  });
}/// Create a copy of AddQuoteState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeopleDirectoryCopyWith<$Res> get people {
  
  return $PeopleDirectoryCopyWith<$Res>(_self.people, (value) {
    return _then(_self.copyWith(people: value));
  });
}/// Create a copy of AddQuoteState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddQuoteStatusCopyWith<$Res> get status {
  
  return $AddQuoteStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}

/// @nodoc
mixin _$AddQuoteTarget {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddQuoteTarget);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddQuoteTarget()';
}


}

/// @nodoc
class $AddQuoteTargetCopyWith<$Res>  {
$AddQuoteTargetCopyWith(AddQuoteTarget _, $Res Function(AddQuoteTarget) __);
}


/// Adds pattern-matching-related methods to [AddQuoteTarget].
extension AddQuoteTargetPatterns on AddQuoteTarget {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AddQuoteNew value)?  newQuote,TResult Function( AddQuoteLoading value)?  loading,TResult Function( AddQuoteEditingQuote value)?  editing,TResult Function( AddQuoteMissing value)?  missing,TResult Function( AddQuoteUnavailable value)?  unavailable,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AddQuoteNew() when newQuote != null:
return newQuote(_that);case AddQuoteLoading() when loading != null:
return loading(_that);case AddQuoteEditingQuote() when editing != null:
return editing(_that);case AddQuoteMissing() when missing != null:
return missing(_that);case AddQuoteUnavailable() when unavailable != null:
return unavailable(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AddQuoteNew value)  newQuote,required TResult Function( AddQuoteLoading value)  loading,required TResult Function( AddQuoteEditingQuote value)  editing,required TResult Function( AddQuoteMissing value)  missing,required TResult Function( AddQuoteUnavailable value)  unavailable,}){
final _that = this;
switch (_that) {
case AddQuoteNew():
return newQuote(_that);case AddQuoteLoading():
return loading(_that);case AddQuoteEditingQuote():
return editing(_that);case AddQuoteMissing():
return missing(_that);case AddQuoteUnavailable():
return unavailable(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AddQuoteNew value)?  newQuote,TResult? Function( AddQuoteLoading value)?  loading,TResult? Function( AddQuoteEditingQuote value)?  editing,TResult? Function( AddQuoteMissing value)?  missing,TResult? Function( AddQuoteUnavailable value)?  unavailable,}){
final _that = this;
switch (_that) {
case AddQuoteNew() when newQuote != null:
return newQuote(_that);case AddQuoteLoading() when loading != null:
return loading(_that);case AddQuoteEditingQuote() when editing != null:
return editing(_that);case AddQuoteMissing() when missing != null:
return missing(_that);case AddQuoteUnavailable() when unavailable != null:
return unavailable(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  newQuote,TResult Function()?  loading,TResult Function( Quote quote)?  editing,TResult Function()?  missing,TResult Function( QuotesFailure failure)?  unavailable,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AddQuoteNew() when newQuote != null:
return newQuote();case AddQuoteLoading() when loading != null:
return loading();case AddQuoteEditingQuote() when editing != null:
return editing(_that.quote);case AddQuoteMissing() when missing != null:
return missing();case AddQuoteUnavailable() when unavailable != null:
return unavailable(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  newQuote,required TResult Function()  loading,required TResult Function( Quote quote)  editing,required TResult Function()  missing,required TResult Function( QuotesFailure failure)  unavailable,}) {final _that = this;
switch (_that) {
case AddQuoteNew():
return newQuote();case AddQuoteLoading():
return loading();case AddQuoteEditingQuote():
return editing(_that.quote);case AddQuoteMissing():
return missing();case AddQuoteUnavailable():
return unavailable(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  newQuote,TResult? Function()?  loading,TResult? Function( Quote quote)?  editing,TResult? Function()?  missing,TResult? Function( QuotesFailure failure)?  unavailable,}) {final _that = this;
switch (_that) {
case AddQuoteNew() when newQuote != null:
return newQuote();case AddQuoteLoading() when loading != null:
return loading();case AddQuoteEditingQuote() when editing != null:
return editing(_that.quote);case AddQuoteMissing() when missing != null:
return missing();case AddQuoteUnavailable() when unavailable != null:
return unavailable(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class AddQuoteNew implements AddQuoteTarget {
  const AddQuoteNew();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddQuoteNew);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddQuoteTarget.newQuote()';
}


}




/// @nodoc


class AddQuoteLoading implements AddQuoteTarget {
  const AddQuoteLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddQuoteLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddQuoteTarget.loading()';
}


}




/// @nodoc


class AddQuoteEditingQuote implements AddQuoteTarget {
  const AddQuoteEditingQuote(this.quote);
  

 final  Quote quote;

/// Create a copy of AddQuoteTarget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddQuoteEditingQuoteCopyWith<AddQuoteEditingQuote> get copyWith => _$AddQuoteEditingQuoteCopyWithImpl<AddQuoteEditingQuote>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddQuoteEditingQuote&&(identical(other.quote, quote) || other.quote == quote));
}


@override
int get hashCode {
    return Object.hash(runtimeType,quote);
}

@override
String toString() {
    return 'AddQuoteTarget.editing(quote: $quote)';
}


}

/// @nodoc
abstract mixin class $AddQuoteEditingQuoteCopyWith<$Res> implements $AddQuoteTargetCopyWith<$Res> {
  factory $AddQuoteEditingQuoteCopyWith(AddQuoteEditingQuote value, $Res Function(AddQuoteEditingQuote) _then) = _$AddQuoteEditingQuoteCopyWithImpl;
@useResult
$Res call({
 Quote quote
});


$QuoteCopyWith<$Res> get quote;

}
/// @nodoc
class _$AddQuoteEditingQuoteCopyWithImpl<$Res>
    implements $AddQuoteEditingQuoteCopyWith<$Res> {
  _$AddQuoteEditingQuoteCopyWithImpl(this._self, this._then);

  final AddQuoteEditingQuote _self;
  final $Res Function(AddQuoteEditingQuote) _then;

/// Create a copy of AddQuoteTarget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quote = null,}) {
  return _then(AddQuoteEditingQuote(
null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as Quote,
  ));
}

/// Create a copy of AddQuoteTarget
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuoteCopyWith<$Res> get quote {
  
  return $QuoteCopyWith<$Res>(_self.quote, (value) {
    return _then(_self.copyWith(quote: value));
  });
}
}

/// @nodoc


class AddQuoteMissing implements AddQuoteTarget {
  const AddQuoteMissing();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddQuoteMissing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddQuoteTarget.missing()';
}


}




/// @nodoc


class AddQuoteUnavailable implements AddQuoteTarget {
  const AddQuoteUnavailable(this.failure);
  

 final  QuotesFailure failure;

/// Create a copy of AddQuoteTarget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddQuoteUnavailableCopyWith<AddQuoteUnavailable> get copyWith => _$AddQuoteUnavailableCopyWithImpl<AddQuoteUnavailable>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddQuoteUnavailable&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'AddQuoteTarget.unavailable(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AddQuoteUnavailableCopyWith<$Res> implements $AddQuoteTargetCopyWith<$Res> {
  factory $AddQuoteUnavailableCopyWith(AddQuoteUnavailable value, $Res Function(AddQuoteUnavailable) _then) = _$AddQuoteUnavailableCopyWithImpl;
@useResult
$Res call({
 QuotesFailure failure
});


$QuotesFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$AddQuoteUnavailableCopyWithImpl<$Res>
    implements $AddQuoteUnavailableCopyWith<$Res> {
  _$AddQuoteUnavailableCopyWithImpl(this._self, this._then);

  final AddQuoteUnavailable _self;
  final $Res Function(AddQuoteUnavailable) _then;

/// Create a copy of AddQuoteTarget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(AddQuoteUnavailable(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as QuotesFailure,
  ));
}

/// Create a copy of AddQuoteTarget
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuotesFailureCopyWith<$Res> get failure {
  
  return $QuotesFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc
mixin _$AddQuoteStatus {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddQuoteStatus);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddQuoteStatus()';
}


}

/// @nodoc
class $AddQuoteStatusCopyWith<$Res>  {
$AddQuoteStatusCopyWith(AddQuoteStatus _, $Res Function(AddQuoteStatus) __);
}


/// Adds pattern-matching-related methods to [AddQuoteStatus].
extension AddQuoteStatusPatterns on AddQuoteStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AddQuoteEditing value)?  editing,TResult Function( AddQuoteSaving value)?  saving,TResult Function( AddQuoteDone value)?  saved,TResult Function( AddQuoteFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AddQuoteEditing() when editing != null:
return editing(_that);case AddQuoteSaving() when saving != null:
return saving(_that);case AddQuoteDone() when saved != null:
return saved(_that);case AddQuoteFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AddQuoteEditing value)  editing,required TResult Function( AddQuoteSaving value)  saving,required TResult Function( AddQuoteDone value)  saved,required TResult Function( AddQuoteFailed value)  failed,}){
final _that = this;
switch (_that) {
case AddQuoteEditing():
return editing(_that);case AddQuoteSaving():
return saving(_that);case AddQuoteDone():
return saved(_that);case AddQuoteFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AddQuoteEditing value)?  editing,TResult? Function( AddQuoteSaving value)?  saving,TResult? Function( AddQuoteDone value)?  saved,TResult? Function( AddQuoteFailed value)?  failed,}){
final _that = this;
switch (_that) {
case AddQuoteEditing() when editing != null:
return editing(_that);case AddQuoteSaving() when saving != null:
return saving(_that);case AddQuoteDone() when saved != null:
return saved(_that);case AddQuoteFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  editing,TResult Function()?  saving,TResult Function( Quote quote)?  saved,TResult Function( QuotesFailure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AddQuoteEditing() when editing != null:
return editing();case AddQuoteSaving() when saving != null:
return saving();case AddQuoteDone() when saved != null:
return saved(_that.quote);case AddQuoteFailed() when failed != null:
return failed(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  editing,required TResult Function()  saving,required TResult Function( Quote quote)  saved,required TResult Function( QuotesFailure failure)  failed,}) {final _that = this;
switch (_that) {
case AddQuoteEditing():
return editing();case AddQuoteSaving():
return saving();case AddQuoteDone():
return saved(_that.quote);case AddQuoteFailed():
return failed(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  editing,TResult? Function()?  saving,TResult? Function( Quote quote)?  saved,TResult? Function( QuotesFailure failure)?  failed,}) {final _that = this;
switch (_that) {
case AddQuoteEditing() when editing != null:
return editing();case AddQuoteSaving() when saving != null:
return saving();case AddQuoteDone() when saved != null:
return saved(_that.quote);case AddQuoteFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class AddQuoteEditing implements AddQuoteStatus {
  const AddQuoteEditing();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddQuoteEditing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddQuoteStatus.editing()';
}


}




/// @nodoc


class AddQuoteSaving implements AddQuoteStatus {
  const AddQuoteSaving();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddQuoteSaving);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddQuoteStatus.saving()';
}


}




/// @nodoc


class AddQuoteDone implements AddQuoteStatus {
  const AddQuoteDone(this.quote);
  

 final  Quote quote;

/// Create a copy of AddQuoteStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddQuoteDoneCopyWith<AddQuoteDone> get copyWith => _$AddQuoteDoneCopyWithImpl<AddQuoteDone>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddQuoteDone&&(identical(other.quote, quote) || other.quote == quote));
}


@override
int get hashCode {
    return Object.hash(runtimeType,quote);
}

@override
String toString() {
    return 'AddQuoteStatus.saved(quote: $quote)';
}


}

/// @nodoc
abstract mixin class $AddQuoteDoneCopyWith<$Res> implements $AddQuoteStatusCopyWith<$Res> {
  factory $AddQuoteDoneCopyWith(AddQuoteDone value, $Res Function(AddQuoteDone) _then) = _$AddQuoteDoneCopyWithImpl;
@useResult
$Res call({
 Quote quote
});


$QuoteCopyWith<$Res> get quote;

}
/// @nodoc
class _$AddQuoteDoneCopyWithImpl<$Res>
    implements $AddQuoteDoneCopyWith<$Res> {
  _$AddQuoteDoneCopyWithImpl(this._self, this._then);

  final AddQuoteDone _self;
  final $Res Function(AddQuoteDone) _then;

/// Create a copy of AddQuoteStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quote = null,}) {
  return _then(AddQuoteDone(
null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as Quote,
  ));
}

/// Create a copy of AddQuoteStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuoteCopyWith<$Res> get quote {
  
  return $QuoteCopyWith<$Res>(_self.quote, (value) {
    return _then(_self.copyWith(quote: value));
  });
}
}

/// @nodoc


class AddQuoteFailed implements AddQuoteStatus {
  const AddQuoteFailed(this.failure);
  

 final  QuotesFailure failure;

/// Create a copy of AddQuoteStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddQuoteFailedCopyWith<AddQuoteFailed> get copyWith => _$AddQuoteFailedCopyWithImpl<AddQuoteFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddQuoteFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'AddQuoteStatus.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AddQuoteFailedCopyWith<$Res> implements $AddQuoteStatusCopyWith<$Res> {
  factory $AddQuoteFailedCopyWith(AddQuoteFailed value, $Res Function(AddQuoteFailed) _then) = _$AddQuoteFailedCopyWithImpl;
@useResult
$Res call({
 QuotesFailure failure
});


$QuotesFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$AddQuoteFailedCopyWithImpl<$Res>
    implements $AddQuoteFailedCopyWith<$Res> {
  _$AddQuoteFailedCopyWithImpl(this._self, this._then);

  final AddQuoteFailed _self;
  final $Res Function(AddQuoteFailed) _then;

/// Create a copy of AddQuoteStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(AddQuoteFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as QuotesFailure,
  ));
}

/// Create a copy of AddQuoteStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuotesFailureCopyWith<$Res> get failure {
  
  return $QuotesFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
