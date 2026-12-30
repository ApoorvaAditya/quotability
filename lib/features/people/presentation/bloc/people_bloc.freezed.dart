// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'people_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PeopleEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeopleEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PeopleEvent()';
}


}

/// @nodoc
class $PeopleEventCopyWith<$Res>  {
$PeopleEventCopyWith(PeopleEvent _, $Res Function(PeopleEvent) __);
}


/// Adds pattern-matching-related methods to [PeopleEvent].
extension PeopleEventPatterns on PeopleEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PeopleStarted value)?  started,TResult Function( PeopleNameSaved value)?  nameSaved,TResult Function( PeopleRenamed value)?  renamed,TResult Function( PeopleRecoloured value)?  recoloured,TResult Function( PeopleMerged value)?  merged,TResult Function( PeopleDeleted value)?  deleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PeopleStarted() when started != null:
return started(_that);case PeopleNameSaved() when nameSaved != null:
return nameSaved(_that);case PeopleRenamed() when renamed != null:
return renamed(_that);case PeopleRecoloured() when recoloured != null:
return recoloured(_that);case PeopleMerged() when merged != null:
return merged(_that);case PeopleDeleted() when deleted != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PeopleStarted value)  started,required TResult Function( PeopleNameSaved value)  nameSaved,required TResult Function( PeopleRenamed value)  renamed,required TResult Function( PeopleRecoloured value)  recoloured,required TResult Function( PeopleMerged value)  merged,required TResult Function( PeopleDeleted value)  deleted,}){
final _that = this;
switch (_that) {
case PeopleStarted():
return started(_that);case PeopleNameSaved():
return nameSaved(_that);case PeopleRenamed():
return renamed(_that);case PeopleRecoloured():
return recoloured(_that);case PeopleMerged():
return merged(_that);case PeopleDeleted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PeopleStarted value)?  started,TResult? Function( PeopleNameSaved value)?  nameSaved,TResult? Function( PeopleRenamed value)?  renamed,TResult? Function( PeopleRecoloured value)?  recoloured,TResult? Function( PeopleMerged value)?  merged,TResult? Function( PeopleDeleted value)?  deleted,}){
final _that = this;
switch (_that) {
case PeopleStarted() when started != null:
return started(_that);case PeopleNameSaved() when nameSaved != null:
return nameSaved(_that);case PeopleRenamed() when renamed != null:
return renamed(_that);case PeopleRecoloured() when recoloured != null:
return recoloured(_that);case PeopleMerged() when merged != null:
return merged(_that);case PeopleDeleted() when deleted != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( PersonName name)?  nameSaved,TResult Function( Person person,  PersonName name)?  renamed,TResult Function( Person person,  PersonColor color)?  recoloured,TResult Function( Person keep,  Person remove)?  merged,TResult Function( Person person)?  deleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PeopleStarted() when started != null:
return started();case PeopleNameSaved() when nameSaved != null:
return nameSaved(_that.name);case PeopleRenamed() when renamed != null:
return renamed(_that.person,_that.name);case PeopleRecoloured() when recoloured != null:
return recoloured(_that.person,_that.color);case PeopleMerged() when merged != null:
return merged(_that.keep,_that.remove);case PeopleDeleted() when deleted != null:
return deleted(_that.person);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( PersonName name)  nameSaved,required TResult Function( Person person,  PersonName name)  renamed,required TResult Function( Person person,  PersonColor color)  recoloured,required TResult Function( Person keep,  Person remove)  merged,required TResult Function( Person person)  deleted,}) {final _that = this;
switch (_that) {
case PeopleStarted():
return started();case PeopleNameSaved():
return nameSaved(_that.name);case PeopleRenamed():
return renamed(_that.person,_that.name);case PeopleRecoloured():
return recoloured(_that.person,_that.color);case PeopleMerged():
return merged(_that.keep,_that.remove);case PeopleDeleted():
return deleted(_that.person);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( PersonName name)?  nameSaved,TResult? Function( Person person,  PersonName name)?  renamed,TResult? Function( Person person,  PersonColor color)?  recoloured,TResult? Function( Person keep,  Person remove)?  merged,TResult? Function( Person person)?  deleted,}) {final _that = this;
switch (_that) {
case PeopleStarted() when started != null:
return started();case PeopleNameSaved() when nameSaved != null:
return nameSaved(_that.name);case PeopleRenamed() when renamed != null:
return renamed(_that.person,_that.name);case PeopleRecoloured() when recoloured != null:
return recoloured(_that.person,_that.color);case PeopleMerged() when merged != null:
return merged(_that.keep,_that.remove);case PeopleDeleted() when deleted != null:
return deleted(_that.person);case _:
  return null;

}
}

}

/// @nodoc


