import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/notifier/bottom_bar_notifier.dart';
import 'package:Pitstop_Partner/src/features/main/utils/bottom_bar_items.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CurvedBar extends StatelessWidget {
  const CurvedBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: getIt<BottomBarNotifier>(),
      builder: (context, value, child) {
        return BottomNavigationBar(
          
          backgroundColor: AppColors.background,
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: GoogleFonts.montserrat(
            fontWeight: FontWeight.w600,
            fontSize: 12.sp,
            color: AppColors.primary,
          ),
          unselectedLabelStyle: GoogleFonts.montserrat(
            fontWeight: FontWeight.w400,
            fontSize: 12.sp,
            color: AppColors.secondary
          ),
          selectedItemColor: AppColors.primary,
          items: BottomBarItems.items,
          currentIndex: value,
          onTap: (newValue) {
            getIt<BottomBarNotifier>().change(newValue);
          },
        );
      },
    );
  }
}
