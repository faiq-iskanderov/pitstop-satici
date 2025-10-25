import 'package:flutter/material.dart';

class WelcomeNotifier extends ChangeNotifier{
  bool show = false;

  void change() {
    show = true;
    notifyListeners();
  }
}