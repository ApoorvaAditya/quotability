import 'package:app_core/app_core.dart';
import 'package:app_responsive/app_responsive.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' show Some;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/design_system/adaptive_buttons.dart';
import 'package:quotability/design_system/adaptive_confirmation.dart';
import 'package:quotability/design_system/adaptive_date_picker.dart';
import 'package:quotability/design_system/app_icon.dart';
import 'package:quotability/features/quotes/domain/value_objects/person_name.dart';
import 'package:quotability/features/quotes/domain/value_objects/place_label.dart';
import 'package:quotability/features/quotes/domain/value_objects/quote_situation.dart';
import 'package:quotability/features/quotes/domain/value_objects/quote_words.dart';
import 'package:quotability/features/quotes/domain/value_objects/speech_verb.dart';
import 'package:quotability/features/quotes/presentation/bloc/add_quote_bloc.dart';
import 'package:quotability/features/quotes/presentation/l10n/quotes_failure_message.dart';
import 'package:quotability/features/quotes/presentation/models/quote_draft.dart';
import 'package:quotability/features/quotes/presentation/widgets/quote_text.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/app_tokens.dart';
import 'package:quotability/theme/theme_context.dart';

/// Quick capture: the words first, at full size, and everything else one tap
/// away as chips. Return starts a reply; swiping up (or Save) saves.
///
/// Expects an [AddQuoteBloc] above it; closes once the quote is saved.
class AddQuoteView extends HookWidget {
  /// Creates the view. [today] is the day a new quote was said on unless it
  /// is changed.
  const new({required this.today, super.key});

  /// Today, from the injected clock.
  final CalendarDate today;

  /// The earliest day that can be picked.
  static final CalendarDate earliest = CalendarDate.of(DateTime(1900));

  /// How fast an upward swipe must be to save, in logical pixels a second.
  static const double saveSwipeVelocity = 600;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final draft = useState(QuoteDraft(saidOn: today));
    final state = context.watch<AddQuoteBloc>().state;
    final saving = state.status is AddQuoteSaving;
    final newQuote = draft.value.newQuote;
    // Null while there is nothing valid to save, or a save is running.
    final save = saving
        ? null
        : newQuote
              .map(
                (quote) =>
                    () => context.read<AddQuoteBloc>().add(
                      AddQuoteEvent.saved(quote),
                    ),
              )
              .toNullable();

    Future<void> close() async {
      final router = GoRouter.of(context);
      final discard =
          !draft.value.hasText ||
          await confirmDestructiveAction(
            context,
            title: l10n.addQuoteDiscardTitle,
            message: l10n.addQuoteDiscardMessage,
            confirmLabel: l10n.addQuoteDiscardConfirm,
            cancelLabel: l10n.addQuoteKeepEditing,
          );
      if (discard) router.pop();
    }

    Future<void> chooseDay() async {
      final picked = await pickDate(
        context,
        title: l10n.addQuoteSaidOnPickerTitle,
        initial: draft.value.saidOn,
        first: earliest,
        last: today,
      );
      if (picked != null && context.mounted) {
        draft.value = draft.value.copyWith(saidOn: picked);
      }
    }

