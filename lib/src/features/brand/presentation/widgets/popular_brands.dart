import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';

class PopularBrands extends StatelessWidget {
  const PopularBrands({super.key, required this.text, required this.background, required this.logo});
  final String text;
  final String background;
  final String logo;

  @override
  Widget build(BuildContext context) {
    return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Stack(
                children: [
                  
                  Image.asset(
                    background,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 100.h,
                  ),
                  Positioned(
                    bottom: 0,
                    top: 0,
                    left: 0,
                    right: 0,
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Text('  $text', style: GoogleFonts.dmSans(color: AppColors.background, fontWeight: FontWeight.bold, fontSize: 23.sp),)),
                        Expanded(
                          flex: 1,
                          child: Image.network('https://www.carlogos.org/car-logos/$logo-logo.png'))
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
  }
}