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
    required TResult Function() confirmAddingQuote,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? addQuoteClicked,
    TResult? Function()? cancelAddingQuote,
    TResult? Function()? confirmAddingQuote,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? addQuoteClicked,
    TResult Function()? cancelAddingQuote,
    TResult Function()? confirmAddingQuote,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_AddQuoteClicked value) addQuoteClicked,
    required TResult Function(_CancelAddingQuote value) cancelAddingQuote,
    required TResult Function(_ConfirmAddingQuote value) confirmAddingQuote,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_AddQuoteClicked value)? addQuoteClicked,
    TResult? Function(_CancelAddingQuote value)? cancelAddingQuote,
    TResult? Function(_ConfirmAddingQuote value)? confirmAddingQuote,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_AddQuoteClicked value)? addQuoteClicked,
    TResult Function(_CancelAddingQuote value)? cancelAddingQuote,
    TResult Function(_ConfirmAddingQuote value)? confirmAddingQuote,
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
    required TResult Function() confirmAddingQuote,
  }) {
    return addQuoteClicked();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? addQuoteClicked,
    TResult? Function()? cancelAddingQuote,
    TResult? Function()? confirmAddingQuote,
  }) {
    return addQuoteClicked?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? addQuoteClicked,
    TResult Function()? cancelAddingQuote,
    TResult Function()? confirmAddingQuote,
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
    required TResult Function(_ConfirmAddingQuote value) confirmAddingQuote,
  }) {
    return addQuoteClicked(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_AddQuoteClicked value)? addQuoteClicked,
    TResult? Function(_CancelAddingQuote value)? cancelAddingQuote,
    TResult? Function(_ConfirmAddingQuote value)? confirmAddingQuote,
  }) {
    return addQuoteClicked?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_AddQuoteClicked value)? addQuoteClicked,
    TResult Function(_CancelAddingQuote value)? cancelAddingQuote,
    TResult Function(_ConfirmAddingQuote value)? confirmAddingQuote,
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
    required TResult Function() confirmAddingQuote,
  }) {
    return cancelAddingQuote();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? addQuoteClicked,
    TResult? Function()? cancelAddingQuote,
    TResult? Function()? confirmAddingQuote,
  }) {
    return cancelAddingQuote?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? addQuoteClicked,
    TResult Function()? cancelAddingQuote,
    TResult Function()? confirmAddingQuote,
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
    required TResult Function(_ConfirmAddingQuote value) confirmAddingQuote,
  }) {
    return cancelAddingQuote(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_AddQuoteClicked value)? addQuoteClicked,
    TResult? Function(_CancelAddingQuote value)? cancelAddingQuote,
    TResult? Function(_ConfirmAddingQuote value)? confirmAddingQuote,
  }) {
    return cancelAddingQuote?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_AddQuoteClicked value)? addQuoteClicked,
    TResult Function(_CancelAddingQuote value)? cancelAddingQuote,
    TResult Function(_ConfirmAddingQuote value)? confirmAddingQuote,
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
abstract class _$$ConfirmAddingQuoteImplCopyWith<$Res> {
  factory _$$ConfirmAddingQuoteImplCopyWith(_$ConfirmAddingQuoteImpl value,
          $Res Function(_$ConfirmAddingQuoteImpl) then) =
      __$$ConfirmAddingQuoteImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ConfirmAddingQuoteImplCopyWithImpl<$Res>
    extends _$QuotesEventCopyWithImpl<$Res, _$ConfirmAddingQuoteImpl>
    implements _$$ConfirmAddingQuoteImplCopyWith<$Res> {
  __$$ConfirmAddingQuoteImplCopyWithImpl(_$ConfirmAddingQuoteImpl _value,
      $Res Function(_$ConfirmAddingQuoteImpl) _then)
      : super(_value, _then);

  /// Create a copy of QuotesEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ConfirmAddingQuoteImpl implements _ConfirmAddingQuote {
  const _$ConfirmAddingQuoteImpl();

  @override
  String toString() {
    return 'QuotesEvent.confirmAddingQuote()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ConfirmAddingQuoteImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() addQuoteClicked,
    required TResult Function() cancelAddingQuote,
    required TResult Function() confirmAddingQuote,
  }) {
    return confirmAddingQuote();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? addQuoteClicked,
    TResult? Function()? cancelAddingQuote,
    TResult? Function()? confirmAddingQuote,
  }) {
    return confirmAddingQuote?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? addQuoteClicked,
    TResult Function()? cancelAddingQuote,
    TResult Function()? confirmAddingQuote,
    required TResult orElse(),
  }) {
    if (confirmAddingQuote != null) {
      return confirmAddingQuote();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_AddQuoteClicked value) addQuoteClicked,
    required TResult Function(_CancelAddingQuote value) cancelAddingQuote,
    required TResult Function(_ConfirmAddingQuote value) confirmAddingQuote,
  }) {
    return confirmAddingQuote(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_AddQuoteClicked value)? addQuoteClicked,
    TResult? Function(_CancelAddingQuote value)? cancelAddingQuote,
    TResult? Function(_ConfirmAddingQuote value)? confirmAddingQuote,
  }) {
    return confirmAddingQuote?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_AddQuoteClicked value)? addQuoteClicked,
    TResult Function(_CancelAddingQuote value)? cancelAddingQuote,
    TResult Function(_ConfirmAddingQuote value)? confirmAddingQuote,
    required TResult orElse(),
  }) {
    if (confirmAddingQuote != null) {
      return confirmAddingQuote(this);
    }
    return orElse();
  }
}

