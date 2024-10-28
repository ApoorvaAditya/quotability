import 'dart:developer';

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
    with SingleTickerProviderStateMixin {
  final TextEditingController _quoteController = TextEditingController();
  final TextEditingController _sayerController = TextEditingController();
  final TextEditingController _verbController = TextEditingController();
  final TextEditingController _saidToController = TextEditingController();
  final TextEditingController _contextController = TextEditingController();

  final FocusNode _focusNode = FocusNode();

  late final AnimationController _animationController;
  late final Animation<double> _sizeAnimation;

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

    _focusNode.dispose();

    _animationController.dispose();

    super.dispose();
  }

  void clearAllFields() {
    _quoteController.clear();
    _sayerController.clear();
    _verbController.clear();
    _saidToController.clear();
    _contextController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocListener<QuotesBloc, QuotesState>(
      listenWhen: (_, current) => current.maybeWhen(
        addQuoteInProgress: (_) => true,
        addQuoteCancel: () => true,
        addQuoteConfirm: () => true,
        orElse: () => false,
      ),
      listener: (context, state) {
        state.maybeWhen(
          addQuoteInProgress: (_) {
            _animationController
                .forward()
                .whenComplete(_focusNode.requestFocus);
          },
          addQuoteCancel: () {
            FocusUtilities.closeKeyboard();
            _animationController.reverse().whenCompleteOrCancel(() {
              clearAllFields();
              context
                  .read<QuotesBloc>()
                  .add(const QuotesEvent.addQuoteCancelCompleted());
            });
          },
          addQuoteConfirm: () {
            FocusUtilities.closeKeyboard();
            _animationController.reset();
            clearAllFields();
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
                  Row(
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
                  AddQuoteCardTextFormField(
                    controller: _contextController,
                    hintText: l10n.contextTextFieldHint,
                    onChanged: (_) => _addFormChangedEvent(),
                    textInputAction: TextInputAction.done,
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