class PeopleStarted implements PeopleEvent {
  const PeopleStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeopleStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PeopleEvent.started()';
}


}




/// @nodoc


class PeopleNameSaved implements PeopleEvent {
  const PeopleNameSaved(this.name);
  

 final  PersonName name;

/// Create a copy of PeopleEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeopleNameSavedCopyWith<PeopleNameSaved> get copyWith => _$PeopleNameSavedCopyWithImpl<PeopleNameSaved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeopleNameSaved&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'PeopleEvent.nameSaved(name: $name)';
}


}

/// @nodoc
abstract mixin class $PeopleNameSavedCopyWith<$Res> implements $PeopleEventCopyWith<$Res> {
  factory $PeopleNameSavedCopyWith(PeopleNameSaved value, $Res Function(PeopleNameSaved) _then) = _$PeopleNameSavedCopyWithImpl;
@useResult
$Res call({
 PersonName name
});




}
/// @nodoc
class _$PeopleNameSavedCopyWithImpl<$Res>
    implements $PeopleNameSavedCopyWith<$Res> {
  _$PeopleNameSavedCopyWithImpl(this._self, this._then);

  final PeopleNameSaved _self;
  final $Res Function(PeopleNameSaved) _then;

/// Create a copy of PeopleEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(PeopleNameSaved(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as PersonName,
  ));
}


}

/// @nodoc


class PeopleRenamed implements PeopleEvent {
  const PeopleRenamed(this.person, this.name);
  

 final  Person person;
 final  PersonName name;

/// Create a copy of PeopleEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeopleRenamedCopyWith<PeopleRenamed> get copyWith => _$PeopleRenamedCopyWithImpl<PeopleRenamed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeopleRenamed&&(identical(other.person, person) || other.person == person)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,person,name);
}

@override
String toString() {
    return 'PeopleEvent.renamed(person: $person, name: $name)';
}


}

/// @nodoc
abstract mixin class $PeopleRenamedCopyWith<$Res> implements $PeopleEventCopyWith<$Res> {
  factory $PeopleRenamedCopyWith(PeopleRenamed value, $Res Function(PeopleRenamed) _then) = _$PeopleRenamedCopyWithImpl;
@useResult
$Res call({
 Person person, PersonName name
});


$PersonCopyWith<$Res> get person;

}
/// @nodoc
class _$PeopleRenamedCopyWithImpl<$Res>
    implements $PeopleRenamedCopyWith<$Res> {
  _$PeopleRenamedCopyWithImpl(this._self, this._then);

  final PeopleRenamed _self;
  final $Res Function(PeopleRenamed) _then;

/// Create a copy of PeopleEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? person = null,Object? name = null,}) {
  return _then(PeopleRenamed(
null == person ? _self.person : person // ignore: cast_nullable_to_non_nullable
as Person,null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as PersonName,
  ));
}

/// Create a copy of PeopleEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonCopyWith<$Res> get person {
  
  return $PersonCopyWith<$Res>(_self.person, (value) {
    return _then(_self.copyWith(person: value));
  });
}
}

/// @nodoc


class PeopleRecoloured implements PeopleEvent {
  const PeopleRecoloured(this.person, this.color);
  

 final  Person person;
 final  PersonColor color;

/// Create a copy of PeopleEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeopleRecolouredCopyWith<PeopleRecoloured> get copyWith => _$PeopleRecolouredCopyWithImpl<PeopleRecoloured>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeopleRecoloured&&(identical(other.person, person) || other.person == person)&&(identical(other.color, color) || other.color == color));
}


@override
int get hashCode {
    return Object.hash(runtimeType,person,color);
}

@override
String toString() {
    return 'PeopleEvent.recoloured(person: $person, color: $color)';
}


}

/// @nodoc
abstract mixin class $PeopleRecolouredCopyWith<$Res> implements $PeopleEventCopyWith<$Res> {
  factory $PeopleRecolouredCopyWith(PeopleRecoloured value, $Res Function(PeopleRecoloured) _then) = _$PeopleRecolouredCopyWithImpl;
@useResult
$Res call({
 Person person, PersonColor color
});


$PersonCopyWith<$Res> get person;

}
/// @nodoc
class _$PeopleRecolouredCopyWithImpl<$Res>
    implements $PeopleRecolouredCopyWith<$Res> {
  _$PeopleRecolouredCopyWithImpl(this._self, this._then);

  final PeopleRecoloured _self;
  final $Res Function(PeopleRecoloured) _then;

/// Create a copy of PeopleEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? person = null,Object? color = null,}) {
  return _then(PeopleRecoloured(
null == person ? _self.person : person // ignore: cast_nullable_to_non_nullable
as Person,null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as PersonColor,
  ));
}

/// Create a copy of PeopleEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonCopyWith<$Res> get person {
  
  return $PersonCopyWith<$Res>(_self.person, (value) {
    return _then(_self.copyWith(person: value));
  });
}
}

