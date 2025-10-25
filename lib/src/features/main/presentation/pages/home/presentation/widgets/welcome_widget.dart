import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/profile/presentation/notifiers/profile_image_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class WelcomeWidget extends StatelessWidget {
  const WelcomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 40.dg,
          backgroundImage: getIt<ProfileImageNotifier>().profilePhoto != null
              ? FileImage(getIt<ProfileImageNotifier>().profilePhoto!)
              : null,
        ),
        10.w.wd,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AutoSizeText(
                "Xoş gördük, ${getIt<ProfileImageNotifier>().fullName}!",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 22.sp,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
          
              ),
              Text(AppTexts.axtarilan, style: GoogleFonts.poppins(fontWeight: FontWeight.w400, fontSize: 16.sp, color: AppColors.disabled),)
            ],
          ),
        ),
      ],
    );
  }
}
