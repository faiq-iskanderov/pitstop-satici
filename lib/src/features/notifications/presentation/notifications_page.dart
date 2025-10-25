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
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getIt<Appbarname>().setTitle(AppTexts.bildirisler);
    });
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          getIt<Appbarname>().setTitle(
          BottomBarItems.pageNames[getIt<BottomBarNotifier>().value],
        );
        });
      },
      child: Scaffold(
        backgroundColor: AppColors.secondary,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(60.h),
          child: MainAppbar(
            actions: null,
            leading: InkWell(
              onTap: () {
                context.pop();
                getIt<Appbarname>().setTitle(
                  BottomBarItems.pageNames[getIt<BottomBarNotifier>().value],
                );
              },
              child: Icon(
                CupertinoIcons.arrow_left,
                color: AppColors.background,
              ),
            ),
          ),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(40),
              topRight: Radius.circular(40),
            ),
            color: AppColors.background,
          ),
        ),
      ),
    );
  }
}
