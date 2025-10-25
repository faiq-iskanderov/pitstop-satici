import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';

class CustomSnackbar extends SnackBar {
  CustomSnackbar({
    super.key,
    required String title,
    Color super.backgroundColor = AppColors.secondary,
    String? actionLabel,
    VoidCallback? onAction,
    super.duration = const Duration(milliseconds: 1500),
  }) : super(
         content: Text(
           title,
           style: GoogleFonts.dmSans(
             color: AppColors.primary,
             fontWeight: FontWeight.bold,
             fontSize: 15.sp,
           ),
         ),
         action: (actionLabel != null && onAction != null)
             ? SnackBarAction(
                 label: actionLabel,
                 onPressed: onAction,
                 textColor: AppColors.background,
               )
             : null,
       );
}