abstract class _ConfirmAddingQuote implements QuotesEvent {
  const factory _ConfirmAddingQuote() = _$ConfirmAddingQuoteImpl;
}

/// @nodoc
mixin _$QuotesState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() addQuoteInProgress,
    required TResult Function() addQuoteCancel,
    required TResult Function() addQuoteConfirm,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? addQuoteInProgress,
    TResult? Function()? addQuoteCancel,
    TResult? Function()? addQuoteConfirm,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? addQuoteInProgress,
    TResult Function()? addQuoteCancel,
    TResult Function()? addQuoteConfirm,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_AddQuoteInProgress value) addQuoteInProgress,
    required TResult Function(_AddQuoteCancel value) addQuoteCancel,
    required TResult Function(_AddQuoteConfirm value) addQuoteConfirm,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_AddQuoteInProgress value)? addQuoteInProgress,
    TResult? Function(_AddQuoteCancel value)? addQuoteCancel,
    TResult? Function(_AddQuoteConfirm value)? addQuoteConfirm,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_AddQuoteInProgress value)? addQuoteInProgress,
    TResult Function(_AddQuoteCancel value)? addQuoteCancel,
    TResult Function(_AddQuoteConfirm value)? addQuoteConfirm,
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
    required TResult Function() addQuoteInProgress,
    required TResult Function() addQuoteCancel,
    required TResult Function() addQuoteConfirm,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? addQuoteInProgress,
    TResult? Function()? addQuoteCancel,
    TResult? Function()? addQuoteConfirm,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? addQuoteInProgress,
    TResult Function()? addQuoteCancel,
    TResult Function()? addQuoteConfirm,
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
    required TResult Function(_AddQuoteInProgress value) addQuoteInProgress,
    required TResult Function(_AddQuoteCancel value) addQuoteCancel,
    required TResult Function(_AddQuoteConfirm value) addQuoteConfirm,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_AddQuoteInProgress value)? addQuoteInProgress,
    TResult? Function(_AddQuoteCancel value)? addQuoteCancel,
    TResult? Function(_AddQuoteConfirm value)? addQuoteConfirm,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_AddQuoteInProgress value)? addQuoteInProgress,
    TResult Function(_AddQuoteCancel value)? addQuoteCancel,
    TResult Function(_AddQuoteConfirm value)? addQuoteConfirm,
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
abstract class _$$AddQuoteInProgressImplCopyWith<$Res> {
  factory _$$AddQuoteInProgressImplCopyWith(_$AddQuoteInProgressImpl value,
          $Res Function(_$AddQuoteInProgressImpl) then) =
      __$$AddQuoteInProgressImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AddQuoteInProgressImplCopyWithImpl<$Res>
    extends _$QuotesStateCopyWithImpl<$Res, _$AddQuoteInProgressImpl>
    implements _$$AddQuoteInProgressImplCopyWith<$Res> {
  __$$AddQuoteInProgressImplCopyWithImpl(_$AddQuoteInProgressImpl _value,
      $Res Function(_$AddQuoteInProgressImpl) _then)
      : super(_value, _then);

  /// Create a copy of QuotesState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AddQuoteInProgressImpl implements _AddQuoteInProgress {
  const _$AddQuoteInProgressImpl();

  @override
  String toString() {
    return 'QuotesState.addQuoteInProgress()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AddQuoteInProgressImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() addQuoteInProgress,
    required TResult Function() addQuoteCancel,
    required TResult Function() addQuoteConfirm,
  }) {
    return addQuoteInProgress();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? addQuoteInProgress,
    TResult? Function()? addQuoteCancel,
    TResult? Function()? addQuoteConfirm,
  }) {
    return addQuoteInProgress?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? addQuoteInProgress,
    TResult Function()? addQuoteCancel,
    TResult Function()? addQuoteConfirm,
    required TResult orElse(),
  }) {
    if (addQuoteInProgress != null) {
      return addQuoteInProgress();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_AddQuoteInProgress value) addQuoteInProgress,
    required TResult Function(_AddQuoteCancel value) addQuoteCancel,
    required TResult Function(_AddQuoteConfirm value) addQuoteConfirm,
  }) {
    return addQuoteInProgress(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_AddQuoteInProgress value)? addQuoteInProgress,
    TResult? Function(_AddQuoteCancel value)? addQuoteCancel,
    TResult? Function(_AddQuoteConfirm value)? addQuoteConfirm,
  }) {
    return addQuoteInProgress?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_AddQuoteInProgress value)? addQuoteInProgress,
    TResult Function(_AddQuoteCancel value)? addQuoteCancel,
    TResult Function(_AddQuoteConfirm value)? addQuoteConfirm,
    required TResult orElse(),
  }) {
    if (addQuoteInProgress != null) {
      return addQuoteInProgress(this);
    }
    return orElse();
  }
}

