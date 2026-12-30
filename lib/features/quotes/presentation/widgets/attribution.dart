import 'package:fpdart/fpdart.dart';
import 'package:quotability/features/quotes/domain/entities/turn.dart';
import 'package:quotability/l10n/l10n.dart';

/// Who said a turn, how, and to whom, in words ("Mom shouted to Dad").
/// `None` when the turn names nobody and no verb.
Option<String> attributionOf(Turn turn, AppLocalizations l10n) {
  final verb = turn.verb.map((verb) => verb.value);
  return switch ((
    turn.speaker.map((name) => name.value),
    verb,
    turn.saidTo.map((name) => name.value),
  )) {
    (Some(value: final speaker), None(), None()) => Some(
      l10n.quoteBySpeaker(speaker),
    ),
    (Some(value: final speaker), Some(value: final verb), None()) => Some(
      l10n.quoteBySpeakerVerb(speaker, verb),
    ),
    (Some(value: final speaker), None(), Some(value: final to)) => Some(
      l10n.quoteBySpeakerTo(speaker, to),
    ),
    (
      Some(value: final speaker),
      Some(value: final verb),
      Some(value: final to),
    ) =>
      Some(l10n.quoteBySpeakerVerbTo(speaker, verb, to)),
    (None(), None(), Some(value: final to)) => Some(l10n.quoteTo(to)),
    (None(), Some(value: final verb), Some(value: final to)) => Some(
      l10n.quoteVerbTo(verb, to),
    ),
    (None(), Some(value: final verb), None()) => Some(verb),
    (None(), None(), None()) => const None(),
  };
}
