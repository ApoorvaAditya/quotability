// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'turn.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$Turn {
  String get id => throw _privateConstructorUsedError;
  String get utterance => throw _privateConstructorUsedError;
  Person? get sayer => throw _privateConstructorUsedError;
  String? get verb => throw _privateConstructorUsedError;
  Person? get saidTo => throw _privateConstructorUsedError;
  String? get context => throw _privateConstructorUsedError;

  /// Create a copy of Turn
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TurnCopyWith<Turn> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TurnCopyWith<$Res> {
  factory $TurnCopyWith(Turn value, $Res Function(Turn) then) =
      _$TurnCopyWithImpl<$Res, Turn>;
  @useResult
  $Res call(
      {String id,
      String utterance,
      Person? sayer,
      String? verb,
      Person? saidTo,
      String? context});

  $PersonCopyWith<$Res>? get sayer;
  $PersonCopyWith<$Res>? get saidTo;
}

/// @nodoc
class _$TurnCopyWithImpl<$Res, $Val extends Turn>
    implements $TurnCopyWith<$Res> {
  _$TurnCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Turn
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? utterance = null,
    Object? sayer = freezed,
    Object? verb = freezed,
    Object? saidTo = freezed,
    Object? context = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      utterance: null == utterance
          ? _value.utterance
          : utterance // ignore: cast_nullable_to_non_nullable
              as String,
      sayer: freezed == sayer
          ? _value.sayer
          : sayer // ignore: cast_nullable_to_non_nullable
              as Person?,
      verb: freezed == verb
          ? _value.verb
          : verb // ignore: cast_nullable_to_non_nullable
              as String?,
      saidTo: freezed == saidTo
          ? _value.saidTo
          : saidTo // ignore: cast_nullable_to_non_nullable
              as Person?,
      context: freezed == context
          ? _value.context
          : context // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of Turn
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PersonCopyWith<$Res>? get sayer {
    if (_value.sayer == null) {
      return null;
    }

    return $PersonCopyWith<$Res>(_value.sayer!, (value) {
      return _then(_value.copyWith(sayer: value) as $Val);
    });
  }

  /// Create a copy of Turn
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PersonCopyWith<$Res>? get saidTo {
    if (_value.saidTo == null) {
      return null;
    }

    return $PersonCopyWith<$Res>(_value.saidTo!, (value) {
      return _then(_value.copyWith(saidTo: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TurnImplCopyWith<$Res> implements $TurnCopyWith<$Res> {
  factory _$$TurnImplCopyWith(
          _$TurnImpl value, $Res Function(_$TurnImpl) then) =
      __$$TurnImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String utterance,
      Person? sayer,
      String? verb,
      Person? saidTo,
      String? context});

  @override
  $PersonCopyWith<$Res>? get sayer;
  @override
  $PersonCopyWith<$Res>? get saidTo;
}

/// @nodoc
class __$$TurnImplCopyWithImpl<$Res>
    extends _$TurnCopyWithImpl<$Res, _$TurnImpl>
    implements _$$TurnImplCopyWith<$Res> {
  __$$TurnImplCopyWithImpl(_$TurnImpl _value, $Res Function(_$TurnImpl) _then)
      : super(_value, _then);

  /// Create a copy of Turn
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? utterance = null,
    Object? sayer = freezed,
    Object? verb = freezed,
    Object? saidTo = freezed,
    Object? context = freezed,
  }) {
    return _then(_$TurnImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      utterance: null == utterance
          ? _value.utterance
          : utterance // ignore: cast_nullable_to_non_nullable
              as String,
      sayer: freezed == sayer
          ? _value.sayer
          : sayer // ignore: cast_nullable_to_non_nullable
              as Person?,
      verb: freezed == verb
          ? _value.verb
          : verb // ignore: cast_nullable_to_non_nullable
              as String?,
      saidTo: freezed == saidTo
          ? _value.saidTo
          : saidTo // ignore: cast_nullable_to_non_nullable
              as Person?,
      context: freezed == context
          ? _value.context
          : context // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$TurnImpl implements _Turn {
  _$TurnImpl(
      {required this.id,
      required this.utterance,
      this.sayer,
      this.verb,
      this.saidTo,
      this.context});

  @override
  final String id;
  @override
  final String utterance;
  @override
  final Person? sayer;
  @override
  final String? verb;
  @override
  final Person? saidTo;
  @override
  final String? context;

  @override
  String toString() {
    return 'Turn(id: $id, utterance: $utterance, sayer: $sayer, verb: $verb, saidTo: $saidTo, context: $context)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TurnImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.utterance, utterance) ||
                other.utterance == utterance) &&
            (identical(other.sayer, sayer) || other.sayer == sayer) &&
            (identical(other.verb, verb) || other.verb == verb) &&
            (identical(other.saidTo, saidTo) || other.saidTo == saidTo) &&
            (identical(other.context, context) || other.context == context));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, utterance, sayer, verb, saidTo, context);

  /// Create a copy of Turn
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TurnImplCopyWith<_$TurnImpl> get copyWith =>
      __$$TurnImplCopyWithImpl<_$TurnImpl>(this, _$identity);
}

abstract class _Turn implements Turn {
  factory _Turn(
      {required final String id,
      required final String utterance,
      final Person? sayer,
      final String? verb,
      final Person? saidTo,
      final String? context}) = _$TurnImpl;

  @override
  String get id;
  @override
  String get utterance;
  @override
  Person? get sayer;
  @override
  String? get verb;
  @override
  Person? get saidTo;
  @override
  String? get context;

  /// Create a copy of Turn
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TurnImplCopyWith<_$TurnImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
