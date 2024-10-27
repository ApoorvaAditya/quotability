// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quotes_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$QuotesEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() addQuoteClicked,
    required TResult Function() cancelAddingQuote,
    required TResult Function(Quote quote) addQuote,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? addQuoteClicked,
    TResult? Function()? cancelAddingQuote,
    TResult? Function(Quote quote)? addQuote,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? addQuoteClicked,
    TResult Function()? cancelAddingQuote,
    TResult Function(Quote quote)? addQuote,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_AddQuoteClicked value) addQuoteClicked,
    required TResult Function(_CancelAddingQuote value) cancelAddingQuote,
    required TResult Function(_AddQuote value) addQuote,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_AddQuoteClicked value)? addQuoteClicked,
    TResult? Function(_CancelAddingQuote value)? cancelAddingQuote,
    TResult? Function(_AddQuote value)? addQuote,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_AddQuoteClicked value)? addQuoteClicked,
    TResult Function(_CancelAddingQuote value)? cancelAddingQuote,
    TResult Function(_AddQuote value)? addQuote,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuotesEventCopyWith<$Res> {
  factory $QuotesEventCopyWith(
          QuotesEvent value, $Res Function(QuotesEvent) then) =
      _$QuotesEventCopyWithImpl<$Res, QuotesEvent>;
}

/// @nodoc
class _$QuotesEventCopyWithImpl<$Res, $Val extends QuotesEvent>
    implements $QuotesEventCopyWith<$Res> {
  _$QuotesEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuotesEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$AddQuoteClickedImplCopyWith<$Res> {
  factory _$$AddQuoteClickedImplCopyWith(_$AddQuoteClickedImpl value,
          $Res Function(_$AddQuoteClickedImpl) then) =
      __$$AddQuoteClickedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AddQuoteClickedImplCopyWithImpl<$Res>
    extends _$QuotesEventCopyWithImpl<$Res, _$AddQuoteClickedImpl>
    implements _$$AddQuoteClickedImplCopyWith<$Res> {
  __$$AddQuoteClickedImplCopyWithImpl(
      _$AddQuoteClickedImpl _value, $Res Function(_$AddQuoteClickedImpl) _then)
      : super(_value, _then);

  /// Create a copy of QuotesEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AddQuoteClickedImpl implements _AddQuoteClicked {
  const _$AddQuoteClickedImpl();

  @override
  String toString() {
    return 'QuotesEvent.addQuoteClicked()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AddQuoteClickedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() addQuoteClicked,
    required TResult Function() cancelAddingQuote,
    required TResult Function(Quote quote) addQuote,
  }) {
    return addQuoteClicked();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? addQuoteClicked,
    TResult? Function()? cancelAddingQuote,
    TResult? Function(Quote quote)? addQuote,
  }) {
    return addQuoteClicked?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? addQuoteClicked,
    TResult Function()? cancelAddingQuote,
    TResult Function(Quote quote)? addQuote,
    required TResult orElse(),
  }) {
    if (addQuoteClicked != null) {
      return addQuoteClicked();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_AddQuoteClicked value) addQuoteClicked,
    required TResult Function(_CancelAddingQuote value) cancelAddingQuote,
    required TResult Function(_AddQuote value) addQuote,
  }) {
    return addQuoteClicked(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_AddQuoteClicked value)? addQuoteClicked,
    TResult? Function(_CancelAddingQuote value)? cancelAddingQuote,
    TResult? Function(_AddQuote value)? addQuote,
  }) {
    return addQuoteClicked?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_AddQuoteClicked value)? addQuoteClicked,
    TResult Function(_CancelAddingQuote value)? cancelAddingQuote,
    TResult Function(_AddQuote value)? addQuote,
    required TResult orElse(),
  }) {
    if (addQuoteClicked != null) {
      return addQuoteClicked(this);
    }
    return orElse();
  }
}

abstract class _AddQuoteClicked implements QuotesEvent {
  const factory _AddQuoteClicked() = _$AddQuoteClickedImpl;
}

