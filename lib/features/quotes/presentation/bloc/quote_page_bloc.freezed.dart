// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quote_page_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuotePageEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotePageEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'QuotePageEvent()';
}


}

/// @nodoc
class $QuotePageEventCopyWith<$Res>  {
$QuotePageEventCopyWith(QuotePageEvent _, $Res Function(QuotePageEvent) __);
}


/// Adds pattern-matching-related methods to [QuotePageEvent].
extension QuotePageEventPatterns on QuotePageEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( QuotePageStarted value)?  started,TResult Function( QuotePageFavoriteToggled value)?  favoriteToggled,TResult Function( QuotePageDeleted value)?  deleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case QuotePageStarted() when started != null:
return started(_that);case QuotePageFavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that);case QuotePageDeleted() when deleted != null:
return deleted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( QuotePageStarted value)  started,required TResult Function( QuotePageFavoriteToggled value)  favoriteToggled,required TResult Function( QuotePageDeleted value)  deleted,}){
final _that = this;
switch (_that) {
case QuotePageStarted():
return started(_that);case QuotePageFavoriteToggled():
return favoriteToggled(_that);case QuotePageDeleted():
return deleted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( QuotePageStarted value)?  started,TResult? Function( QuotePageFavoriteToggled value)?  favoriteToggled,TResult? Function( QuotePageDeleted value)?  deleted,}){
final _that = this;
switch (_that) {
case QuotePageStarted() when started != null:
return started(_that);case QuotePageFavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that);case QuotePageDeleted() when deleted != null:
return deleted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( Quote quote)?  favoriteToggled,TResult Function( Quote quote)?  deleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case QuotePageStarted() when started != null:
return started();case QuotePageFavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that.quote);case QuotePageDeleted() when deleted != null:
return deleted(_that.quote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( Quote quote)  favoriteToggled,required TResult Function( Quote quote)  deleted,}) {final _that = this;
switch (_that) {
case QuotePageStarted():
return started();case QuotePageFavoriteToggled():
return favoriteToggled(_that.quote);case QuotePageDeleted():
return deleted(_that.quote);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( Quote quote)?  favoriteToggled,TResult? Function( Quote quote)?  deleted,}) {final _that = this;
switch (_that) {
case QuotePageStarted() when started != null:
return started();case QuotePageFavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that.quote);case QuotePageDeleted() when deleted != null:
return deleted(_that.quote);case _:
  return null;

}
}

}

/// @nodoc


class QuotePageStarted implements QuotePageEvent {
  const QuotePageStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotePageStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'QuotePageEvent.started()';
}


}




/// @nodoc


class QuotePageFavoriteToggled implements QuotePageEvent {
  const QuotePageFavoriteToggled(this.quote);
  

 final  Quote quote;

/// Create a copy of QuotePageEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuotePageFavoriteToggledCopyWith<QuotePageFavoriteToggled> get copyWith => _$QuotePageFavoriteToggledCopyWithImpl<QuotePageFavoriteToggled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotePageFavoriteToggled&&(identical(other.quote, quote) || other.quote == quote));
}


@override
int get hashCode {
    return Object.hash(runtimeType,quote);
}

@override
String toString() {
    return 'QuotePageEvent.favoriteToggled(quote: $quote)';
}


}

/// @nodoc
abstract mixin class $QuotePageFavoriteToggledCopyWith<$Res> implements $QuotePageEventCopyWith<$Res> {
  factory $QuotePageFavoriteToggledCopyWith(QuotePageFavoriteToggled value, $Res Function(QuotePageFavoriteToggled) _then) = _$QuotePageFavoriteToggledCopyWithImpl;
@useResult
$Res call({
 Quote quote
});


$QuoteCopyWith<$Res> get quote;

}
/// @nodoc
class _$QuotePageFavoriteToggledCopyWithImpl<$Res>
    implements $QuotePageFavoriteToggledCopyWith<$Res> {
  _$QuotePageFavoriteToggledCopyWithImpl(this._self, this._then);

  final QuotePageFavoriteToggled _self;
  final $Res Function(QuotePageFavoriteToggled) _then;

/// Create a copy of QuotePageEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quote = null,}) {
  return _then(QuotePageFavoriteToggled(
null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as Quote,
  ));
}

