import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AddQuoteCardTextFormField extends StatelessWidget {
  const AddQuoteCardTextFormField({
    required this.controller,
    required this.hintText,
    this.inputFormatters,
    this.maxLines,
    this.textAlign = TextAlign.end,
    this.textInputAction = TextInputAction.next,
    this.style,
    super.key,
  });

  final TextEditingController controller;
  final String hintText;
  final TextAlign textAlign;
  final TextInputAction textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLines;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final fieldStyle = style ?? Theme.of(context).textTheme.titleMedium;
    return TextFormField(
      controller: controller,
      decoration: InputDecoration.collapsed(
        hintText: hintText,
        hintStyle: fieldStyle?.copyWith(
          color:
              Theme.of(context).colorScheme.onPrimaryContainer.withAlpha(128),
        ),
      ),
      inputFormatters: inputFormatters,
      maxLines: maxLines,
      style: fieldStyle,
      textAlign: textAlign,
      textInputAction: textInputAction,
    );
  }
}
