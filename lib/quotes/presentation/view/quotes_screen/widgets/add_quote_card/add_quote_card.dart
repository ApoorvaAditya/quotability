import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotability/common/common.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/quotes/presentation/presentation.dart';
import 'package:quotability/quotes/presentation/view/quotes_screen/widgets/add_quote_card/add_quote_card_text_form_field.dart';

class AddQuoteCard extends StatefulWidget {
  const AddQuoteCard({super.key});

  @override
  State<AddQuoteCard> createState() => _AddQuoteCardState();
}

class _AddQuoteCardState extends State<AddQuoteCard>
    with TickerProviderStateMixin {
  final TextEditingController _quoteController = TextEditingController();
  final TextEditingController _sayerController = TextEditingController();
  final TextEditingController _verbController = TextEditingController();
  final TextEditingController _saidToController = TextEditingController();
  final TextEditingController _contextController = TextEditingController();

  final FocusNode _focusNode = FocusNode();

  late final AnimationController _cardAnimationController = AnimationController(
    vsync: this,
    duration: AppDurations.animationDuration,
  );
  late final Animation<double> _cardSizeAnimation = CurvedAnimation(
    parent: _cardAnimationController,
    curve: AppCurves.animationCurve,
  );
  late final AnimationController _textFieldSizeAnimationController =
      AnimationController(
    vsync: this,
    duration: AppDurations.animationDuration,
  )..value = 1;
  late final Animation<double> _textFieldSizeAnimation = Tween<double>(
    begin: 0,
    end: 1,
  ).animate(_textFieldSizeAnimationController);
  late final Animation<double> _textFieldSizeNoAnimation =
      const AlwaysStoppedAnimation(1);

  @override
  void dispose() {
    _quoteController.dispose();
    _sayerController.dispose();
    _verbController.dispose();
    _saidToController.dispose();
    _contextController.dispose();

    _focusNode.dispose();

    _cardAnimationController.dispose();

    super.dispose();
  }

  void clearAllFields() {
    _quoteController.clear();
    _sayerController.clear();
    _verbController.clear();
    _saidToController.clear();
    _contextController.clear();
  }

  void _addFormChangedEvent() {
    context.read<QuotesBloc>().add(
          QuotesEvent.addQuoteFormChanged(
            quote: _quoteController.text,
            sayer: _sayerController.text,
            verb: _verbController.text,
            saidTo: _saidToController.text,
            context: _contextController.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocListener<QuotesBloc, QuotesState>(
      listenWhen: (_, current) => current.maybeWhen(
        addQuoteInProgress: (_, __) => true,
        addQuoteCancel: (_) => true,
        addQuoteConfirm: (_, __) => true,
        orElse: () => false,
      ),
      listener: (context, state) {
        state.maybeWhen(
          addQuoteInProgress: (_, __) {
            _cardAnimationController
                .forward()
                .whenComplete(_focusNode.requestFocus);
          },
          addQuoteCancel: (_) {
            FocusUtilities.closeKeyboard();
            _cardAnimationController.reverse().whenCompleteOrCancel(() {
              clearAllFields();
              _textFieldSizeAnimationController.value = 1;
              context
                  .read<QuotesBloc>()
                  .add(const QuotesEvent.addQuoteCancelCompleted());
            });
          },
          addQuoteConfirm: (_, quote) {
            FocusUtilities.closeKeyboard();
            _textFieldSizeAnimationController
                .reverse()
                .whenCompleteOrCancel(() {
              clearAllFields();
              _cardAnimationController.reset();
              _textFieldSizeAnimationController.value = 1;
              context
                  .read<QuotesBloc>()
                  .add(QuotesEvent.addQuoteConfirmCompleted(quote: quote));
            });
          },
          orElse: () {},
        );
      },
      child: SizeTransition(
        sizeFactor: _cardSizeAnimation,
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
                  AddQuoteCardTextFormField(
                    controller: _quoteController,
                    hintText: l10n.quoteTextFieldHint,
                    focusNode: _focusNode,
                    onChanged: (_) => _addFormChangedEvent(),
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  AddQuoteCardTextFormField(
                    controller: _sayerController,
                    hintText: l10n.authorTextFieldHint,
                    inputFormatters: [PrefixTextInputFormatter(prefix: '- ')],
                    onChanged: (_) => _addFormChangedEvent(),
                  ),
                  SizeTransition(
                    axisAlignment: -1,
                    sizeFactor: (_verbController.text.isEmpty &&
                            _saidToController.text.isEmpty)
                        ? _textFieldSizeAnimation
                        : _textFieldSizeNoAnimation,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        IntrinsicWidth(
                          child: AddQuoteCardTextFormField(
                            controller: _verbController,
                            hintText: l10n.verbTextFieldHint,
                            onChanged: (_) => _addFormChangedEvent(),
                          ),
                        ),
                        Text(
                          l10n.verbSaidToConjunction,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        IntrinsicWidth(
                          child: AddQuoteCardTextFormField(
                            controller: _saidToController,
                            hintText: l10n.saidToTextFieldHint,
                            onChanged: (_) => _addFormChangedEvent(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  BlocSelector<QuotesBloc, QuotesState, Animation<double>>(
                    selector: (state) {
                      return state.maybeWhen(
                        addQuoteConfirm: (_, quote) {
                          if (quote.turns.isEmpty ||
                              quote.turns.first.context.isEmpty) {
                            return _textFieldSizeAnimation;
                          }
                          return _textFieldSizeNoAnimation;
                        },
                        orElse: () => _textFieldSizeAnimation,
                      );
                    },
                    builder: (context, sizeAnimation) {
                      return SizeTransition(
                        axisAlignment: -1,
                        sizeFactor: sizeAnimation,
                        child: AddQuoteCardTextFormField(
                          controller: _contextController,
                          hintText: l10n.contextTextFieldHint,
                          onChanged: (_) => _addFormChangedEvent(),
                          textInputAction: TextInputAction.done,
                        ),
                      );
                    },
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