abstract class _AddQuoteInProgress implements QuotesState {
  const factory _AddQuoteInProgress() = _$AddQuoteInProgressImpl;
}

/// @nodoc
abstract class _$$AddQuoteCancelImplCopyWith<$Res> {
  factory _$$AddQuoteCancelImplCopyWith(_$AddQuoteCancelImpl value,
          $Res Function(_$AddQuoteCancelImpl) then) =
      __$$AddQuoteCancelImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AddQuoteCancelImplCopyWithImpl<$Res>
    extends _$QuotesStateCopyWithImpl<$Res, _$AddQuoteCancelImpl>
    implements _$$AddQuoteCancelImplCopyWith<$Res> {
  __$$AddQuoteCancelImplCopyWithImpl(
      _$AddQuoteCancelImpl _value, $Res Function(_$AddQuoteCancelImpl) _then)
      : super(_value, _then);

  /// Create a copy of QuotesState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AddQuoteCancelImpl implements _AddQuoteCancel {
  const _$AddQuoteCancelImpl();

  @override
  String toString() {
    return 'QuotesState.addQuoteCancel()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AddQuoteCancelImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() addQuoteInProgress,
    required TResult Function() addQuoteCancel,
    required TResult Function() addQuoteConfirm,
  }) {
    return addQuoteCancel();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? addQuoteInProgress,
    TResult? Function()? addQuoteCancel,
    TResult? Function()? addQuoteConfirm,
  }) {
    return addQuoteCancel?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? addQuoteInProgress,
    TResult Function()? addQuoteCancel,
    TResult Function()? addQuoteConfirm,
    required TResult orElse(),
  }) {
    if (addQuoteCancel != null) {
      return addQuoteCancel();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_AddQuoteInProgress value) addQuoteInProgress,
    required TResult Function(_AddQuoteCancel value) addQuoteCancel,
    required TResult Function(_AddQuoteConfirm value) addQuoteConfirm,
  }) {
    return addQuoteCancel(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_AddQuoteInProgress value)? addQuoteInProgress,
    TResult? Function(_AddQuoteCancel value)? addQuoteCancel,
    TResult? Function(_AddQuoteConfirm value)? addQuoteConfirm,
  }) {
    return addQuoteCancel?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_AddQuoteInProgress value)? addQuoteInProgress,
    TResult Function(_AddQuoteCancel value)? addQuoteCancel,
    TResult Function(_AddQuoteConfirm value)? addQuoteConfirm,
    required TResult orElse(),
  }) {
    if (addQuoteCancel != null) {
      return addQuoteCancel(this);
    }
    return orElse();
  }
}

