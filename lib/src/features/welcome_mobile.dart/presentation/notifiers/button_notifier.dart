
import 'package:flutter/material.dart';

class ButtonNotifier extends ChangeNotifier{

  bool checkbox = false;
  bool textlength = false;
  bool disabled = true;

  void setTextLength() {
    textlength = true;
    notifyListeners();
  }

  void changeCheckBoxValue(bool newValue) {
    checkbox = newValue;
    notifyListeners();
  }

  void changeTextLengthValue (bool newValue) {
    textlength = newValue;
    notifyListeners();
  }

  void check() {
    if (checkbox == true && textlength == true) {
      disabled = false;
      notifyListeners();
    } else {
      disabled = true;
      notifyListeners();
    }
  }

  void reset() {
    checkbox = false;
    textlength = false;
    disabled = true;
  }


}