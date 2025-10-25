import 'package:Pitstop_Partner/src/core/shared/app_dialog.dart';
import 'package:Pitstop_Partner/src/core/shared/custom_snackbar.dart';
import 'package:Pitstop_Partner/src/core/shared/primary_button.dart';
import 'package:Pitstop_Partner/src/core/shared/secondary_button.dart';
import 'package:Pitstop_Partner/src/core/utils/app_images.dart';
import 'package:Pitstop_Partner/src/features/register/presentation/notifiers/field_notifier.dart';
import 'package:Pitstop_Partner/src/features/register/presentation/widgets/number_field.dart';
import 'package:Pitstop_Partner/src/features/welcome_mobile.dart/presentation/notifiers/button_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';
import 'package:Pitstop_Partner/src/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/welcome_mobile.dart/presentation/widgets/privacy_and_agreements.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key, required this.number});

  final String? number;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.background,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Image.asset(AppImages.logoGreen, width: 48.w),
              ),
              36.h.hg,
              Text(
                AppTexts.loginTitle,
                style: GoogleFonts.montserrat(
                  color: AppColors.secondary,
                  fontSize: 26.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              20.h.hg,
              Text(
                AppTexts.loginDesc,
                textAlign: TextAlign.center,
                style: GoogleFonts.montserrat(
                  color: AppColors.disabled,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              20.h.hg,
              NumberField(number: number),
              10.h.hg,
              PrivacyAndAgreements(),
              44.h.hg,
              PrimaryButton(
                text: AppTexts.davamEt,
                disabled: false,
                ontap: () {
                  if (getIt<ButtonNotifier>().checkbox != true) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      CustomSnackbar(title: AppTexts.istifadeciSertleri),
                    );
                  } else if (getIt<FieldNotifier>().controller.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      CustomSnackbar(title: AppTexts.nomreYazilmayib),
                    );
                  } else if (getIt<FieldNotifier>().controller.text.length <
                      9) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      CustomSnackbar(title: AppTexts.nomreYazilmayib),
                    );
                  } else {
                    showDialog(
                      context: context,
                      builder: (ctx) {
                        return AppDialog(
                          title: AppTexts.hesabTapilmadi,
                          description: AppTexts.istifadeciYoxdur,
                          firstButton: AppTexts.dialogbeli,
                          secondButton: AppTexts.dialogxeyr,
                        );
                      },
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
