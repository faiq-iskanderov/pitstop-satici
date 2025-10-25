import 'package:flutter/material.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';

class BrandNotifier extends ChangeNotifier {
  String brand = AppTexts.marka;
  String brandLogo = '';
  String model = AppTexts.model;
  String year = AppTexts.il;

  void setYear(String newyear) {
    year = newyear;
    notifyListeners();
  }

  void clearYear() {
    year = AppTexts.il;
    notifyListeners();
  }

  void setBrand(String brandName, String logo) {
    brand = brandName;
    brandLogo = logo;
    notifyListeners();
  }

  void setmodel(String modelName) {
    model = modelName;
    notifyListeners();
  }

  void clearModel() {
    model = AppTexts.model;
    notifyListeners();
  }

  void reset() {
    brand = AppTexts.marka;
    model = AppTexts.model;
    year = AppTexts.il;
    notifyListeners();
  }
}
