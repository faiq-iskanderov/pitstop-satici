import 'package:flutter/material.dart';

class IndexNotifier extends ValueNotifier<int>{
  IndexNotifier(): super(0);

  void set(int index) {
    value = index;
  }

}