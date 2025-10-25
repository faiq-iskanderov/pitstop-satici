import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class SaticiRegisterScreen extends StatelessWidget {
  const SaticiRegisterScreen({super.key, required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
      ),
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, overflow: TextOverflow.ellipsis, style: GoogleFonts.dmSans(color: AppColors.secondary, fontWeight: FontWeight.bold, fontSize: 30.sp),),
            Text(AppTexts.satici, style: GoogleFonts.dmSans(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 17.sp),)
          ],
        ),
      ),
    );
  }
}