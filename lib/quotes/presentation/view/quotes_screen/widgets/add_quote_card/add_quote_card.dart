import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotability/common/common.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/quotes/presentation/presentation.dart';

class AddQuoteCard extends StatefulWidget {
  const AddQuoteCard({super.key});

  @override
  State<AddQuoteCard> createState() => _AddQuoteCardState();
}

class _AddQuoteCardState extends State<AddQuoteCard>
    with SingleTickerProviderStateMixin {
  final TextEditingController _quoteController = TextEditingController();
  final TextEditingController _sayerController = TextEditingController();
  final TextEditingController _verbController = TextEditingController();
  final TextEditingController _saidToController = TextEditingController();
  final TextEditingController _contextController = TextEditingController();

  late final AnimationController _animationController;
  late final Animation<double> _sizeAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: AppDurations.animationDuration,
    );
    _sizeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: AppCurves.animationCurve,
    );
  }

  @override
  void dispose() {
    _quoteController.dispose();
    _sayerController.dispose();
    _verbController.dispose();
    _saidToController.dispose();
    _contextController.dispose();

    _animationController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocListener<QuotesBloc, QuotesState>(
      listener: (context, state) {
        state.maybeWhen(
          addQuoteInProgress: () {
            _animationController.forward();
          },
          addQuoteCancel: () {
            _animationController.reverse().whenCompleteOrCancel(() {
              context
                  .read<QuotesBloc>()
                  .add(const QuotesEvent.addQuoteCancelCompleted());
            });
          },
          addQuoteConfirm: () {
            _animationController.reset();
            context
                .read<QuotesBloc>()
                .add(const QuotesEvent.addQuoteConfirmCompleted());
          },
          orElse: () {},
        );
      },
      child: SizeTransition(
        sizeFactor: _sizeAnimation,
        axisAlignment: -1,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.size16,
              vertical: AppSizes.size16,
            ),
            child: Form(
              child: Column(
                children: [
                  TextFormField(
                    controller: _quoteController,
                    decoration: InputDecoration.collapsed(
                      hintText: l10n.quoteTextFieldHint,
                      hintStyle:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onPrimaryContainer
                                    .withAlpha(128),
                              ),
                    ),
                    maxLines: null,
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                    textInputAction: TextInputAction.next,
                  ),
                  TextFormField(
                    controller: _sayerController,
                    decoration: InputDecoration.collapsed(
                      hintText: l10n.authorTextFieldHint,
                      hintStyle:
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onPrimaryContainer
                                    .withAlpha(128),
                              ),
                    ),
                    inputFormatters: [PrefixTextInputFormatter(prefix: '- ')],
                    style: Theme.of(context).textTheme.titleMedium,
                    textAlign: TextAlign.end,
                    textInputAction: TextInputAction.next,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      IntrinsicWidth(
                        child: TextFormField(
                          controller: _verbController,
                          decoration: InputDecoration.collapsed(
                            hintText: l10n.verbTextFieldHint,
                            hintStyle: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onPrimaryContainer
                                      .withAlpha(128),
                                ),
                          ),
                          maxLines: null,
                          style: Theme.of(context).textTheme.titleMedium,
                          textAlign: TextAlign.end,
                          textInputAction: TextInputAction.done,
                        ),
                      ),
                      Text(
                        l10n.verbSaidToConjunction,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      IntrinsicWidth(
                        child: TextFormField(
                          controller: _saidToController,
                          decoration: InputDecoration.collapsed(
                            hintText: l10n.saidToTextFieldHint,
                            hintStyle: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onPrimaryContainer
                                      .withAlpha(128),
                                ),
                          ),
                          maxLines: null,
                          style: Theme.of(context).textTheme.titleMedium,
                          textAlign: TextAlign.end,
                          textInputAction: TextInputAction.done,
                        ),
                      ),
                    ],
                  ),
                  TextFormField(
                    controller: _contextController,
                    decoration: InputDecoration.collapsed(
                      hintText: l10n.contextTextFieldHint,
                      hintStyle:
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onPrimaryContainer
                                    .withAlpha(128),
                              ),
                    ),
                    inputFormatters: [PrefixTextInputFormatter(prefix: '- ')],
                    style: Theme.of(context).textTheme.titleMedium,
                    textAlign: TextAlign.end,
                    textInputAction: TextInputAction.next,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
