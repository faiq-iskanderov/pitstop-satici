import 'package:flutter/material.dart';

class FieldNotifier extends ChangeNotifier {
  final TextEditingController controller = TextEditingController();
  final FocusNode focusNode = FocusNode();
  bool isFocused = false;

  FieldNotifier() {
    focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    isFocused = focusNode.hasFocus;
    notifyListeners();
  }

  @override
  void dispose() {
    controller.dispose();
    focusNode.removeListener(_onFocusChange);
    focusNode.dispose();
    super.dispose();
  }
}
