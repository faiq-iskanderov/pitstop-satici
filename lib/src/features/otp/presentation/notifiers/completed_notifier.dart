import 'package:flutter/material.dart';

class CompletedNotifier extends ChangeNotifier{
  bool disabled = true;

  void change(bool newValue) {
    disabled = newValue;
    notifyListeners();
  }

  void reset() {
    disabled = true;
    notifyListeners();
  }
}