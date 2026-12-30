// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'people_directory.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PeopleDirectory {

 List<Person> get people;
/// Create a copy of PeopleDirectory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeopleDirectoryCopyWith<PeopleDirectory> get copyWith => _$PeopleDirectoryCopyWithImpl<PeopleDirectory>(this as PeopleDirectory, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PeopleDirectory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PeopleDirectory&&const DeepCollectionEquality().equals(other.people, _this.people));
}


@override
int get hashCode {
  final _this = this as PeopleDirectory;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.people));
}

@override
String toString() {
  final _this = this as PeopleDirectory;
  return 'PeopleDirectory(people: ${_this.people})';
}


}

/// @nodoc
abstract mixin class $PeopleDirectoryCopyWith<$Res>  {
  factory $PeopleDirectoryCopyWith(PeopleDirectory value, $Res Function(PeopleDirectory) _then) = _$PeopleDirectoryCopyWithImpl;
@useResult
$Res call({
 List<Person> people
});




}
/// @nodoc
class _$PeopleDirectoryCopyWithImpl<$Res>
    implements $PeopleDirectoryCopyWith<$Res> {
  _$PeopleDirectoryCopyWithImpl(this._self, this._then);

  final PeopleDirectory _self;
  final $Res Function(PeopleDirectory) _then;

/// Create a copy of PeopleDirectory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? people = null,}) {
  return _then(PeopleDirectory(
null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as List<Person>,
  ));
}

}


/// Adds pattern-matching-related methods to [PeopleDirectory].
extension PeopleDirectoryPatterns on PeopleDirectory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PeopleDirectory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PeopleDirectory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PeopleDirectory value)  $default,){
final _that = this;
switch (_that) {
case _PeopleDirectory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PeopleDirectory value)?  $default,){
final _that = this;
switch (_that) {
case _PeopleDirectory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Person> people)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PeopleDirectory() when $default != null:
return $default(_that.people);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Person> people)  $default,) {final _that = this;
switch (_that) {
case _PeopleDirectory():
return $default(_that.people);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Person> people)?  $default,) {final _that = this;
switch (_that) {
case _PeopleDirectory() when $default != null:
return $default(_that.people);case _:
  return null;

}
}

}

/// @nodoc


class _PeopleDirectory extends PeopleDirectory {
  const _PeopleDirectory( List<Person> people): _people = people,super._();
  

 final  List<Person> _people;
@override List<Person> get people {
  if (_people is EqualUnmodifiableListView) return _people;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_people);
}


/// Create a copy of PeopleDirectory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PeopleDirectoryCopyWith<_PeopleDirectory> get copyWith => __$PeopleDirectoryCopyWithImpl<_PeopleDirectory>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PeopleDirectory&&const DeepCollectionEquality().equals(other.people, _people));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_people));
}

@override
String toString() {
    return 'PeopleDirectory(people: $people)';
}


}

/// @nodoc
abstract mixin class _$PeopleDirectoryCopyWith<$Res> implements $PeopleDirectoryCopyWith<$Res> {
  factory _$PeopleDirectoryCopyWith(_PeopleDirectory value, $Res Function(_PeopleDirectory) _then) = __$PeopleDirectoryCopyWithImpl;
@override @useResult
$Res call({
 List<Person> people
});




}
/// @nodoc
class __$PeopleDirectoryCopyWithImpl<$Res>
    implements _$PeopleDirectoryCopyWith<$Res> {
  __$PeopleDirectoryCopyWithImpl(this._self, this._then);

  final _PeopleDirectory _self;
  final $Res Function(_PeopleDirectory) _then;

/// Create a copy of PeopleDirectory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? people = null,}) {
  return _then(_PeopleDirectory(
null == people ? _self._people : people // ignore: cast_nullable_to_non_nullable
as List<Person>,
  ));
}


}

// dart format on