    return BlocListener<AddQuoteBloc, AddQuoteState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) => switch (state.status) {
        AddQuoteDone() => context.pop(),
        AddQuoteFailed(:final failure) =>
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(content: Text(failure.message(context.l10n))),
            ),
        AddQuoteEditing() || AddQuoteSaving() => null,
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: AdaptiveIconButton(
            icon: AppIcons.close,
            label: l10n.addQuoteCancelButton,
            emphasis: ButtonEmphasis.subtle,
            onPressed: close,
          ),
          actions: [
            Padding(
              padding: EdgeInsetsDirectional.only(end: spacing.sm),
              child: AdaptiveButton(
                label: l10n.addQuoteSaveButton,
                onPressed: save,
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: ConstrainedContent(
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.all(spacing.md),
                    children: [
                      for (final (index, turn) in draft.value.turns.indexed)
                        _LineEditor(
                          key: ValueKey(turn.key),
                          turn: turn,
                          isFirst: index == 0,
                          autofocus: index == draft.value.turns.length - 1,
                          canRemove: draft.value.canRemoveTurn,
                          recentSpeakers: state.recentSpeakers,
                          onChanged: (change) => draft.value = draft.value
                              .updateTurn(turn.key, change),
                          onReply: () =>
                              draft.value = draft.value.withNewTurn(),
                          onRemove: () =>
                              draft.value = draft.value.withoutTurn(turn.key),
                        ),
                      SizedBox(height: spacing.md),
                      Wrap(
                        spacing: spacing.sm,
                        runSpacing: spacing.sm,
                        children: [
                          ActionChip(
                            avatar: Icon(AppIcons.calendar.of(context)),
                            label: Text(
                              draft.value.saidOn == today
                                  ? l10n.addQuoteToday
                                  : l10n.addQuoteDay(draft.value.saidOn.local),
                            ),
                            tooltip: l10n.addQuoteSaidOnPickerTitle,
                            onPressed: chooseDay,
                          ),
                          FilterChip(
                            avatar: Icon(AppIcons.private.of(context)),
                            label: Text(l10n.addQuotePrivateLabel),
                            selected: draft.value.isPrivate,
                            showCheckmark: false,
                            onSelected: (value) => draft.value = draft.value
                                .copyWith(isPrivate: value),
                          ),
                        ],
                      ),
                      _OptionalChipField(
                        chipLabel: l10n.addQuoteWhereChip,
                        fieldLabel: l10n.addQuotePlaceLabel,
                        maxLength: PlaceLabel.maxLength,
                        onChanged: (text) =>
                            draft.value = draft.value.copyWith(place: text),
                      ),
                      _OptionalChipField(
                        chipLabel: l10n.addQuoteWhenChip,
                        fieldLabel: l10n.addQuoteSituationLabel,
                        hint: l10n.addQuoteSituationHint,
                        maxLength: QuoteSituation.maxLength,
                        onChanged: (text) =>
                            draft.value = draft.value.copyWith(situation: text),
                      ),
                    ],
                  ),
                ),
                // Outside the list, so its scrolling never takes the swipe.
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onVerticalDragEnd: (details) {
                    if ((details.primaryVelocity ?? 0) < -saveSwipeVelocity) {
                      save?.call();
                    }
                  },
                  child: Padding(
                    padding: EdgeInsets.all(spacing.md),
                    child: Text(
                      l10n.addQuoteSwipeHint,
                      textAlign: TextAlign.center,
                      style: context.textTheme.labelMedium?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One line: the words at full size, then who said it, how, and to whom.
class _LineEditor extends HookWidget {
  const new({
    required this.turn,
    required this.isFirst,
    required this.autofocus,
    required this.canRemove,
    required this.recentSpeakers,
    required this.onChanged,
    required this.onReply,
    required this.onRemove,
    super.key,
  });

  final TurnDraft turn;
  final bool isFirst;
  final bool autofocus;
  final bool canRemove;
  final List<PersonName> recentSpeakers;
  final ValueChanged<TurnDraft Function(TurnDraft)> onChanged;
  final VoidCallback onReply;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final controller = useTextEditingController(text: turn.words);
    final typingName = useState(false);
    final verbStyle = VerbStyle.of(SpeechVerb.create(turn.verb).toOption());
    final speakerKey = SearchText.of(turn.speaker).folded;
    final verbs = [
      ('', l10n.addQuoteVerbSaid),
      (l10n.addQuoteVerbYelled, l10n.addQuoteVerbYelled),
      (l10n.addQuoteVerbWhispered, l10n.addQuoteVerbWhispered),
      (l10n.addQuoteVerbSang, l10n.addQuoteVerbSang),
      (l10n.addQuoteVerbAsked, l10n.addQuoteVerbAsked),
    ];
    final typedName = PersonName.create(turn.speaker).toOption();
    final typedNameIsNew =
        speakerKey.isNotEmpty &&
        !recentSpeakers.any(
          (name) => SearchText.of(name.value).folded == speakerKey,
        );
    return Padding(
      padding: EdgeInsets.only(bottom: spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  autofocus: autofocus,
                  maxLength: QuoteWords.maxLength,
                  maxLines: null,
                  textInputAction: TextInputAction.next,
                  textCapitalization: TextCapitalization.sentences,
                  style: quoteTextStyle(
                    size: QuoteSizes.forLength(turn.words.length),
                    color: context.colorScheme.onSurface,
                    verbStyle: verbStyle,
                  ),
                  decoration: InputDecoration(
                    hintText: isFirst
                        ? l10n.addQuoteWordsLabel
                        : l10n.addQuoteAddLineButton,
                    filled: false,
                    border: InputBorder.none,
                    counterText: '',
                  ),
                  onChanged: (text) =>
                      onChanged((line) => line.copyWith(words: text)),
                  onSubmitted: (_) => onReply(),
                ),
              ),
              if (canRemove)
                AdaptiveIconButton(
                  icon: AppIcons.delete,
                  label: l10n.addQuoteRemoveLineButton,
                  emphasis: ButtonEmphasis.subtle,
                  onPressed: onRemove,
                ),
            ],
          ),
          Text(
            l10n.addQuoteSpeakerLabel,
            style: context.textTheme.labelMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: spacing.xs),
          Wrap(
            spacing: spacing.sm,
            runSpacing: spacing.xs,
            children: [
              for (final name in recentSpeakers)
                _SpeakerChip(
                  name: name,
                  selected: SearchText.of(name.value).folded == speakerKey,
                  onSelected: (selected) => onChanged(
                    (line) =>
                        line.copyWith(speaker: selected ? name.value : ''),
                  ),
                ),
              if (typedName case Some(:final value)
                  when typedNameIsNew && !typingName.value)
                _SpeakerChip(
                  name: value,
                  selected: true,
                  onSelected: (_) =>
                      onChanged((line) => line.copyWith(speaker: '')),
                ),
              if (!typingName.value)
                ActionChip(
                  avatar: Icon(AppIcons.add.of(context)),
                  label: Text(l10n.addQuoteNewNameChip),
                  onPressed: () => typingName.value = true,
                ),
            ],
          ),
          if (typingName.value)
            _NameField(
              label: l10n.addQuoteSpeakerLabel,
              onChanged: (text) =>
                  onChanged((line) => line.copyWith(speaker: text)),
              onDone: () => typingName.value = false,
            ),
          SizedBox(height: spacing.sm),
          Wrap(
            spacing: spacing.sm,
            runSpacing: spacing.xs,
            children: [
              for (final (value, label) in verbs)
                ChoiceChip(
                  label: Text(label),
                  selected: SearchText.of(turn.verb) == SearchText.of(value),
                  onSelected: (_) =>
                      onChanged((line) => line.copyWith(verb: value)),
                ),
            ],
          ),
          _OptionalChipField(
            chipLabel: l10n.addQuoteSaidToChip,
            fieldLabel: l10n.addQuoteSaidToLabel,
            initial: turn.saidTo,
            maxLength: PersonName.maxLength,
            onChanged: (text) =>
                onChanged((line) => line.copyWith(saidTo: text)),
          ),
        ],
      ),
    );
  }
}

