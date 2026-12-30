// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'people_use_cases.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MergePeopleParams {

 Person get keep; Person get remove;
/// Create a copy of MergePeopleParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MergePeopleParamsCopyWith<MergePeopleParams> get copyWith => _$MergePeopleParamsCopyWithImpl<MergePeopleParams>(this as MergePeopleParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MergePeopleParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MergePeopleParams&&(identical(other.keep, _this.keep) || other.keep == _this.keep)&&(identical(other.remove, _this.remove) || other.remove == _this.remove));
}


@override
int get hashCode {
  final _this = this as MergePeopleParams;
  return Object.hash(runtimeType,_this.keep,_this.remove);
}

@override
String toString() {
  final _this = this as MergePeopleParams;
  return 'MergePeopleParams(keep: ${_this.keep}, remove: ${_this.remove})';
}


}

/// @nodoc
abstract mixin class $MergePeopleParamsCopyWith<$Res>  {
  factory $MergePeopleParamsCopyWith(MergePeopleParams value, $Res Function(MergePeopleParams) _then) = _$MergePeopleParamsCopyWithImpl;
@useResult
$Res call({
 Person keep, Person remove
});


$PersonCopyWith<$Res> get keep;$PersonCopyWith<$Res> get remove;

}
/// @nodoc
class _$MergePeopleParamsCopyWithImpl<$Res>
    implements $MergePeopleParamsCopyWith<$Res> {
  _$MergePeopleParamsCopyWithImpl(this._self, this._then);

  final MergePeopleParams _self;
  final $Res Function(MergePeopleParams) _then;

/// Create a copy of MergePeopleParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? keep = null,Object? remove = null,}) {
  return _then(MergePeopleParams(
keep: null == keep ? _self.keep : keep // ignore: cast_nullable_to_non_nullable
as Person,remove: null == remove ? _self.remove : remove // ignore: cast_nullable_to_non_nullable
as Person,
  ));
}
/// Create a copy of MergePeopleParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonCopyWith<$Res> get keep {
  
  return $PersonCopyWith<$Res>(_self.keep, (value) {
    return _then(_self.copyWith(keep: value));
  });
}/// Create a copy of MergePeopleParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonCopyWith<$Res> get remove {
  
  return $PersonCopyWith<$Res>(_self.remove, (value) {
    return _then(_self.copyWith(remove: value));
  });
}
}


/// Adds pattern-matching-related methods to [MergePeopleParams].
extension MergePeopleParamsPatterns on MergePeopleParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MergePeopleParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MergePeopleParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MergePeopleParams value)  $default,){
final _that = this;
switch (_that) {
case _MergePeopleParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MergePeopleParams value)?  $default,){
final _that = this;
switch (_that) {
case _MergePeopleParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Person keep,  Person remove)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MergePeopleParams() when $default != null:
return $default(_that.keep,_that.remove);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Person keep,  Person remove)  $default,) {final _that = this;
switch (_that) {
case _MergePeopleParams():
return $default(_that.keep,_that.remove);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Person keep,  Person remove)?  $default,) {final _that = this;
switch (_that) {
case _MergePeopleParams() when $default != null:
return $default(_that.keep,_that.remove);case _:
  return null;

}
}

}

/// @nodoc


class _MergePeopleParams implements MergePeopleParams {
  const _MergePeopleParams({required this.keep, required this.remove});
  

@override final  Person keep;
@override final  Person remove;

/// Create a copy of MergePeopleParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MergePeopleParamsCopyWith<_MergePeopleParams> get copyWith => __$MergePeopleParamsCopyWithImpl<_MergePeopleParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MergePeopleParams&&(identical(other.keep, keep) || other.keep == keep)&&(identical(other.remove, remove) || other.remove == remove));
}


@override
int get hashCode {
    return Object.hash(runtimeType,keep,remove);
}

@override
String toString() {
    return 'MergePeopleParams(keep: $keep, remove: $remove)';
}


}

/// @nodoc
abstract mixin class _$MergePeopleParamsCopyWith<$Res> implements $MergePeopleParamsCopyWith<$Res> {
  factory _$MergePeopleParamsCopyWith(_MergePeopleParams value, $Res Function(_MergePeopleParams) _then) = __$MergePeopleParamsCopyWithImpl;
@override @useResult
$Res call({
 Person keep, Person remove
});


@override $PersonCopyWith<$Res> get keep;@override $PersonCopyWith<$Res> get remove;

}
/// @nodoc
class __$MergePeopleParamsCopyWithImpl<$Res>
    implements _$MergePeopleParamsCopyWith<$Res> {
  __$MergePeopleParamsCopyWithImpl(this._self, this._then);

  final _MergePeopleParams _self;
  final $Res Function(_MergePeopleParams) _then;

/// Create a copy of MergePeopleParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? keep = null,Object? remove = null,}) {
  return _then(_MergePeopleParams(
keep: null == keep ? _self.keep : keep // ignore: cast_nullable_to_non_nullable
as Person,remove: null == remove ? _self.remove : remove // ignore: cast_nullable_to_non_nullable
as Person,
  ));
}

/// Create a copy of MergePeopleParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonCopyWith<$Res> get keep {
  
  return $PersonCopyWith<$Res>(_self.keep, (value) {
    return _then(_self.copyWith(keep: value));
  });
}/// Create a copy of MergePeopleParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonCopyWith<$Res> get remove {
  
  return $PersonCopyWith<$Res>(_self.remove, (value) {
    return _then(_self.copyWith(remove: value));
  });
}
}

// dart format on
