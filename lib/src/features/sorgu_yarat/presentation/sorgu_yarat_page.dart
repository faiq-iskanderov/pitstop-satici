import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:Pitstop_Partner/src/core/shared/main_appbar.dart';
import 'package:Pitstop_Partner/src/core/shared/notifiers/appbarname.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/notifier/bottom_bar_notifier.dart';
import 'package:Pitstop_Partner/src/features/main/utils/bottom_bar_items.dart';
import 'package:Pitstop_Partner/src/features/sorgu_yarat/presentation/widgets/sorgu_yarat_box.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class SorguYaratPage extends StatelessWidget {
  const SorguYaratPage({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getIt<Appbarname>().setTitle(AppTexts.yeniSorgu);
    });
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          getIt<Appbarname>().setTitle(
            BottomBarItems.pageNames[getIt<BottomBarNotifier>().value],
          );
        });
      },
      child: Scaffold(
        backgroundColor: AppColors.secondary,
        
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(40),
              topRight: Radius.circular(40),
            ),
            color: AppColors.sorguYaratBackground,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 19),
            child: Column(
              children: [
                SorguYaratBox()
              ],
            ),
          ),
        ),
      ),
    );
  }
}
