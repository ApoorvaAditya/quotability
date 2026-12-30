// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotes_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuotesEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'QuotesEvent()';
}


}

/// @nodoc
class $QuotesEventCopyWith<$Res>  {
$QuotesEventCopyWith(QuotesEvent _, $Res Function(QuotesEvent) __);
}


/// Adds pattern-matching-related methods to [QuotesEvent].
extension QuotesEventPatterns on QuotesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( QuotesStarted value)?  started,TResult Function( QuotesSearchChanged value)?  searchChanged,TResult Function( QuotesFavoriteToggled value)?  favoriteToggled,TResult Function( QuotesDeleted value)?  deleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case QuotesStarted() when started != null:
return started(_that);case QuotesSearchChanged() when searchChanged != null:
return searchChanged(_that);case QuotesFavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that);case QuotesDeleted() when deleted != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( QuotesStarted value)  started,required TResult Function( QuotesSearchChanged value)  searchChanged,required TResult Function( QuotesFavoriteToggled value)  favoriteToggled,required TResult Function( QuotesDeleted value)  deleted,}){
final _that = this;
switch (_that) {
case QuotesStarted():
return started(_that);case QuotesSearchChanged():
return searchChanged(_that);case QuotesFavoriteToggled():
return favoriteToggled(_that);case QuotesDeleted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( QuotesStarted value)?  started,TResult? Function( QuotesSearchChanged value)?  searchChanged,TResult? Function( QuotesFavoriteToggled value)?  favoriteToggled,TResult? Function( QuotesDeleted value)?  deleted,}){
final _that = this;
switch (_that) {
case QuotesStarted() when started != null:
return started(_that);case QuotesSearchChanged() when searchChanged != null:
return searchChanged(_that);case QuotesFavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that);case QuotesDeleted() when deleted != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String text)?  searchChanged,TResult Function( Quote quote)?  favoriteToggled,TResult Function( Quote quote)?  deleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case QuotesStarted() when started != null:
return started();case QuotesSearchChanged() when searchChanged != null:
return searchChanged(_that.text);case QuotesFavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that.quote);case QuotesDeleted() when deleted != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String text)  searchChanged,required TResult Function( Quote quote)  favoriteToggled,required TResult Function( Quote quote)  deleted,}) {final _that = this;
switch (_that) {
case QuotesStarted():
return started();case QuotesSearchChanged():
return searchChanged(_that.text);case QuotesFavoriteToggled():
return favoriteToggled(_that.quote);case QuotesDeleted():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String text)?  searchChanged,TResult? Function( Quote quote)?  favoriteToggled,TResult? Function( Quote quote)?  deleted,}) {final _that = this;
switch (_that) {
case QuotesStarted() when started != null:
return started();case QuotesSearchChanged() when searchChanged != null:
return searchChanged(_that.text);case QuotesFavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that.quote);case QuotesDeleted() when deleted != null:
return deleted(_that.quote);case _:
  return null;

}
}

}

/// @nodoc


class QuotesStarted implements QuotesEvent {
  const QuotesStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotesStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'QuotesEvent.started()';
}


}




/// @nodoc


class QuotesSearchChanged implements QuotesEvent {
  const QuotesSearchChanged(this.text);
  

 final  String text;

/// Create a copy of QuotesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuotesSearchChangedCopyWith<QuotesSearchChanged> get copyWith => _$QuotesSearchChangedCopyWithImpl<QuotesSearchChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotesSearchChanged&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text);
}

@override
String toString() {
    return 'QuotesEvent.searchChanged(text: $text)';
}


}

