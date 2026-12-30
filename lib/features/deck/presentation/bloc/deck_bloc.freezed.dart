// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deck_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeckEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeckEvent()';
}


}

/// @nodoc
class $DeckEventCopyWith<$Res>  {
$DeckEventCopyWith(DeckEvent _, $Res Function(DeckEvent) __);
}


/// Adds pattern-matching-related methods to [DeckEvent].
extension DeckEventPatterns on DeckEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DeckStarted value)?  started,TResult Function( DeckNext value)?  next,TResult Function( DeckShuffled value)?  shuffled,TResult Function( DeckFavoriteToggled value)?  favoriteToggled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DeckStarted() when started != null:
return started(_that);case DeckNext() when next != null:
return next(_that);case DeckShuffled() when shuffled != null:
return shuffled(_that);case DeckFavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DeckStarted value)  started,required TResult Function( DeckNext value)  next,required TResult Function( DeckShuffled value)  shuffled,required TResult Function( DeckFavoriteToggled value)  favoriteToggled,}){
final _that = this;
switch (_that) {
case DeckStarted():
return started(_that);case DeckNext():
return next(_that);case DeckShuffled():
return shuffled(_that);case DeckFavoriteToggled():
return favoriteToggled(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DeckStarted value)?  started,TResult? Function( DeckNext value)?  next,TResult? Function( DeckShuffled value)?  shuffled,TResult? Function( DeckFavoriteToggled value)?  favoriteToggled,}){
final _that = this;
switch (_that) {
case DeckStarted() when started != null:
return started(_that);case DeckNext() when next != null:
return next(_that);case DeckShuffled() when shuffled != null:
return shuffled(_that);case DeckFavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  next,TResult Function()?  shuffled,TResult Function( Quote quote)?  favoriteToggled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DeckStarted() when started != null:
return started();case DeckNext() when next != null:
return next();case DeckShuffled() when shuffled != null:
return shuffled();case DeckFavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that.quote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  next,required TResult Function()  shuffled,required TResult Function( Quote quote)  favoriteToggled,}) {final _that = this;
switch (_that) {
case DeckStarted():
return started();case DeckNext():
return next();case DeckShuffled():
return shuffled();case DeckFavoriteToggled():
return favoriteToggled(_that.quote);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  next,TResult? Function()?  shuffled,TResult? Function( Quote quote)?  favoriteToggled,}) {final _that = this;
switch (_that) {
case DeckStarted() when started != null:
return started();case DeckNext() when next != null:
return next();case DeckShuffled() when shuffled != null:
return shuffled();case DeckFavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that.quote);case _:
  return null;

}
}

}

/// @nodoc


class DeckStarted implements DeckEvent {
  const DeckStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeckEvent.started()';
}


}




/// @nodoc


class DeckNext implements DeckEvent {
  const DeckNext();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckNext);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeckEvent.next()';
}


}




/// @nodoc


class DeckShuffled implements DeckEvent {
  const DeckShuffled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckShuffled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeckEvent.shuffled()';
}


}




/// @nodoc


class DeckFavoriteToggled implements DeckEvent {
  const DeckFavoriteToggled(this.quote);
  

 final  Quote quote;

/// Create a copy of DeckEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeckFavoriteToggledCopyWith<DeckFavoriteToggled> get copyWith => _$DeckFavoriteToggledCopyWithImpl<DeckFavoriteToggled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckFavoriteToggled&&(identical(other.quote, quote) || other.quote == quote));
}


@override
int get hashCode {
    return Object.hash(runtimeType,quote);
}

@override
String toString() {
    return 'DeckEvent.favoriteToggled(quote: $quote)';
}


}

/// @nodoc
abstract mixin class $DeckFavoriteToggledCopyWith<$Res> implements $DeckEventCopyWith<$Res> {
  factory $DeckFavoriteToggledCopyWith(DeckFavoriteToggled value, $Res Function(DeckFavoriteToggled) _then) = _$DeckFavoriteToggledCopyWithImpl;
@useResult
$Res call({
 Quote quote
});


$QuoteCopyWith<$Res> get quote;

}
/// @nodoc
class _$DeckFavoriteToggledCopyWithImpl<$Res>
    implements $DeckFavoriteToggledCopyWith<$Res> {
  _$DeckFavoriteToggledCopyWithImpl(this._self, this._then);

  final DeckFavoriteToggled _self;
  final $Res Function(DeckFavoriteToggled) _then;

/// Create a copy of DeckEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quote = null,}) {
  return _then(DeckFavoriteToggled(
null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as Quote,
  ));
}

