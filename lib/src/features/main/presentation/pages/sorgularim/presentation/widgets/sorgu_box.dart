import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/shared/status_button.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_icons.dart';
import 'package:Pitstop_Partner/src/core/utils/app_images.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/getting_started/presentation/notifiers/brand_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class SorguBox extends StatelessWidget {
  const SorguBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 7, right: 7, left: 7),
      margin: const EdgeInsets.only(right: 20.0, left: 20.0, bottom: 20.0),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.all(Radius.circular(28.0)),
        boxShadow: [
          BoxShadow(
            blurRadius: 5,
            color: AppColors.disabled,
            spreadRadius: 0.2,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                width: double.infinity,
                height: 132.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28.0),
                ),
                child: Image.asset(AppImages.mapview, fit: BoxFit.cover),
              ),
              Positioned(
                top: 3,
                left: 5,
                child: StatusButton(
                  color: AppColors.primary,
                  text: AppTexts.active,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10.0, left: 26.0, right: 18.0),
            child: Text(
              AppTexts.sorgutext,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.dmSans(
                color: AppColors.secondary,
                fontWeight: FontWeight.bold,
                fontSize: 18.sp,
                letterSpacing: -0.4,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 26.0, right: 18.0),
            child: Text(
              "${getIt<BrandNotifier>().brand} ${getIt<BrandNotifier>().model} ${getIt<BrandNotifier>().year}",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.dmSans(
                color: AppColors.secondary,
                fontWeight: FontWeight.normal,
                fontSize: 16.sp,
                letterSpacing: -0.4,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 26.0, right: 18.0),
            child: Text(
              "Cümə 30 Fevral, 2025",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.dmSans(
                color: AppColors.secondary,
                fontWeight: FontWeight.normal,
                fontSize: 14.sp,
                letterSpacing: -0.3,
              ),
            ),
          ),
          10.h.hg,
          Padding(
            padding: const EdgeInsets.only(left: 28.0, right: 18.0),
            child: Divider(height: 1, color: AppColors.disabled),
          ),
          10.h.hg,
          Padding(
            padding: const EdgeInsets.only(left: 28.0, bottom: 20.0, right: 18.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Image.asset(AppIcons.location),
                    12.w.wd,
                    Text(
                      "Mirzə Şəfi Vazeh 4, 6, Bakı",
                      style: GoogleFonts.dmSans(
                        color: AppColors.secondary,
                        fontSize: 14.sp,
                        letterSpacing: -0.3,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Icon(CupertinoIcons.person_fill, color: AppColors.exPrimary,),
                    Text("3", style: GoogleFonts.dmSans(
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondary,
                      fontSize: 15.sp
                    ),)
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
