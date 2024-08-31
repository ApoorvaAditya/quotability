import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/quotes/domain/models/person.dart';

part 'turn.freezed.dart';

@freezed
class Turn with _$Turn {
  factory Turn({
    required String id,
    required String utterance,
    Person? sayer,
    String? verb,
    Person? saidTo,
    String? context,
  }) = _Turn;
}
