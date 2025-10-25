import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/shared/edit_text_button.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';

class Item extends StatelessWidget {
  const Item({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.onpressed,
    this.brandIcon
  });
  final String title;
  final String description;
  final Icon icon;
  final VoidCallback onpressed;
  final String? brandIcon;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onpressed,
      child: Column(
        children: [
          12.h.hg,
          Padding(
            padding: const EdgeInsets.only(right: 30.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                icon,
                10.w.wd,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.dmSans(
                          color: AppColors.secondary,
                          fontSize: 16.sp,
                          letterSpacing: -0.28,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Row(
                        children: [
                          brandIcon != null ? Image.network(brandIcon!, width: 20.dg,) : SizedBox(),
                          Text(
                            description,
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
                EditTextButton(text: AppTexts.edit, onpressed: onpressed)
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 35.0, top: 5.0, right: 30.0),
            child: Divider(height: 1, color: AppColors.disabled),
          ),
        ],
      ),
    );
  }
}
