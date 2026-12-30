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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( NewQuote quote)?  saved,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AddQuoteStarted() when started != null:
return started();case AddQuoteSaved() when saved != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( NewQuote quote)  saved,}) {final _that = this;
switch (_that) {
case AddQuoteStarted():
return started();case AddQuoteSaved():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( NewQuote quote)?  saved,}) {final _that = this;
switch (_that) {
case AddQuoteStarted() when started != null:
return started();case AddQuoteSaved() when saved != null:
return saved(_that.quote);case _:
  return null;

}
}

}

/// @nodoc


class AddQuoteStarted implements AddQuoteEvent {
  const AddQuoteStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddQuoteStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddQuoteEvent.started()';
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

 List<PersonName> get recentSpeakers; PeopleDirectory get people; AddQuoteStatus get status;
/// Create a copy of AddQuoteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddQuoteStateCopyWith<AddQuoteState> get copyWith => _$AddQuoteStateCopyWithImpl<AddQuoteState>(this as AddQuoteState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AddQuoteState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddQuoteState&&const DeepCollectionEquality().equals(other.recentSpeakers, _this.recentSpeakers)&&(identical(other.people, _this.people) || other.people == _this.people)&&(identical(other.status, _this.status) || other.status == _this.status));
}


@override
int get hashCode {
  final _this = this as AddQuoteState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.recentSpeakers),_this.people,_this.status);
}

@override
String toString() {
  final _this = this as AddQuoteState;
  return 'AddQuoteState(recentSpeakers: ${_this.recentSpeakers}, people: ${_this.people}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $AddQuoteStateCopyWith<$Res>  {
  factory $AddQuoteStateCopyWith(AddQuoteState value, $Res Function(AddQuoteState) _then) = _$AddQuoteStateCopyWithImpl;
@useResult
$Res call({
 List<PersonName> recentSpeakers, PeopleDirectory people, AddQuoteStatus status
});


$PeopleDirectoryCopyWith<$Res> get people;$AddQuoteStatusCopyWith<$Res> get status;

}
/// @nodoc
class _$AddQuoteStateCopyWithImpl<$Res>
    implements $AddQuoteStateCopyWith<$Res> {
  _$AddQuoteStateCopyWithImpl(this._self, this._then);

  final AddQuoteState _self;
  final $Res Function(AddQuoteState) _then;

/// Create a copy of AddQuoteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recentSpeakers = null,Object? people = null,Object? status = null,}) {
  return _then(AddQuoteState(
recentSpeakers: null == recentSpeakers ? _self.recentSpeakers : recentSpeakers // ignore: cast_nullable_to_non_nullable
as List<PersonName>,people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as PeopleDirectory,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AddQuoteStatus,
  ));
}
/// Create a copy of AddQuoteState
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PersonName> recentSpeakers,  PeopleDirectory people,  AddQuoteStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddQuoteState() when $default != null:
return $default(_that.recentSpeakers,_that.people,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PersonName> recentSpeakers,  PeopleDirectory people,  AddQuoteStatus status)  $default,) {final _that = this;
switch (_that) {
case _AddQuoteState():
return $default(_that.recentSpeakers,_that.people,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PersonName> recentSpeakers,  PeopleDirectory people,  AddQuoteStatus status)?  $default,) {final _that = this;
switch (_that) {
case _AddQuoteState() when $default != null:
return $default(_that.recentSpeakers,_that.people,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _AddQuoteState implements AddQuoteState {
  const _AddQuoteState({ List<PersonName> recentSpeakers = const [], this.people = PeopleDirectory.empty, this.status = const AddQuoteStatus.editing()}): _recentSpeakers = recentSpeakers;
  

 final  List<PersonName> _recentSpeakers;
@override@JsonKey() List<PersonName> get recentSpeakers {
  if (_recentSpeakers is EqualUnmodifiableListView) return _recentSpeakers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentSpeakers);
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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddQuoteState&&const DeepCollectionEquality().equals(other.recentSpeakers, _recentSpeakers)&&(identical(other.people, people) || other.people == people)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_recentSpeakers),people,status);
}

@override
String toString() {
    return 'AddQuoteState(recentSpeakers: $recentSpeakers, people: $people, status: $status)';
}


}

/// @nodoc
abstract mixin class _$AddQuoteStateCopyWith<$Res> implements $AddQuoteStateCopyWith<$Res> {
  factory _$AddQuoteStateCopyWith(_AddQuoteState value, $Res Function(_AddQuoteState) _then) = __$AddQuoteStateCopyWithImpl;
@override @useResult
$Res call({
 List<PersonName> recentSpeakers, PeopleDirectory people, AddQuoteStatus status
});


@override $PeopleDirectoryCopyWith<$Res> get people;@override $AddQuoteStatusCopyWith<$Res> get status;

}
/// @nodoc
class __$AddQuoteStateCopyWithImpl<$Res>
    implements _$AddQuoteStateCopyWith<$Res> {
  __$AddQuoteStateCopyWithImpl(this._self, this._then);

  final _AddQuoteState _self;
  final $Res Function(_AddQuoteState) _then;

/// Create a copy of AddQuoteState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recentSpeakers = null,Object? people = null,Object? status = null,}) {
  return _then(_AddQuoteState(
recentSpeakers: null == recentSpeakers ? _self._recentSpeakers : recentSpeakers // ignore: cast_nullable_to_non_nullable
as List<PersonName>,people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as PeopleDirectory,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AddQuoteStatus,
  ));
}

/// Create a copy of AddQuoteState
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
