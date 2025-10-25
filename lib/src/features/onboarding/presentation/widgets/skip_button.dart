import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_dimens.dart';

class SkipButton extends StatelessWidget {
  const SkipButton({super.key, required this.text, required this.ontap});
  final String text;
  final VoidCallback ontap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppDimens.skipWidth,
      height: AppDimens.skipHeight,
      child: ElevatedButton(
        onPressed: ontap,
        style: ElevatedButton.styleFrom(
          overlayColor: AppColors.background,
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(32)),
          ),
        ),
        child: Text(
          text,
          style: GoogleFonts.dmSans(
            fontWeight: FontWeight.bold,
            fontSize: AppDimens.skipTextSize,
            letterSpacing: -0.3,
            color: AppColors.background,
          ),
        ),
      ),
    );
  }
}
