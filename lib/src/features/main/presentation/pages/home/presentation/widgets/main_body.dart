import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/home/presentation/widgets/animated_question.dart';
import 'package:Pitstop_Partner/src/routes/app_routes.dart';

class MainBody extends StatelessWidget {
  const MainBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 100.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppTexts.salam,
            style: GoogleFonts.dmSans(
              color: AppColors.secondary,
              fontWeight: FontWeight.bold,
              fontSize: 36.sp,
              letterSpacing: -1.6,
            ),
          ),
          5.h.hg,
          Text(
            AppTexts.ehtiyyac,
            style: GoogleFonts.dmSans(
              color: AppColors.secondary,
              fontWeight: FontWeight.normal,
              fontSize: 24.sp,
              letterSpacing: -0.8,
            ),
          ),
          10.h.hg,
          AnimatedQuestion(title: AppTexts.platformanece, description: AppTexts.planswer,),
          10.h.hg,
          AnimatedQuestion(title: AppTexts.etibar, description: AppTexts.etanswer),
          10.h.hg,
          AnimatedQuestion(title: AppTexts.niye, description: AppTexts.niyeanswer),
          10.h.hg,
          AnimatedQuestion(title: AppTexts.faq, description: "", isButton: () {
            context.push(AppRoutes.faq.path);
          },)
        ],
      ),
    );
  }
}