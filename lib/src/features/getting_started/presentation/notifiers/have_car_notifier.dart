import 'package:flutter/cupertino.dart';

class HaveCarNotifier extends ValueNotifier<bool>{
  HaveCarNotifier(): super(false);

  void change(bool newValue) {
    value = newValue;
  }
  
}