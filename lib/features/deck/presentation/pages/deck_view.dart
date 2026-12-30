import 'dart:async';

import 'package:app_responsive/app_responsive.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' show Some;
import 'package:material_ui/material_ui.dart';
import 'package:quotability/design_system/adaptive_buttons.dart';
import 'package:quotability/design_system/app_icon.dart';
import 'package:quotability/features/deck/presentation/bloc/deck_bloc.dart';
import 'package:quotability/features/deck/presentation/l10n/deck_messages.dart';
import 'package:quotability/features/deck/presentation/widgets/deck_card.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/people/presentation/routes/people_route.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/presentation/routes/quotes_route.dart';
import 'package:quotability/features/settings/presentation/routes/settings_route.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/app_tokens.dart';
import 'package:quotability/theme/theme_context.dart';

/// The home screen: a stack of quote cards, one in front. Swipe for the
/// next, pull down to shuffle, double tap for a favourite, tap to open it.
/// Search opens the list of every quote. Expects a [DeckBloc] above it.
class DeckView extends StatelessWidget {
  /// Creates the view.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _reloadAfter(
          context,
          (context) => const AddQuoteRoute().push<void>(context),
        ),
        icon: Icon(AppIcons.add.of(context)),
        label: Text(l10n.quotesAddButton),
      ),
      body: SafeArea(
        child: ConstrainedContent(
          child: BlocConsumer<DeckBloc, DeckState>(
            listenWhen: (previous, current) => switch (current) {
              DeckReady(problem: Some()) => previous != current,
              _ => false,
            },
            listener: (context, state) {
              if (state case DeckReady(problem: Some(value: final failure))) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(content: Text(failure.message(l10n))),
                  );
              }
            },
            builder: (context, state) => Column(
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    spacing.md,
                    spacing.sm,
                    spacing.xs,
                    spacing.sm,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _SearchPill(
                          saved: switch (state) {
                            DeckReady(:final saved) ||
                            DeckEmpty(:final saved) => saved,
                            DeckLoading() || DeckError() => 0,
                          },
                          onPressed: () => _reloadAfter(
                            context,
                            (context) =>
                                const QuotesRoute().push<void>(context),
                          ),
                        ),
                      ),
                      AdaptiveIconButton(
                        icon: AppIcons.settings,
                        label: l10n.settingsOpenTooltip,
                        emphasis: ButtonEmphasis.subtle,
                        onPressed: () =>
                            const SettingsRoute().push<void>(context),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: switch (state) {
                    DeckLoading() => Center(
                      child: CircularProgressIndicator.adaptive(
                        semanticsLabel: l10n.loadingSemanticLabel,
                      ),
                    ),
                    DeckError(:final failure) => _Problem(
                      message: failure.message(l10n),
                      onRetry: () => context.read<DeckBloc>().add(
                        const DeckEvent.started(),
                      ),
                    ),
                    DeckEmpty() => const _Empty(),
                    final DeckReady ready => _Stack(
                      state: ready,
                      onNext: () =>
                          context.read<DeckBloc>().add(const DeckEvent.next()),
                      onShuffle: () => context.read<DeckBloc>().add(
                        const DeckEvent.shuffled(),
                      ),
                      onFavorite: (quote) => context.read<DeckBloc>().add(
                        DeckEvent.favoriteToggled(quote),
                      ),
                      onOpen: (quote) => _reloadAfter(
                        context,
                        (context) =>
                            QuoteRoute(id: quote.id.value).push<void>(context),
                      ),
                      onSpeakerPressed: (person) => _reloadAfter(
                        context,
                        (context) =>
                            PersonRoute(id: person.id.value)
                                .push<void>(context),
                      ),
                    ),
                  },
                ),
                // Room for the button floating over the bottom.
                const SizedBox(height: kMinInteractiveDimension * 1.75),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Opens a screen with [open], then deals again: what it changed (a new
  /// quote, a favourite, a renamed person) shows when it closes.
  static Future<void> _reloadAfter(
    BuildContext context,
    Future<void> Function(BuildContext context) open,
  ) async {
    final bloc = context.read<DeckBloc>();
    await open(context);
    bloc.add(const DeckEvent.started());
  }
}

/// Looks like a search field; opens the list, where searching happens.
class _SearchPill extends StatelessWidget {
  const new({required this.saved, required this.onPressed});

  final int saved;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: Material(
      color: context.colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(AppRadii.pill),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onPressed,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: kMinInteractiveDimension,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
            child: Row(
              children: [
                Icon(
                  AppIcons.search.of(context),
                  color: context.colorScheme.onSurfaceVariant,
                ),
                SizedBox(width: context.spacing.sm),
                Expanded(
                  child: Text(
                    context.l10n.deckSearchButton(saved),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.bodyLarge?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

/// The cards: two peeking behind the one in front, which follows the thumb.
class _Stack extends HookWidget {
  const new({
    required this.state,
    required this.onNext,
    required this.onShuffle,
    required this.onFavorite,
    required this.onOpen,
    required this.onSpeakerPressed,
  });

  final DeckReady state;
  final VoidCallback onNext;
  final VoidCallback onShuffle;
  final ValueChanged<Quote> onFavorite;
  final ValueChanged<Quote> onOpen;
  final ValueChanged<Person> onSpeakerPressed;

  /// How far, as a share of the width, a card is dragged before it goes.
  static const double throwDistance = 1 / 3;

  /// How fast, in widths a second, a flick sends a card away.
  static const double throwSpeed = 1.5;

  /// How far a pull down shuffles.
  static const double shufflePull = 96;

  /// How long a card takes to fly off.
  static const Duration flyOff = Duration(milliseconds: 200);

  /// The spring a card settles back on.
  static const SpringDescription settle = SpringDescription(
    mass: 1,
    stiffness: 300,
    damping: 24,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final lessMotion = MediaQuery.disableAnimationsOf(context);
    // The drag, as a share of the width: 0 at rest, ±1 a full width away.
    final drag = useAnimationController(lowerBound: -2, upperBound: 2);
    final pull = useState<double>(0);
    final top = state.top;
    final behind = state.upcoming(3).skip(1).toList();

    void next() {
      drag.value = 0;
      unawaited(HapticFeedback.selectionClick());
      onNext();
    }

    void shuffle() {
      unawaited(HapticFeedback.mediumImpact());
      onShuffle();
    }

    void favorite() {
      unawaited(HapticFeedback.lightImpact());
      onFavorite(top);
    }

    return Padding(
      // Room above for the cards that peek out behind.
      padding: EdgeInsetsDirectional.fromSTEB(
        spacing.md,
        spacing.md,
        spacing.md,
        0,
      ),
      child: Column(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                Future<void> released(DragEndDetails details) async {
                  final speed = details.velocity.pixelsPerSecond.dx / width;
                  final away =
                      drag.value.abs() > throwDistance ||
                      speed.abs() > throwSpeed;
                  if (away && !lessMotion) {
                    final side = (drag.value + speed).isNegative ? -1.5 : 1.5;
                    await drag.animateTo(
                      side,
                      duration: flyOff,
                      curve: Curves.easeOut,
                    );
                    next();
                  } else if (away) {
                    next();
                  } else if (lessMotion) {
                    drag.value = 0;
                  } else {
                    await drag.animateWith(
                      SpringSimulation(settle, drag.value, 0, speed),
                    );
                  }
                }

                return Transform.translate(
                  offset: Offset(0, pull.value * 0.4),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      for (final (index, quote)
                          in behind.indexed.toList().reversed)
                        Transform.translate(
                          offset: Offset(0, -spacing.sm * (index + 1)),
                          child: Transform.scale(
                            scale: 1 - 0.04 * (index + 1),
                            alignment: Alignment.topCenter,
                            child: ExcludeSemantics(
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: DeckCard.hueOfCard(quote, state.people)
                                      .match(
                                        () => DeckCard.plainGround(context),
                                        (hue) => hue.color,
                                      ),
                                  borderRadius: BorderRadius.circular(
                                    AppRadii.card,
                                  ),
                                  border: Border.all(
                                    color: context.colorScheme.surface,
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      AnimatedBuilder(
                        animation: drag,
                        builder: (context, child) => Transform.translate(
                          offset: Offset(drag.value * width, 0),
                          child: Transform.rotate(
                            angle: drag.value * 0.15,
                            child: child,
                          ),
                        ),
                        child: Semantics(
                          customSemanticsActions: {
                            CustomSemanticsAction(label: l10n.deckNextAction):
                                next,
                            CustomSemanticsAction(
                              label: l10n.deckShuffleAction,
                            ): shuffle,
                            CustomSemanticsAction(
                              label: top.isFavorite
                                  ? l10n.quoteUnfavoriteButton
                                  : l10n.quoteFavoriteButton,
                            ): favorite,
                          },
                          child: GestureDetector(
                            key: const Key('deck-top-card'),
                            onTap: () => onOpen(top),
                            onDoubleTap: favorite,
                            onHorizontalDragUpdate: (details) => drag.value +=
                                details.primaryDelta.orZero / width,
                            onHorizontalDragEnd: released,
                            onVerticalDragUpdate: (details) => pull.value =
                                (pull.value + details.primaryDelta.orZero)
                                    .clamp(0, shufflePull * 1.5),
                            onVerticalDragEnd: (_) {
                              if (pull.value >= shufflePull) shuffle();
                              pull.value = 0;
                            },
                            child: DeckCard(
                              key: ValueKey(top.id),
                              quote: top,
                              people: state.people,
                              today: state.today,
                              onSpeakerPressed: onSpeakerPressed,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Row(
            children: [
              AdaptiveIconButton(
                icon: AppIcons.shuffle,
                label: l10n.deckShuffleAction,
                emphasis: ButtonEmphasis.subtle,
                onPressed: shuffle,
              ),
              Expanded(
                child: Text(
                  l10n.deckHint,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              AdaptiveIconButton(
                icon: AppIcons.next,
                label: l10n.deckNextAction,
                emphasis: ButtonEmphasis.subtle,
                onPressed: next,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

extension on double? {
  double get orZero => this ?? 0;
}

/// A new install: one card in ink (chalk at night), saying something will
/// come.
class _Empty extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: Material(
      color: context.colorScheme.inverseSurface,
      borderRadius: BorderRadius.circular(AppRadii.card),
      child: Padding(
        padding: EdgeInsets.all(context.spacing.lg),
        child: Align(
          alignment: AlignmentDirectional.bottomStart,
          child: Text(
            context.l10n.deckEmpty,
            style: TextStyle(
              fontFamily: AppFonts.quote,
              fontSize: 40,
              height: 1.05,
              color: context.colorScheme.onInverseSurface,
            ),
          ),
        ),
      ),
    ),
  );
}

class _Problem extends StatelessWidget {
  const new({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: EdgeInsets.all(context.spacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            liveRegion: true,
            child: Text(message, textAlign: TextAlign.center),
          ),
          SizedBox(height: context.spacing.sm),
          AdaptiveButton(
            label: context.l10n.retryButtonLabel,
            onPressed: onRetry,
          ),
        ],
      ),
    ),
  );
}
