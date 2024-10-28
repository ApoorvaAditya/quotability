import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/quotes/domain/models/person.dart';

part 'turn.freezed.dart';

@freezed
class Turn with _$Turn {
  const factory Turn({
    @Default('') String utterance,
    @Default(Person()) Person sayer,
    @Default('') String verb,
    @Default(Person()) Person saidTo,
    @Default('') String context,
  }) = _Turn;
}
