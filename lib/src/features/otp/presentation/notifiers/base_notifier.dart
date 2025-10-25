import 'package:flutter/material.dart';
import 'package:Pitstop_Partner/src/features/otp/enums/base_enum.dart';

class BaseNotifier extends ValueNotifier<String>{
  BaseNotifier(): super(BaseEnum.login.name);

  void change(String newValue) {
    value = newValue;
  }
}