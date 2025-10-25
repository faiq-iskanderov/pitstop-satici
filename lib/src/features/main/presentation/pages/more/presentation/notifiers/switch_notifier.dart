import 'package:flutter/cupertino.dart';

class SwitchNotifier extends ValueNotifier<bool>{
  SwitchNotifier(): super(true);

  void change(bool newValue) {
    value = newValue;
  }
}