abstract class _AddQuoteCancel implements QuotesState {
  const factory _AddQuoteCancel() = _$AddQuoteCancelImpl;
}

/// @nodoc
abstract class _$$AddQuoteConfirmImplCopyWith<$Res> {
  factory _$$AddQuoteConfirmImplCopyWith(_$AddQuoteConfirmImpl value,
          $Res Function(_$AddQuoteConfirmImpl) then) =
      __$$AddQuoteConfirmImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AddQuoteConfirmImplCopyWithImpl<$Res>
    extends _$QuotesStateCopyWithImpl<$Res, _$AddQuoteConfirmImpl>
    implements _$$AddQuoteConfirmImplCopyWith<$Res> {
  __$$AddQuoteConfirmImplCopyWithImpl(
      _$AddQuoteConfirmImpl _value, $Res Function(_$AddQuoteConfirmImpl) _then)
      : super(_value, _then);

  /// Create a copy of QuotesState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AddQuoteConfirmImpl implements _AddQuoteConfirm {
  const _$AddQuoteConfirmImpl();

  @override
  String toString() {
    return 'QuotesState.addQuoteConfirm()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AddQuoteConfirmImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() addQuoteInProgress,
    required TResult Function() addQuoteCancel,
    required TResult Function() addQuoteConfirm,
  }) {
    return addQuoteConfirm();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? addQuoteInProgress,
    TResult? Function()? addQuoteCancel,
    TResult? Function()? addQuoteConfirm,
  }) {
    return addQuoteConfirm?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? addQuoteInProgress,
    TResult Function()? addQuoteCancel,
    TResult Function()? addQuoteConfirm,
    required TResult orElse(),
  }) {
    if (addQuoteConfirm != null) {
      return addQuoteConfirm();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_AddQuoteInProgress value) addQuoteInProgress,
    required TResult Function(_AddQuoteCancel value) addQuoteCancel,
    required TResult Function(_AddQuoteConfirm value) addQuoteConfirm,
  }) {
    return addQuoteConfirm(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_AddQuoteInProgress value)? addQuoteInProgress,
    TResult? Function(_AddQuoteCancel value)? addQuoteCancel,
    TResult? Function(_AddQuoteConfirm value)? addQuoteConfirm,
  }) {
    return addQuoteConfirm?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_AddQuoteInProgress value)? addQuoteInProgress,
    TResult Function(_AddQuoteCancel value)? addQuoteCancel,
    TResult Function(_AddQuoteConfirm value)? addQuoteConfirm,
    required TResult orElse(),
  }) {
    if (addQuoteConfirm != null) {
      return addQuoteConfirm(this);
    }
    return orElse();
  }
}

abstract class _AddQuoteConfirm implements QuotesState {
  const factory _AddQuoteConfirm() = _$AddQuoteConfirmImpl;
}
