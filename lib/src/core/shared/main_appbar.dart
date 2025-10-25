import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/shared/notifiers/appbarname.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class MainAppbar extends StatelessWidget {
  const MainAppbar({super.key, required this.actions, required this.leading});
  final Widget? actions;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      
      backgroundColor: AppColors.secondary,
      elevation: 0,
      leading: leading,
      centerTitle: true,
      titleSpacing: 0,
      title: ValueListenableBuilder<String>(valueListenable: getIt<Appbarname>(), builder: (context, state, child) {
        return Text(
        state,
        style: GoogleFonts.dmSans(
          color: AppColors.background,
          fontSize: 18.sp,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.4,
        ),
      );
      }),
      actions: actions != null ? [actions!] : null,
    );
  }
}
