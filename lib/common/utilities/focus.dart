import 'package:flutter/widgets.dart';

class FocusUtilities {
  static void closeKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
  }
}