/// @nodoc
abstract class _$$CancelAddingQuoteImplCopyWith<$Res> {
  factory _$$CancelAddingQuoteImplCopyWith(_$CancelAddingQuoteImpl value,
          $Res Function(_$CancelAddingQuoteImpl) then) =
      __$$CancelAddingQuoteImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$CancelAddingQuoteImplCopyWithImpl<$Res>
    extends _$QuotesEventCopyWithImpl<$Res, _$CancelAddingQuoteImpl>
    implements _$$CancelAddingQuoteImplCopyWith<$Res> {
  __$$CancelAddingQuoteImplCopyWithImpl(_$CancelAddingQuoteImpl _value,
      $Res Function(_$CancelAddingQuoteImpl) _then)
      : super(_value, _then);

  /// Create a copy of QuotesEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$CancelAddingQuoteImpl implements _CancelAddingQuote {
  const _$CancelAddingQuoteImpl();

  @override
  String toString() {
    return 'QuotesEvent.cancelAddingQuote()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$CancelAddingQuoteImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() addQuoteClicked,
    required TResult Function() cancelAddingQuote,
    required TResult Function(Quote quote) addQuote,
  }) {
    return cancelAddingQuote();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? addQuoteClicked,
    TResult? Function()? cancelAddingQuote,
    TResult? Function(Quote quote)? addQuote,
  }) {
    return cancelAddingQuote?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? addQuoteClicked,
    TResult Function()? cancelAddingQuote,
    TResult Function(Quote quote)? addQuote,
    required TResult orElse(),
  }) {
    if (cancelAddingQuote != null) {
      return cancelAddingQuote();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_AddQuoteClicked value) addQuoteClicked,
    required TResult Function(_CancelAddingQuote value) cancelAddingQuote,
    required TResult Function(_AddQuote value) addQuote,
  }) {
    return cancelAddingQuote(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_AddQuoteClicked value)? addQuoteClicked,
    TResult? Function(_CancelAddingQuote value)? cancelAddingQuote,
    TResult? Function(_AddQuote value)? addQuote,
  }) {
    return cancelAddingQuote?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_AddQuoteClicked value)? addQuoteClicked,
    TResult Function(_CancelAddingQuote value)? cancelAddingQuote,
    TResult Function(_AddQuote value)? addQuote,
    required TResult orElse(),
  }) {
    if (cancelAddingQuote != null) {
      return cancelAddingQuote(this);
    }
    return orElse();
  }
}

abstract class _CancelAddingQuote implements QuotesEvent {
  const factory _CancelAddingQuote() = _$CancelAddingQuoteImpl;
}

/// @nodoc
abstract class _$$AddQuoteImplCopyWith<$Res> {
  factory _$$AddQuoteImplCopyWith(
          _$AddQuoteImpl value, $Res Function(_$AddQuoteImpl) then) =
      __$$AddQuoteImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Quote quote});

  $QuoteCopyWith<$Res> get quote;
}

/// @nodoc
class __$$AddQuoteImplCopyWithImpl<$Res>
    extends _$QuotesEventCopyWithImpl<$Res, _$AddQuoteImpl>
    implements _$$AddQuoteImplCopyWith<$Res> {
  __$$AddQuoteImplCopyWithImpl(
      _$AddQuoteImpl _value, $Res Function(_$AddQuoteImpl) _then)
      : super(_value, _then);

  /// Create a copy of QuotesEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quote = null,
  }) {
    return _then(_$AddQuoteImpl(
      quote: null == quote
          ? _value.quote
          : quote // ignore: cast_nullable_to_non_nullable
              as Quote,
    ));
  }

  /// Create a copy of QuotesEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $QuoteCopyWith<$Res> get quote {
    return $QuoteCopyWith<$Res>(_value.quote, (value) {
      return _then(_value.copyWith(quote: value));
    });
  }
}

/// @nodoc

class _$AddQuoteImpl implements _AddQuote {
  const _$AddQuoteImpl({required this.quote});

  @override
  final Quote quote;

