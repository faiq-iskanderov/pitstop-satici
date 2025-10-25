import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';

class EditNotifications extends StatelessWidget {
  EditNotifications({super.key});
  final ValueNotifier<bool> checkValue = ValueNotifier<bool>(true);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        checkValue.value = !checkValue.value;
      },
      child: Column(
        children: [
          12.h.hg,
          Padding(
            padding: const EdgeInsets.only(right: 30.0),
            child: ValueListenableBuilder<bool>(valueListenable: checkValue, builder: (context, valuenotifier, child) {
              return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(valuenotifier == true ? CupertinoIcons.bell_fill : CupertinoIcons.bell_slash_fill, color: AppColors.accentGrey,),
                10.w.wd,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppTexts.bildirisler,
                        style: GoogleFonts.dmSans(
                          color: AppColors.secondary,
                          fontSize: 16.sp,
                          letterSpacing: -0.28,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Row(
                        children: [
                          
                          Text(
                            checkValue.value == false ? AppTexts.aktivedin : AppTexts.deaktivedin,
                            maxLines: 2,
                            style: GoogleFonts.dmSans(
                              color: AppColors.accentGrey,
                              fontSize: 14.sp,
                              letterSpacing: -0.28,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                CupertinoSwitch(value: valuenotifier, onChanged: (newValue) {
                    checkValue.value = newValue;
                  })
              ],
            );
            })
          ),
          Padding(
            padding: const EdgeInsets.only(left: 35.0, top: 10.0, right: 30.0),
            child: Divider(height: 1, color: AppColors.disabled),
          ),
        ],
      ),
    );
  }
}