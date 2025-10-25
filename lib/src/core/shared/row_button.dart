import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';

class RowButton extends StatelessWidget {
  const RowButton({super.key, required this.text, required this.icon, required this.onPressed});
  final String text;
  final VoidCallback onPressed;
  final Icon icon;
  

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: GoogleFonts.dmSans(
              color: AppColors.secondary,
              fontWeight: FontWeight.w700,
              fontSize: 18.sp,
              letterSpacing: -0.36
            ),
          ),
          IconButton(onPressed: onPressed, icon: icon,)
        ],
      ),
    );
  }
}