import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_images.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class BlankProfileBanner extends StatelessWidget {
  const BlankProfileBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          Positioned(
            child: ColoredBox(
              color: AppColors.primary,
              child: SizedBox(
                width: double.infinity,
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    children: [
                      Text(
                        AppTexts.satisabasla,
                        style: GoogleFonts.montserrat(
                          color: AppColors.background,
                          fontWeight: FontWeight.w700,
                          fontSize: 22.sp,
                        ),
                      ),
                      12.h.hg,
                      Text(
                        AppTexts.satisabasladesc,
                        style: GoogleFonts.montserrat(
                          color: AppColors.background,
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: -1,
            right: 0,
            child: Image.asset(AppImages.ellipsepng, width: 132.w, height: 132.h,))

          // Positioned(
          //   top: -90,
          //   right: -90,
          //   child: Container(
          //     width: 200.w,
          //     height: 200.h,
          //     decoration: BoxDecoration(
          //       borderRadius: BorderRadius.circular(1000),
          //       gradient: RadialGradient(
          //         radius: 1,
          //         colors: [
          //           AppColors.background,
          //           Colors.white.withValues(alpha: 0),
          //         ],
          //         stops: [0.0, 0.5],
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
