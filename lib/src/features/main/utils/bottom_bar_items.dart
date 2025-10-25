import 'package:Pitstop_Partner/src/features/main/presentation/pages/more/presentation/more_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/home/presentation/home_page.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/profile/presentation/profile_page.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/sorgularim/presentation/sorgularim_page.dart';
import 'package:Pitstop_Partner/src/features/sorgu_yarat/presentation/sorgu_yarat_page.dart';
import 'package:flutter/material.dart';

class BottomBarItems {
  BottomBarItems._();

  static List<String> pageNames = [
    AppTexts.anasehife,
    AppTexts.yeniSorgu,
    AppTexts.sorgularim,
    AppTexts.profil,
  ];

  static List<BottomNavigationBarItem> items = [
    BottomNavigationBarItem(
      icon: Icon(Icons.home_filled),
      label: AppTexts.anasehife,
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.local_offer),
      label: AppTexts.teklifler,
    ),
    BottomNavigationBarItem(
      icon: Icon(CupertinoIcons.person_fill),
      label: AppTexts.profil,
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.more_horiz),
      label: AppTexts.dahacox,
    ),
  ];

  static List<Widget> pages = [
    HomePage(),
    SorguYaratPage(),
    ProfilePage(),
    MorePage(),
  ];
}
