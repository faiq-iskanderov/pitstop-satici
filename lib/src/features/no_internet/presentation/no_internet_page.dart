import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_images.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';

class NoInternetPage extends StatelessWidget {
  const NoInternetPage({super.key, required this.path, required this.message});
  final String path;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(AppImages.internetError, width: 200.w),
              10.h.hg,
              Text(
                AppTexts.teessuf,
                style: GoogleFonts.dmSans(
                  color: AppColors.secondary,
                  fontWeight: FontWeight.bold,
                  fontSize: 30.sp,
                ),
              ),
              5.h.hg,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30.0),
                child: Text(
                  AppTexts.nointernet,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.dmSans(
                    color: AppColors.secondary,
                    fontWeight: FontWeight.w500,
                    fontSize: 16.sp,
                  ),
                ),
              ),
              80.h.hg,
              ElevatedButton.icon(
                onPressed: () {
                  context.goNamed(path);
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(5)
                  ),
                  backgroundColor: AppColors.primary
                ),
                icon: Icon(CupertinoIcons.refresh_thick, color: AppColors.background,),
                label: Text(
                  AppTexts.yeniden,
                  style: GoogleFonts.dmSans(
                    color: AppColors.background,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
