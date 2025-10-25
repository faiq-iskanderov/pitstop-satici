
import 'package:flutter/material.dart';

class Appbarname extends ValueNotifier<String>{
  Appbarname(): super("");

  void setTitle(String newTitle) {
    value = newTitle;
  }

}