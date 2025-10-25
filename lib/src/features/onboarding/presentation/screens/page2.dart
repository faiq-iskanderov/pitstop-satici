import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_dimens.dart';
import 'package:Pitstop_Partner/src/features/onboarding/presentation/utils/pageview_list.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    return Column(
      children: [
        // animations
                Container(
                  width: screenSize.width,
                  height: 400.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20), bottomRight: Radius.circular(20)),
                    color: PageviewList.items[1].color,
                  ),
                ),
                // title

                Expanded(child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                  PageviewList.items[1].title,
                  style: GoogleFonts.dmSans(
                    color: AppColors.secondary,
                    fontSize: 36.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                //description
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    PageviewList.items[1].description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.accentGrey,
                      fontWeight: FontWeight.normal,
                      fontSize: AppDimens.size18,
                      letterSpacing: -0.4,
                    ),
                  ),
                ),
                  ],
                ),),
                
      ],
    );
  }
}