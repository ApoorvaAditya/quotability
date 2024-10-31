import 'package:flutter/material.dart';

class QuoteCardText extends StatelessWidget {
  const QuoteCardText(
    this.text, {
    this.style,
    this.textAlign = TextAlign.end,
    super.key,
  });

  final String text;
  final TextStyle? style;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: style ?? Theme.of(context).textTheme.titleMedium,
      textAlign: textAlign,
    );
  }
}
