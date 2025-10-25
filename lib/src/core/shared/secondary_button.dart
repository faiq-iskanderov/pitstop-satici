import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_dimens.dart';

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.text,
    this.ontap,
    required this.disabled,
  });
  final String text;
  final VoidCallback? ontap;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: disabled == false
              ? AppColors.background
              : AppColors.disabled,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(8)),
            side: BorderSide(width: 1, color: AppColors.primary)
          ),
          overlayColor: AppColors.background,
        ),
        onPressed: ontap,
        child: Text(
          text,
          style: GoogleFonts.dmSans(
            fontWeight: FontWeight.bold,
            fontSize: 20.sp,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}
