
import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/getting_started/presentation/widgets/main_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class GettingStartedPage extends StatelessWidget {
  const GettingStartedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text(AppTexts.novsec, style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w600,
                fontSize: 26.sp,
                letterSpacing: -0.3,
                color: AppColors.secondary
              ),),
              44.h.hg,
              MainField()
            ],
          ),
        ),
      ),
    );
  }
}
