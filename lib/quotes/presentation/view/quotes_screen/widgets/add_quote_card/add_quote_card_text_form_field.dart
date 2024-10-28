import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AddQuoteCardTextFormField extends StatelessWidget {
  const AddQuoteCardTextFormField({
    required this.controller,
    required this.hintText,
    this.focusNode,
    this.inputFormatters,
    this.maxLines,
    this.onChanged,
    this.style,
    this.textAlign = TextAlign.end,
    this.textInputAction = TextInputAction.next,
    super.key,
  });

  final TextEditingController controller;
  final String hintText;
  final TextAlign textAlign;
  final TextInputAction textInputAction;
  final FocusNode? focusNode;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLines;
  final void Function(String)? onChanged;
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
      focusNode: focusNode,
      inputFormatters: inputFormatters,
      maxLines: maxLines,
      onChanged: onChanged,
      style: fieldStyle,
      textAlign: textAlign,
      textInputAction: textInputAction,
    );
  }
}