/// @nodoc


class PeopleMerged implements PeopleEvent {
  const PeopleMerged({required this.keep, required this.remove});
  

 final  Person keep;
 final  Person remove;

/// Create a copy of PeopleEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeopleMergedCopyWith<PeopleMerged> get copyWith => _$PeopleMergedCopyWithImpl<PeopleMerged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeopleMerged&&(identical(other.keep, keep) || other.keep == keep)&&(identical(other.remove, remove) || other.remove == remove));
}


@override
int get hashCode {
    return Object.hash(runtimeType,keep,remove);
}

@override
String toString() {
    return 'PeopleEvent.merged(keep: $keep, remove: $remove)';
}


}

/// @nodoc
abstract mixin class $PeopleMergedCopyWith<$Res> implements $PeopleEventCopyWith<$Res> {
  factory $PeopleMergedCopyWith(PeopleMerged value, $Res Function(PeopleMerged) _then) = _$PeopleMergedCopyWithImpl;
@useResult
$Res call({
 Person keep, Person remove
});


$PersonCopyWith<$Res> get keep;$PersonCopyWith<$Res> get remove;

}
/// @nodoc
class _$PeopleMergedCopyWithImpl<$Res>
    implements $PeopleMergedCopyWith<$Res> {
  _$PeopleMergedCopyWithImpl(this._self, this._then);

  final PeopleMerged _self;
  final $Res Function(PeopleMerged) _then;

/// Create a copy of PeopleEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? keep = null,Object? remove = null,}) {
  return _then(PeopleMerged(
keep: null == keep ? _self.keep : keep // ignore: cast_nullable_to_non_nullable
as Person,remove: null == remove ? _self.remove : remove // ignore: cast_nullable_to_non_nullable
as Person,
  ));
}

/// Create a copy of PeopleEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonCopyWith<$Res> get keep {
  
  return $PersonCopyWith<$Res>(_self.keep, (value) {
    return _then(_self.copyWith(keep: value));
  });
}/// Create a copy of PeopleEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonCopyWith<$Res> get remove {
  
  return $PersonCopyWith<$Res>(_self.remove, (value) {
    return _then(_self.copyWith(remove: value));
  });
}
}

/// @nodoc


class PeopleDeleted implements PeopleEvent {
  const PeopleDeleted(this.person);
  

 final  Person person;

/// Create a copy of PeopleEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeopleDeletedCopyWith<PeopleDeleted> get copyWith => _$PeopleDeletedCopyWithImpl<PeopleDeleted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeopleDeleted&&(identical(other.person, person) || other.person == person));
}


@override
int get hashCode {
    return Object.hash(runtimeType,person);
}

@override
String toString() {
    return 'PeopleEvent.deleted(person: $person)';
}


}

/// @nodoc
abstract mixin class $PeopleDeletedCopyWith<$Res> implements $PeopleEventCopyWith<$Res> {
  factory $PeopleDeletedCopyWith(PeopleDeleted value, $Res Function(PeopleDeleted) _then) = _$PeopleDeletedCopyWithImpl;
@useResult
$Res call({
 Person person
});


$PersonCopyWith<$Res> get person;

}
/// @nodoc
class _$PeopleDeletedCopyWithImpl<$Res>
    implements $PeopleDeletedCopyWith<$Res> {
  _$PeopleDeletedCopyWithImpl(this._self, this._then);

  final PeopleDeleted _self;
  final $Res Function(PeopleDeleted) _then;

/// Create a copy of PeopleEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? person = null,}) {
  return _then(PeopleDeleted(
null == person ? _self.person : person // ignore: cast_nullable_to_non_nullable
as Person,
  ));
}

/// Create a copy of PeopleEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonCopyWith<$Res> get person {
  
  return $PersonCopyWith<$Res>(_self.person, (value) {
    return _then(_self.copyWith(person: value));
  });
}
}

/// @nodoc
mixin _$PeopleState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeopleState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PeopleState()';
}


}

/// @nodoc
class $PeopleStateCopyWith<$Res>  {
$PeopleStateCopyWith(PeopleState _, $Res Function(PeopleState) __);
}