/// A name chip: a dot in the person's colour, filled in when chosen.
class _SpeakerChip extends StatelessWidget {
  const new({
    required this.name,
    required this.selected,
    required this.onSelected,
  });

  final PersonName name;
  final bool selected;
  final ValueChanged<bool> onSelected;

  @override
  Widget build(BuildContext context) => ChoiceChip(
    avatar: CircleAvatar(
      backgroundColor: PersonHue.forName(SearchText.of(name.value).folded)
          .color,
    ),
    label: Text(name.value),
    selected: selected,
    showCheckmark: false,
    onSelected: onSelected,
  );
}

/// A field for a new name, done on Return.
class _NameField extends HookWidget {
  const new({
    required this.label,
    required this.onChanged,
    required this.onDone,
  });

  final String label;
  final ValueChanged<String> onChanged;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController();
    return Padding(
      padding: EdgeInsets.only(top: context.spacing.sm),
      child: TextField(
        controller: controller,
        autofocus: true,
        maxLength: PersonName.maxLength,
        textCapitalization: TextCapitalization.words,
        textInputAction: TextInputAction.done,
        decoration: InputDecoration(labelText: label, counterText: ''),
        onChanged: onChanged,
        onSubmitted: (_) => onDone(),
      ),
    );
  }
}

/// A chip that turns into a text field when tapped, for an optional detail.
/// Starts as the field when there is already text.
class _OptionalChipField extends HookWidget {
  const new({
    required this.chipLabel,
    required this.fieldLabel,
    required this.maxLength,
    required this.onChanged,
    this.hint,
    this.initial = '',
  });

  final String chipLabel;
  final String fieldLabel;
  final String? hint;
  final String initial;
  final int maxLength;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final open = useState(initial.isNotEmpty);
    final controller = useTextEditingController(text: initial);
    return Padding(
      padding: EdgeInsets.only(top: context.spacing.sm),
      child: open.value
          ? TextField(
              controller: controller,
              autofocus: initial.isEmpty,
              maxLength: maxLength,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: fieldLabel,
                hintText: hint,
                counterText: '',
              ),
              onChanged: onChanged,
            )
          : Align(
              alignment: AlignmentDirectional.centerStart,
              child: ActionChip(
                avatar: Icon(AppIcons.add.of(context)),
                label: Text(chipLabel),
                onPressed: () => open.value = true,
              ),
            ),
    );
  }
}
