import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';

class EditButton extends StatelessWidget {
  const EditButton({super.key, required this.label, required this.onpressed, required this.color});
  final String label;
  final VoidCallback onpressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          overlayColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: color, width: 1),
            borderRadius: BorderRadiusGeometry.all(Radius.circular(22))
          ),
          backgroundColor: AppColors.background
        ),
        onPressed: onpressed,
        child: Text(
          label,
          style: GoogleFonts.dmSans(
            color: AppColors.secondary,
            fontSize: 13.sp,
            letterSpacing: -0.5,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
