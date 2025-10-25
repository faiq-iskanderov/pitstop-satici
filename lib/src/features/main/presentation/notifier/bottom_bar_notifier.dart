import 'package:flutter/cupertino.dart';

class BottomBarNotifier extends ValueNotifier<int>{
  BottomBarNotifier(): super(0);

  void change(int newIndex) {
    value = newIndex;
  }
}