/// Create a copy of DeckEvent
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
mixin _$DeckState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeckState()';
}


}

/// @nodoc
class $DeckStateCopyWith<$Res>  {
$DeckStateCopyWith(DeckState _, $Res Function(DeckState) __);
}


/// Adds pattern-matching-related methods to [DeckState].
extension DeckStatePatterns on DeckState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DeckLoading value)?  loading,TResult Function( DeckEmpty value)?  empty,TResult Function( DeckReady value)?  ready,TResult Function( DeckError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DeckLoading() when loading != null:
return loading(_that);case DeckEmpty() when empty != null:
return empty(_that);case DeckReady() when ready != null:
return ready(_that);case DeckError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DeckLoading value)  loading,required TResult Function( DeckEmpty value)  empty,required TResult Function( DeckReady value)  ready,required TResult Function( DeckError value)  error,}){
final _that = this;
switch (_that) {
case DeckLoading():
return loading(_that);case DeckEmpty():
return empty(_that);case DeckReady():
return ready(_that);case DeckError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DeckLoading value)?  loading,TResult? Function( DeckEmpty value)?  empty,TResult? Function( DeckReady value)?  ready,TResult? Function( DeckError value)?  error,}){
final _that = this;
switch (_that) {
case DeckLoading() when loading != null:
return loading(_that);case DeckEmpty() when empty != null:
return empty(_that);case DeckReady() when ready != null:
return ready(_that);case DeckError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( int saved)?  empty,TResult Function( NonEmptyList<Quote> cards,  int position,  int saved,  CalendarDate today,  PeopleDirectory people,  Option<DeckFailure> problem)?  ready,TResult Function( DeckFailure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DeckLoading() when loading != null:
return loading();case DeckEmpty() when empty != null:
return empty(_that.saved);case DeckReady() when ready != null:
return ready(_that.cards,_that.position,_that.saved,_that.today,_that.people,_that.problem);case DeckError() when error != null:
return error(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( int saved)  empty,required TResult Function( NonEmptyList<Quote> cards,  int position,  int saved,  CalendarDate today,  PeopleDirectory people,  Option<DeckFailure> problem)  ready,required TResult Function( DeckFailure failure)  error,}) {final _that = this;
switch (_that) {
case DeckLoading():
return loading();case DeckEmpty():
return empty(_that.saved);case DeckReady():
return ready(_that.cards,_that.position,_that.saved,_that.today,_that.people,_that.problem);case DeckError():
return error(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( int saved)?  empty,TResult? Function( NonEmptyList<Quote> cards,  int position,  int saved,  CalendarDate today,  PeopleDirectory people,  Option<DeckFailure> problem)?  ready,TResult? Function( DeckFailure failure)?  error,}) {final _that = this;
switch (_that) {
case DeckLoading() when loading != null:
return loading();case DeckEmpty() when empty != null:
return empty(_that.saved);case DeckReady() when ready != null:
return ready(_that.cards,_that.position,_that.saved,_that.today,_that.people,_that.problem);case DeckError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class DeckLoading implements DeckState {
  const DeckLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeckState.loading()';
}


}




/// @nodoc


class DeckEmpty implements DeckState {
  const DeckEmpty({required this.saved});
  

 final  int saved;

/// Create a copy of DeckState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeckEmptyCopyWith<DeckEmpty> get copyWith => _$DeckEmptyCopyWithImpl<DeckEmpty>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckEmpty&&(identical(other.saved, saved) || other.saved == saved));
}


@override
int get hashCode {
    return Object.hash(runtimeType,saved);
}

@override
String toString() {
    return 'DeckState.empty(saved: $saved)';
}


}

/// @nodoc
abstract mixin class $DeckEmptyCopyWith<$Res> implements $DeckStateCopyWith<$Res> {
  factory $DeckEmptyCopyWith(DeckEmpty value, $Res Function(DeckEmpty) _then) = _$DeckEmptyCopyWithImpl;
@useResult
$Res call({
 int saved
});




}
/// @nodoc
class _$DeckEmptyCopyWithImpl<$Res>
    implements $DeckEmptyCopyWith<$Res> {
  _$DeckEmptyCopyWithImpl(this._self, this._then);

  final DeckEmpty _self;
  final $Res Function(DeckEmpty) _then;

/// Create a copy of DeckState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? saved = null,}) {
  return _then(DeckEmpty(
saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class DeckReady implements DeckState {
  const DeckReady({required this.cards, required this.position, required this.saved, required this.today, this.people = PeopleDirectory.empty, this.problem = const None()});
  

 final  NonEmptyList<Quote> cards;
 final  int position;
 final  int saved;
 final  CalendarDate today;
@JsonKey() final  PeopleDirectory people;
@JsonKey() final  Option<DeckFailure> problem;

/// Create a copy of DeckState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeckReadyCopyWith<DeckReady> get copyWith => _$DeckReadyCopyWithImpl<DeckReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckReady&&(identical(other.cards, cards) || other.cards == cards)&&(identical(other.position, position) || other.position == position)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.today, today) || other.today == today)&&(identical(other.people, people) || other.people == people)&&(identical(other.problem, problem) || other.problem == problem));
}


@override
int get hashCode {
    return Object.hash(runtimeType,cards,position,saved,today,people,problem);
}

@override
String toString() {
    return 'DeckState.ready(cards: $cards, position: $position, saved: $saved, today: $today, people: $people, problem: $problem)';
}


}

/// @nodoc
abstract mixin class $DeckReadyCopyWith<$Res> implements $DeckStateCopyWith<$Res> {
  factory $DeckReadyCopyWith(DeckReady value, $Res Function(DeckReady) _then) = _$DeckReadyCopyWithImpl;
@useResult
$Res call({
 NonEmptyList<Quote> cards, int position, int saved, CalendarDate today, PeopleDirectory people, Option<DeckFailure> problem
});


$PeopleDirectoryCopyWith<$Res> get people;

}
/// @nodoc
class _$DeckReadyCopyWithImpl<$Res>
    implements $DeckReadyCopyWith<$Res> {
  _$DeckReadyCopyWithImpl(this._self, this._then);

  final DeckReady _self;
  final $Res Function(DeckReady) _then;

/// Create a copy of DeckState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? cards = null,Object? position = null,Object? saved = null,Object? today = null,Object? people = null,Object? problem = null,}) {
  return _then(DeckReady(
cards: null == cards ? _self.cards : cards // ignore: cast_nullable_to_non_nullable
as NonEmptyList<Quote>,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as int,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as CalendarDate,people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as PeopleDirectory,problem: null == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as Option<DeckFailure>,
  ));
}

/// Create a copy of DeckState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeopleDirectoryCopyWith<$Res> get people {
  
  return $PeopleDirectoryCopyWith<$Res>(_self.people, (value) {
    return _then(_self.copyWith(people: value));
  });
}
}

/// @nodoc


class DeckError implements DeckState {
  const DeckError(this.failure);
  

 final  DeckFailure failure;

/// Create a copy of DeckState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeckErrorCopyWith<DeckError> get copyWith => _$DeckErrorCopyWithImpl<DeckError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'DeckState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $DeckErrorCopyWith<$Res> implements $DeckStateCopyWith<$Res> {
  factory $DeckErrorCopyWith(DeckError value, $Res Function(DeckError) _then) = _$DeckErrorCopyWithImpl;
@useResult
$Res call({
 DeckFailure failure
});


$DeckFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$DeckErrorCopyWithImpl<$Res>
    implements $DeckErrorCopyWith<$Res> {
  _$DeckErrorCopyWithImpl(this._self, this._then);

  final DeckError _self;
  final $Res Function(DeckError) _then;

/// Create a copy of DeckState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(DeckError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as DeckFailure,
  ));
}

/// Create a copy of DeckState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeckFailureCopyWith<$Res> get failure {
  
  return $DeckFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
