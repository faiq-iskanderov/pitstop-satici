import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_dimens.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/welcome_mobile.dart/presentation/widgets/phone_number_field.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key, required this.controller, this.title, this.desc});
  final TextEditingController controller;
  final String? title;
  final String? desc;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title ?? AppTexts.giris,
            style: GoogleFonts.dmSans(
              color: AppColors.secondary,
              fontSize: AppDimens.titleSize,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            desc ?? AppTexts.enterPhone,
            textAlign: TextAlign.start,
            style: GoogleFonts.dmSans(
              color: AppColors.secondary.withValues(alpha: 0.5),
              fontSize: AppDimens.size28,
              fontWeight: FontWeight.normal,
            ),
          ),
          AppDimens.welcomePadding.hg,
          PhoneNumberField(controller: controller),
        ],
      ),
    );
  }
}