  @override
  String toString() {
    return 'QuotesEvent.addQuote(quote: $quote)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddQuoteImpl &&
            (identical(other.quote, quote) || other.quote == quote));
  }

  @override
  int get hashCode => Object.hash(runtimeType, quote);

  /// Create a copy of QuotesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddQuoteImplCopyWith<_$AddQuoteImpl> get copyWith =>
      __$$AddQuoteImplCopyWithImpl<_$AddQuoteImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() addQuoteClicked,
    required TResult Function() cancelAddingQuote,
    required TResult Function(Quote quote) addQuote,
  }) {
    return addQuote(quote);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? addQuoteClicked,
    TResult? Function()? cancelAddingQuote,
    TResult? Function(Quote quote)? addQuote,
  }) {
    return addQuote?.call(quote);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? addQuoteClicked,
    TResult Function()? cancelAddingQuote,
    TResult Function(Quote quote)? addQuote,
    required TResult orElse(),
  }) {
    if (addQuote != null) {
      return addQuote(quote);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_AddQuoteClicked value) addQuoteClicked,
    required TResult Function(_CancelAddingQuote value) cancelAddingQuote,
    required TResult Function(_AddQuote value) addQuote,
  }) {
    return addQuote(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_AddQuoteClicked value)? addQuoteClicked,
    TResult? Function(_CancelAddingQuote value)? cancelAddingQuote,
    TResult? Function(_AddQuote value)? addQuote,
  }) {
    return addQuote?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_AddQuoteClicked value)? addQuoteClicked,
    TResult Function(_CancelAddingQuote value)? cancelAddingQuote,
    TResult Function(_AddQuote value)? addQuote,
    required TResult orElse(),
  }) {
    if (addQuote != null) {
      return addQuote(this);
    }
    return orElse();
  }
}

abstract class _AddQuote implements QuotesEvent {
  const factory _AddQuote({required final Quote quote}) = _$AddQuoteImpl;

  Quote get quote;

  /// Create a copy of QuotesEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddQuoteImplCopyWith<_$AddQuoteImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$QuotesState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() addingQuote,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? addingQuote,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? addingQuote,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_AddingQuote value) addingQuote,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_AddingQuote value)? addingQuote,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_AddingQuote value)? addingQuote,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuotesStateCopyWith<$Res> {
  factory $QuotesStateCopyWith(
          QuotesState value, $Res Function(QuotesState) then) =
      _$QuotesStateCopyWithImpl<$Res, QuotesState>;
}

/// @nodoc
class _$QuotesStateCopyWithImpl<$Res, $Val extends QuotesState>
    implements $QuotesStateCopyWith<$Res> {
  _$QuotesStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuotesState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl value, $Res Function(_$InitialImpl) then) =
      __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$QuotesStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of QuotesState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'QuotesState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() addingQuote,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? addingQuote,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? addingQuote,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_AddingQuote value) addingQuote,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_AddingQuote value)? addingQuote,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_AddingQuote value)? addingQuote,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements QuotesState {
  const factory _Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$AddingQuoteImplCopyWith<$Res> {
  factory _$$AddingQuoteImplCopyWith(
          _$AddingQuoteImpl value, $Res Function(_$AddingQuoteImpl) then) =
      __$$AddingQuoteImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AddingQuoteImplCopyWithImpl<$Res>
    extends _$QuotesStateCopyWithImpl<$Res, _$AddingQuoteImpl>
    implements _$$AddingQuoteImplCopyWith<$Res> {
  __$$AddingQuoteImplCopyWithImpl(
      _$AddingQuoteImpl _value, $Res Function(_$AddingQuoteImpl) _then)
      : super(_value, _then);

  /// Create a copy of QuotesState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AddingQuoteImpl implements _AddingQuote {
  const _$AddingQuoteImpl();

  @override
  String toString() {
    return 'QuotesState.addingQuote()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AddingQuoteImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() addingQuote,
  }) {
    return addingQuote();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? addingQuote,
  }) {
    return addingQuote?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? addingQuote,
    required TResult orElse(),
  }) {
    if (addingQuote != null) {
      return addingQuote();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_AddingQuote value) addingQuote,
  }) {
    return addingQuote(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_AddingQuote value)? addingQuote,
  }) {
    return addingQuote?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_AddingQuote value)? addingQuote,
    required TResult orElse(),
  }) {
    if (addingQuote != null) {
      return addingQuote(this);
    }
    return orElse();
  }
}

abstract class _AddingQuote implements QuotesState {
  const factory _AddingQuote() = _$AddingQuoteImpl;
}
