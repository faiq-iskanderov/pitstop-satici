import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class OnlyTitleAppbar extends StatelessWidget {
  const OnlyTitleAppbar({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      centerTitle: true,
      title: Text(
        title,
        style: GoogleFonts.montserrat(
          color: AppColors.primary,
          fontSize: 16.sp,
          fontWeight: FontWeight.w600
        ),
      ),
    );
  }
}