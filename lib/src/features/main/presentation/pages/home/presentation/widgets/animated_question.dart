import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';

class AnimatedQuestion extends StatelessWidget {
  AnimatedQuestion({
    super.key,
    required this.title,
    required this.description,
    this.isButton,
  });
  final String title;
  final String description;
  final ValueNotifier<double?> height = ValueNotifier<double?>(50.h);
  final VoidCallback? isButton;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<double?>(
      valueListenable: height,
      builder: (context, value, child) {
        return AnimatedContainer(
          height: height.value,
          margin: const EdgeInsets.only(bottom: 20),
          duration: const Duration(milliseconds: 100),
          child: Material(
            color: AppColors.background,
            borderRadius: BorderRadius.all(Radius.circular(10)),
            elevation: 4,
            child: InkWell(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              onTap: isButton ?? () {
                if (height.value == 50.h) {
                  height.value = 200.h;
                } else {
                  height.value = 50.h;
                }
              },
              child: Container(
                padding: const EdgeInsets.all(10.0),
                width: double.infinity,
                height: height.value,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            title,
                            style: GoogleFonts.dmSans(
                              color: AppColors.secondary,
                              fontWeight: FontWeight.w600,
                              fontSize: 17.sp,
                            ),
                          ),
                        ),
                        isButton != null ? Icon(Icons.arrow_right_alt, color: AppColors.secondary,) : SizedBox()
                      ],
                    ),
                    height.value != 50.h
                        ? Flexible(
                            child: Text(
                              description,
                              style: GoogleFonts.dmSans(
                                color: AppColors.secondary,
                                fontWeight: FontWeight.normal,
                                fontSize: 18.sp,
                              ),
                            ),
                          )
                        : SizedBox(),
                        
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
