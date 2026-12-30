import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/features/quotes/domain/entities/turn.dart';
import 'package:quotability/features/quotes/domain/value_objects/place_label.dart';
import 'package:quotability/features/quotes/domain/value_objects/quote_situation.dart';
import 'package:quotability/features/quotes/domain/value_objects/tag_name.dart';

part 'quote.freezed.dart';

/// Something people said, saved to remember. Holds only validated values, so
/// it is always valid: it has at least one [turns], a day it was said on,
/// and the moments it was saved and last changed.
@freezed
abstract class Quote with _$Quote {
  /// Creates a quote from already-validated parts.
  const factory({
    required UniqueId id,
    required NonEmptyList<Turn> turns,
    required CalendarDate saidOn,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default(None()) Option<QuoteSituation> situation,
    @Default(None()) Option<PlaceLabel> place,
    @Default(false) bool isFavorite,
    @Default(false) bool isPrivate,
    @Default(IListConst<TagName>([])) IList<TagName> tags,
  }) = _Quote;

  const new _();

  /// Whether a word of the quote (its turns, who was in it, the situation,
  /// the place or a tag) starts with [query]. An empty query finds every
  /// quote.
  bool matches(SearchText query) =>
      turns.items.any((turn) => turn.matches(query)) ||
      [
        if (situation case Some(:final value)) value.value,
        if (place case Some(:final value)) value.value,
        for (final tag in tags) tag.value,
      ].any((text) => query.finds(SearchText.of(text)));

  /// This quote, marked as a favourite if it was not one, and unmarked if it
  /// was.
  Quote toggledFavorite() => copyWith(isFavorite: !isFavorite);

  /// Newest first: by the day it was said on, then by when it was saved.
  static int newestFirst(Quote a, Quote b) =>
      switch (b.saidOn.compareTo(a.saidOn)) {
        0 => b.createdAt.compareTo(a.createdAt),
        final order => order,
      };
}