/// Create a copy of QuotePageEvent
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


class QuotePageDeleted implements QuotePageEvent {
  const QuotePageDeleted(this.quote);
  

 final  Quote quote;

/// Create a copy of QuotePageEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuotePageDeletedCopyWith<QuotePageDeleted> get copyWith => _$QuotePageDeletedCopyWithImpl<QuotePageDeleted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotePageDeleted&&(identical(other.quote, quote) || other.quote == quote));
}


@override
int get hashCode {
    return Object.hash(runtimeType,quote);
}

@override
String toString() {
    return 'QuotePageEvent.deleted(quote: $quote)';
}


}

/// @nodoc
abstract mixin class $QuotePageDeletedCopyWith<$Res> implements $QuotePageEventCopyWith<$Res> {
  factory $QuotePageDeletedCopyWith(QuotePageDeleted value, $Res Function(QuotePageDeleted) _then) = _$QuotePageDeletedCopyWithImpl;
@useResult
$Res call({
 Quote quote
});


$QuoteCopyWith<$Res> get quote;

}
/// @nodoc
class _$QuotePageDeletedCopyWithImpl<$Res>
    implements $QuotePageDeletedCopyWith<$Res> {
  _$QuotePageDeletedCopyWithImpl(this._self, this._then);

  final QuotePageDeleted _self;
  final $Res Function(QuotePageDeleted) _then;

/// Create a copy of QuotePageEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quote = null,}) {
  return _then(QuotePageDeleted(
null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as Quote,
  ));
}

/// Create a copy of QuotePageEvent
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
mixin _$QuotePageState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotePageState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'QuotePageState()';
}


}

/// @nodoc
class $QuotePageStateCopyWith<$Res>  {
$QuotePageStateCopyWith(QuotePageState _, $Res Function(QuotePageState) __);
}


/// Adds pattern-matching-related methods to [QuotePageState].
extension QuotePageStatePatterns on QuotePageState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( QuotePageLoading value)?  loading,TResult Function( QuotePageReady value)?  ready,TResult Function( QuotePageDeletedState value)?  deleted,TResult Function( QuotePageError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case QuotePageLoading() when loading != null:
return loading(_that);case QuotePageReady() when ready != null:
return ready(_that);case QuotePageDeletedState() when deleted != null:
return deleted(_that);case QuotePageError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( QuotePageLoading value)  loading,required TResult Function( QuotePageReady value)  ready,required TResult Function( QuotePageDeletedState value)  deleted,required TResult Function( QuotePageError value)  error,}){
final _that = this;
switch (_that) {
case QuotePageLoading():
return loading(_that);case QuotePageReady():
return ready(_that);case QuotePageDeletedState():
return deleted(_that);case QuotePageError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( QuotePageLoading value)?  loading,TResult? Function( QuotePageReady value)?  ready,TResult? Function( QuotePageDeletedState value)?  deleted,TResult? Function( QuotePageError value)?  error,}){
final _that = this;
switch (_that) {
case QuotePageLoading() when loading != null:
return loading(_that);case QuotePageReady() when ready != null:
return ready(_that);case QuotePageDeletedState() when deleted != null:
return deleted(_that);case QuotePageError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<Quote> quotes,  PeopleDirectory people,  Option<QuotesFailure> problem)?  ready,TResult Function()?  deleted,TResult Function( QuotesFailure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case QuotePageLoading() when loading != null:
return loading();case QuotePageReady() when ready != null:
return ready(_that.quotes,_that.people,_that.problem);case QuotePageDeletedState() when deleted != null:
return deleted();case QuotePageError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<Quote> quotes,  PeopleDirectory people,  Option<QuotesFailure> problem)  ready,required TResult Function()  deleted,required TResult Function( QuotesFailure failure)  error,}) {final _that = this;
switch (_that) {
case QuotePageLoading():
return loading();case QuotePageReady():
return ready(_that.quotes,_that.people,_that.problem);case QuotePageDeletedState():
return deleted();case QuotePageError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<Quote> quotes,  PeopleDirectory people,  Option<QuotesFailure> problem)?  ready,TResult? Function()?  deleted,TResult? Function( QuotesFailure failure)?  error,}) {final _that = this;
switch (_that) {
case QuotePageLoading() when loading != null:
return loading();case QuotePageReady() when ready != null:
return ready(_that.quotes,_that.people,_that.problem);case QuotePageDeletedState() when deleted != null:
return deleted();case QuotePageError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class QuotePageLoading implements QuotePageState {
  const QuotePageLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotePageLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'QuotePageState.loading()';
}


}




/// @nodoc


class QuotePageReady implements QuotePageState {
  const QuotePageReady({required  List<Quote> quotes, this.people = PeopleDirectory.empty, this.problem = const None()}): _quotes = quotes;
  

 final  List<Quote> _quotes;
 List<Quote> get quotes {
  if (_quotes is EqualUnmodifiableListView) return _quotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_quotes);
}

@JsonKey() final  PeopleDirectory people;
@JsonKey() final  Option<QuotesFailure> problem;

/// Create a copy of QuotePageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuotePageReadyCopyWith<QuotePageReady> get copyWith => _$QuotePageReadyCopyWithImpl<QuotePageReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotePageReady&&const DeepCollectionEquality().equals(other.quotes, _quotes)&&(identical(other.people, people) || other.people == people)&&(identical(other.problem, problem) || other.problem == problem));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_quotes),people,problem);
}