/// @nodoc
abstract mixin class $QuotesSearchChangedCopyWith<$Res> implements $QuotesEventCopyWith<$Res> {
  factory $QuotesSearchChangedCopyWith(QuotesSearchChanged value, $Res Function(QuotesSearchChanged) _then) = _$QuotesSearchChangedCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$QuotesSearchChangedCopyWithImpl<$Res>
    implements $QuotesSearchChangedCopyWith<$Res> {
  _$QuotesSearchChangedCopyWithImpl(this._self, this._then);

  final QuotesSearchChanged _self;
  final $Res Function(QuotesSearchChanged) _then;

/// Create a copy of QuotesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(QuotesSearchChanged(
null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class QuotesFavoriteToggled implements QuotesEvent {
  const QuotesFavoriteToggled(this.quote);
  

 final  Quote quote;

/// Create a copy of QuotesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuotesFavoriteToggledCopyWith<QuotesFavoriteToggled> get copyWith => _$QuotesFavoriteToggledCopyWithImpl<QuotesFavoriteToggled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotesFavoriteToggled&&(identical(other.quote, quote) || other.quote == quote));
}


@override
int get hashCode {
    return Object.hash(runtimeType,quote);
}

@override
String toString() {
    return 'QuotesEvent.favoriteToggled(quote: $quote)';
}


}

/// @nodoc
abstract mixin class $QuotesFavoriteToggledCopyWith<$Res> implements $QuotesEventCopyWith<$Res> {
  factory $QuotesFavoriteToggledCopyWith(QuotesFavoriteToggled value, $Res Function(QuotesFavoriteToggled) _then) = _$QuotesFavoriteToggledCopyWithImpl;
@useResult
$Res call({
 Quote quote
});


$QuoteCopyWith<$Res> get quote;

}
/// @nodoc
class _$QuotesFavoriteToggledCopyWithImpl<$Res>
    implements $QuotesFavoriteToggledCopyWith<$Res> {
  _$QuotesFavoriteToggledCopyWithImpl(this._self, this._then);

  final QuotesFavoriteToggled _self;
  final $Res Function(QuotesFavoriteToggled) _then;

/// Create a copy of QuotesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quote = null,}) {
  return _then(QuotesFavoriteToggled(
null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as Quote,
  ));
}

/// Create a copy of QuotesEvent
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


class QuotesDeleted implements QuotesEvent {
  const QuotesDeleted(this.quote);
  

 final  Quote quote;

/// Create a copy of QuotesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuotesDeletedCopyWith<QuotesDeleted> get copyWith => _$QuotesDeletedCopyWithImpl<QuotesDeleted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotesDeleted&&(identical(other.quote, quote) || other.quote == quote));
}


@override
int get hashCode {
    return Object.hash(runtimeType,quote);
}

@override
String toString() {
    return 'QuotesEvent.deleted(quote: $quote)';
}


}

/// @nodoc
abstract mixin class $QuotesDeletedCopyWith<$Res> implements $QuotesEventCopyWith<$Res> {
  factory $QuotesDeletedCopyWith(QuotesDeleted value, $Res Function(QuotesDeleted) _then) = _$QuotesDeletedCopyWithImpl;
@useResult
$Res call({
 Quote quote
});


$QuoteCopyWith<$Res> get quote;

}
/// @nodoc
class _$QuotesDeletedCopyWithImpl<$Res>
    implements $QuotesDeletedCopyWith<$Res> {
  _$QuotesDeletedCopyWithImpl(this._self, this._then);

  final QuotesDeleted _self;
  final $Res Function(QuotesDeleted) _then;

/// Create a copy of QuotesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quote = null,}) {
  return _then(QuotesDeleted(
null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as Quote,
  ));
}

/// Create a copy of QuotesEvent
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
mixin _$QuotesState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'QuotesState()';
}


}

/// @nodoc
class $QuotesStateCopyWith<$Res>  {
$QuotesStateCopyWith(QuotesState _, $Res Function(QuotesState) __);
}


