import 'package:flutter/services.dart';

class PrefixTextInputFormatter extends TextInputFormatter {
  PrefixTextInputFormatter({required this.prefix});

  final String prefix;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isNotEmpty && oldValue.text.isEmpty) {
      return newValue.copyWith(
        text: '$prefix${newValue.text}',
        selection: TextSelection.collapsed(
          offset: prefix.length + newValue.text.length,
        ),
      );
    }
    if (newValue.text == prefix) {
      return newValue.copyWith(
        text: '',
        selection: const TextSelection.collapsed(offset: 0),
      );
    }
    return newValue;
  }
}
