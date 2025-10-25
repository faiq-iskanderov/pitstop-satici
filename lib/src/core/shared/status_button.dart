import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';

class StatusButton extends StatelessWidget {
  const StatusButton({super.key, required this.color, required this.text});
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(backgroundColor: color, overlayColor: Colors.transparent),
      child: Text(
        text,
        style: GoogleFonts.dmSans(
          color: AppColors.background,
          fontSize: 14.sp,
          letterSpacing: -0.4,
        ),
      ),
      
    );
  }
}
