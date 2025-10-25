import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';

class FeatureButton extends StatelessWidget {
  const FeatureButton({
    super.key,
    required this.onpressed,
    required this.text,
    required this.icon,
    required this.color,
  });
  final VoidCallback onpressed;
  final String text;
  final Icon icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10.0),
      child: SizedBox(
        width: double.infinity,
        height: 50.h,
        
        child: ElevatedButton.icon(
          
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(16)
            ),
            backgroundColor: color,
            overlayColor: AppColors.background,
            elevation: 0
          ),
          onPressed: onpressed,
          icon: icon,
          label: Text(
            text,
            style: GoogleFonts.dmSans(
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              letterSpacing: -0.4,
              color: AppColors.background,
            ),
          ),
        ),
      ),
    );
  }
}