@override
String toString() {
    return 'QuotePageState.ready(quotes: $quotes, people: $people, problem: $problem)';
}


}

/// @nodoc
abstract mixin class $QuotePageReadyCopyWith<$Res> implements $QuotePageStateCopyWith<$Res> {
  factory $QuotePageReadyCopyWith(QuotePageReady value, $Res Function(QuotePageReady) _then) = _$QuotePageReadyCopyWithImpl;
@useResult
$Res call({
 List<Quote> quotes, PeopleDirectory people, Option<QuotesFailure> problem
});


$PeopleDirectoryCopyWith<$Res> get people;

}
/// @nodoc
class _$QuotePageReadyCopyWithImpl<$Res>
    implements $QuotePageReadyCopyWith<$Res> {
  _$QuotePageReadyCopyWithImpl(this._self, this._then);

  final QuotePageReady _self;
  final $Res Function(QuotePageReady) _then;

/// Create a copy of QuotePageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quotes = null,Object? people = null,Object? problem = null,}) {
  return _then(QuotePageReady(
quotes: null == quotes ? _self._quotes : quotes // ignore: cast_nullable_to_non_nullable
as List<Quote>,people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as PeopleDirectory,problem: null == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as Option<QuotesFailure>,
  ));
}

/// Create a copy of QuotePageState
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


class QuotePageDeletedState implements QuotePageState {
  const QuotePageDeletedState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotePageDeletedState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'QuotePageState.deleted()';
}


}




/// @nodoc


class QuotePageError implements QuotePageState {
  const QuotePageError(this.failure);
  

 final  QuotesFailure failure;

/// Create a copy of QuotePageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuotePageErrorCopyWith<QuotePageError> get copyWith => _$QuotePageErrorCopyWithImpl<QuotePageError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotePageError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'QuotePageState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $QuotePageErrorCopyWith<$Res> implements $QuotePageStateCopyWith<$Res> {
  factory $QuotePageErrorCopyWith(QuotePageError value, $Res Function(QuotePageError) _then) = _$QuotePageErrorCopyWithImpl;
@useResult
$Res call({
 QuotesFailure failure
});


$QuotesFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$QuotePageErrorCopyWithImpl<$Res>
    implements $QuotePageErrorCopyWith<$Res> {
  _$QuotePageErrorCopyWithImpl(this._self, this._then);

  final QuotePageError _self;
  final $Res Function(QuotePageError) _then;

/// Create a copy of QuotePageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(QuotePageError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as QuotesFailure,
  ));
}

/// Create a copy of QuotePageState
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