/// Adds pattern-matching-related methods to [QuotesState].
extension QuotesStatePatterns on QuotesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( QuotesInitial value)?  initial,TResult Function( QuotesLoading value)?  loading,TResult Function( QuotesEmpty value)?  empty,TResult Function( QuotesLoaded value)?  loaded,TResult Function( QuotesError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case QuotesInitial() when initial != null:
return initial(_that);case QuotesLoading() when loading != null:
return loading(_that);case QuotesEmpty() when empty != null:
return empty(_that);case QuotesLoaded() when loaded != null:
return loaded(_that);case QuotesError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( QuotesInitial value)  initial,required TResult Function( QuotesLoading value)  loading,required TResult Function( QuotesEmpty value)  empty,required TResult Function( QuotesLoaded value)  loaded,required TResult Function( QuotesError value)  error,}){
final _that = this;
switch (_that) {
case QuotesInitial():
return initial(_that);case QuotesLoading():
return loading(_that);case QuotesEmpty():
return empty(_that);case QuotesLoaded():
return loaded(_that);case QuotesError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( QuotesInitial value)?  initial,TResult? Function( QuotesLoading value)?  loading,TResult? Function( QuotesEmpty value)?  empty,TResult? Function( QuotesLoaded value)?  loaded,TResult? Function( QuotesError value)?  error,}){
final _that = this;
switch (_that) {
case QuotesInitial() when initial != null:
return initial(_that);case QuotesLoading() when loading != null:
return loading(_that);case QuotesEmpty() when empty != null:
return empty(_that);case QuotesLoaded() when loaded != null:
return loaded(_that);case QuotesError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  empty,TResult Function( NonEmptyList<Quote> quotes,  SearchText query,  PeopleDirectory people,  Option<QuotesFailure> problem)?  loaded,TResult Function( QuotesFailure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case QuotesInitial() when initial != null:
return initial();case QuotesLoading() when loading != null:
return loading();case QuotesEmpty() when empty != null:
return empty();case QuotesLoaded() when loaded != null:
return loaded(_that.quotes,_that.query,_that.people,_that.problem);case QuotesError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  empty,required TResult Function( NonEmptyList<Quote> quotes,  SearchText query,  PeopleDirectory people,  Option<QuotesFailure> problem)  loaded,required TResult Function( QuotesFailure failure)  error,}) {final _that = this;
switch (_that) {
case QuotesInitial():
return initial();case QuotesLoading():
return loading();case QuotesEmpty():
return empty();case QuotesLoaded():
return loaded(_that.quotes,_that.query,_that.people,_that.problem);case QuotesError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  empty,TResult? Function( NonEmptyList<Quote> quotes,  SearchText query,  PeopleDirectory people,  Option<QuotesFailure> problem)?  loaded,TResult? Function( QuotesFailure failure)?  error,}) {final _that = this;
switch (_that) {
case QuotesInitial() when initial != null:
return initial();case QuotesLoading() when loading != null:
return loading();case QuotesEmpty() when empty != null:
return empty();case QuotesLoaded() when loaded != null:
return loaded(_that.quotes,_that.query,_that.people,_that.problem);case QuotesError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class QuotesInitial extends QuotesState {
  const QuotesInitial(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotesInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'QuotesState.initial()';
}


}




/// @nodoc


class QuotesLoading extends QuotesState {
  const QuotesLoading(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'QuotesState.loading()';
}


}




/// @nodoc


class QuotesEmpty extends QuotesState {
  const QuotesEmpty(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotesEmpty);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'QuotesState.empty()';
}


}




/// @nodoc


class QuotesLoaded extends QuotesState {
  const QuotesLoaded({required this.quotes, required this.query, this.people = PeopleDirectory.empty, this.problem = const None()}): super._();
  

 final  NonEmptyList<Quote> quotes;
 final  SearchText query;
@JsonKey() final  PeopleDirectory people;
@JsonKey() final  Option<QuotesFailure> problem;

/// Create a copy of QuotesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuotesLoadedCopyWith<QuotesLoaded> get copyWith => _$QuotesLoadedCopyWithImpl<QuotesLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotesLoaded&&(identical(other.quotes, quotes) || other.quotes == quotes)&&(identical(other.query, query) || other.query == query)&&(identical(other.people, people) || other.people == people)&&(identical(other.problem, problem) || other.problem == problem));
}


@override
int get hashCode {
    return Object.hash(runtimeType,quotes,query,people,problem);
}

@override
String toString() {
    return 'QuotesState.loaded(quotes: $quotes, query: $query, people: $people, problem: $problem)';
}


}

/// @nodoc
abstract mixin class $QuotesLoadedCopyWith<$Res> implements $QuotesStateCopyWith<$Res> {
  factory $QuotesLoadedCopyWith(QuotesLoaded value, $Res Function(QuotesLoaded) _then) = _$QuotesLoadedCopyWithImpl;
@useResult
$Res call({
 NonEmptyList<Quote> quotes, SearchText query, PeopleDirectory people, Option<QuotesFailure> problem
});


$PeopleDirectoryCopyWith<$Res> get people;

}
/// @nodoc
class _$QuotesLoadedCopyWithImpl<$Res>
    implements $QuotesLoadedCopyWith<$Res> {
  _$QuotesLoadedCopyWithImpl(this._self, this._then);

  final QuotesLoaded _self;
  final $Res Function(QuotesLoaded) _then;

/// Create a copy of QuotesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quotes = null,Object? query = null,Object? people = null,Object? problem = null,}) {
  return _then(QuotesLoaded(
quotes: null == quotes ? _self.quotes : quotes // ignore: cast_nullable_to_non_nullable
as NonEmptyList<Quote>,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as SearchText,people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as PeopleDirectory,problem: null == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as Option<QuotesFailure>,
  ));
}

/// Create a copy of QuotesState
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


class QuotesError extends QuotesState {
  const QuotesError(this.failure): super._();
  

 final  QuotesFailure failure;

/// Create a copy of QuotesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuotesErrorCopyWith<QuotesError> get copyWith => _$QuotesErrorCopyWithImpl<QuotesError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotesError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'QuotesState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $QuotesErrorCopyWith<$Res> implements $QuotesStateCopyWith<$Res> {
  factory $QuotesErrorCopyWith(QuotesError value, $Res Function(QuotesError) _then) = _$QuotesErrorCopyWithImpl;
@useResult
$Res call({
 QuotesFailure failure
});


$QuotesFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$QuotesErrorCopyWithImpl<$Res>
    implements $QuotesErrorCopyWith<$Res> {
  _$QuotesErrorCopyWithImpl(this._self, this._then);

  final QuotesError _self;
  final $Res Function(QuotesError) _then;

/// Create a copy of QuotesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(QuotesError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as QuotesFailure,
  ));
}

/// Create a copy of QuotesState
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