/// Adds pattern-matching-related methods to [PeopleState].
extension PeopleStatePatterns on PeopleState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PeopleLoading value)?  loading,TResult Function( PeopleReady value)?  ready,TResult Function( PeopleError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PeopleLoading() when loading != null:
return loading(_that);case PeopleReady() when ready != null:
return ready(_that);case PeopleError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PeopleLoading value)  loading,required TResult Function( PeopleReady value)  ready,required TResult Function( PeopleError value)  error,}){
final _that = this;
switch (_that) {
case PeopleLoading():
return loading(_that);case PeopleReady():
return ready(_that);case PeopleError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PeopleLoading value)?  loading,TResult? Function( PeopleReady value)?  ready,TResult? Function( PeopleError value)?  error,}){
final _that = this;
switch (_that) {
case PeopleLoading() when loading != null:
return loading(_that);case PeopleReady() when ready != null:
return ready(_that);case PeopleError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<Person> people,  List<Quote> quotes,  Option<PeopleFailure> problem)?  ready,TResult Function( PeopleFailure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PeopleLoading() when loading != null:
return loading();case PeopleReady() when ready != null:
return ready(_that.people,_that.quotes,_that.problem);case PeopleError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<Person> people,  List<Quote> quotes,  Option<PeopleFailure> problem)  ready,required TResult Function( PeopleFailure failure)  error,}) {final _that = this;
switch (_that) {
case PeopleLoading():
return loading();case PeopleReady():
return ready(_that.people,_that.quotes,_that.problem);case PeopleError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<Person> people,  List<Quote> quotes,  Option<PeopleFailure> problem)?  ready,TResult? Function( PeopleFailure failure)?  error,}) {final _that = this;
switch (_that) {
case PeopleLoading() when loading != null:
return loading();case PeopleReady() when ready != null:
return ready(_that.people,_that.quotes,_that.problem);case PeopleError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class PeopleLoading implements PeopleState {
  const PeopleLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeopleLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PeopleState.loading()';
}


}




/// @nodoc


class PeopleReady implements PeopleState {
  const PeopleReady({required  List<Person> people, required  List<Quote> quotes, this.problem = const None()}): _people = people,_quotes = quotes;
  

 final  List<Person> _people;
 List<Person> get people {
  if (_people is EqualUnmodifiableListView) return _people;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_people);
}

 final  List<Quote> _quotes;
 List<Quote> get quotes {
  if (_quotes is EqualUnmodifiableListView) return _quotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_quotes);
}

@JsonKey() final  Option<PeopleFailure> problem;

/// Create a copy of PeopleState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeopleReadyCopyWith<PeopleReady> get copyWith => _$PeopleReadyCopyWithImpl<PeopleReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeopleReady&&const DeepCollectionEquality().equals(other.people, _people)&&const DeepCollectionEquality().equals(other.quotes, _quotes)&&(identical(other.problem, problem) || other.problem == problem));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_people),const DeepCollectionEquality().hash(_quotes),problem);
}

@override
String toString() {
    return 'PeopleState.ready(people: $people, quotes: $quotes, problem: $problem)';
}


}

/// @nodoc
abstract mixin class $PeopleReadyCopyWith<$Res> implements $PeopleStateCopyWith<$Res> {
  factory $PeopleReadyCopyWith(PeopleReady value, $Res Function(PeopleReady) _then) = _$PeopleReadyCopyWithImpl;
@useResult
$Res call({
 List<Person> people, List<Quote> quotes, Option<PeopleFailure> problem
});




}
/// @nodoc
class _$PeopleReadyCopyWithImpl<$Res>
    implements $PeopleReadyCopyWith<$Res> {
  _$PeopleReadyCopyWithImpl(this._self, this._then);

  final PeopleReady _self;
  final $Res Function(PeopleReady) _then;

/// Create a copy of PeopleState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? people = null,Object? quotes = null,Object? problem = null,}) {
  return _then(PeopleReady(
people: null == people ? _self._people : people // ignore: cast_nullable_to_non_nullable
as List<Person>,quotes: null == quotes ? _self._quotes : quotes // ignore: cast_nullable_to_non_nullable
as List<Quote>,problem: null == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as Option<PeopleFailure>,
  ));
}


}

/// @nodoc


class PeopleError implements PeopleState {
  const PeopleError(this.failure);
  

 final  PeopleFailure failure;

/// Create a copy of PeopleState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeopleErrorCopyWith<PeopleError> get copyWith => _$PeopleErrorCopyWithImpl<PeopleError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PeopleError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'PeopleState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PeopleErrorCopyWith<$Res> implements $PeopleStateCopyWith<$Res> {
  factory $PeopleErrorCopyWith(PeopleError value, $Res Function(PeopleError) _then) = _$PeopleErrorCopyWithImpl;
@useResult
$Res call({
 PeopleFailure failure
});


$PeopleFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$PeopleErrorCopyWithImpl<$Res>
    implements $PeopleErrorCopyWith<$Res> {
  _$PeopleErrorCopyWithImpl(this._self, this._then);

  final PeopleError _self;
  final $Res Function(PeopleError) _then;

/// Create a copy of PeopleState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(PeopleError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as PeopleFailure,
  ));
}

/// Create a copy of PeopleState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeopleFailureCopyWith<$Res> get failure {
  
  return $PeopleFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
