import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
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
              ? AppColors.primary
              : AppColors.disabled,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          overlayColor: AppColors.background,
        ),
        onPressed: ontap,
        child: Text(
          text,
          style: GoogleFonts.dmSans(
            fontWeight: FontWeight.w600,
            fontSize: 20.sp,
            color: AppColors.background,
          ),
        ),
      ),
    );
  }
}
