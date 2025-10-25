import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';

class EditTextButton extends StatelessWidget {
  const EditTextButton({super.key, required this.text, required this.onpressed});
  final String text;
  final VoidCallback onpressed;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
                  style: TextButton.styleFrom(
                    overlayColor: AppColors.primary
                  ),
                  icon: Icon(CupertinoIcons.pencil, color: AppColors.secondary, size: 16.dg,),
                  onPressed: onpressed,
                  label: Text(
                    text,
                    style: GoogleFonts.dmSans(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.normal,
                      letterSpacing: -0.5,
                      color: AppColors.secondary,
                    ),
                  ),
                );
  }
}