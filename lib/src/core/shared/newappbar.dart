import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Newappbar extends StatelessWidget {
  const Newappbar({super.key, required this.padding, required this.blank});
  final double padding;
  final bool blank;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: padding),
        child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: blank != true ? MainAxisAlignment.end : MainAxisAlignment.center,
                    children: [
                      blank == true ? Expanded(
                        child: Text(
                          AppTexts.isiniboyut,
                          style: GoogleFonts.montserrat(
                            fontWeight: FontWeight.w700,
                            fontSize: 25.sp,
                          ),
                        ),
                      ) : const SizedBox(),
                      Padding(
                        padding: const EdgeInsets.only(top: 10.0),
                        child: Stack(
                          children: [
                            Positioned(
                              top: 0,
                              right: 0,
                              child: Container(
                                width: 10.w,
                                height: 10.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50.0),
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              onTap: () {},
                              child: Icon(
                                CupertinoIcons.bell,
                                size: 30.dg,
                                color: AppColors.secondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
      ),
    );
  }
}