import 'package:flutter/material.dart';
import 'package:Pitstop_Partner/src/core/shared/curved_bar.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/notifier/bottom_bar_notifier.dart';
import 'package:Pitstop_Partner/src/features/main/utils/bottom_bar_items.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class MainWrapper extends StatelessWidget {
  const MainWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.background,
      bottomNavigationBar: CurvedBar(),
      body: ValueListenableBuilder(
        valueListenable: getIt<BottomBarNotifier>(),
        builder: (context, value, child) {
          return BottomBarItems.pages[value];
        },
      ),
    );
  }
}
