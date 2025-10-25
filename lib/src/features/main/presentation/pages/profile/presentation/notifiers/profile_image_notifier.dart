import 'dart:io';

import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:flutter/cupertino.dart';

class ProfileImageNotifier extends ChangeNotifier{
  File? profilePhoto;
  String storeName = AppTexts.magazateyin;
  String fullName = AppTexts.adteyin;
  List<String> markalar = [];
  String markalartitle = "Marka adını yazın";
  String unvantitle = "Ünvanı yazın";

  void changePhoto(File? newPhoto) {
    profilePhoto = newPhoto;
    notifyListeners();
  }

  void changeStoreName(String newstoreName) {
    storeName = newstoreName;
    notifyListeners();
  }

  void changeFullName(String newfullname) {
    fullName = newfullname;
    notifyListeners();
  }

  void addBrand(String brandName) {
    markalar.add(brandName);
    notifyListeners();
  }
}