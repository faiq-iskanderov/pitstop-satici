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

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key, required this.number});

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
                AppTexts.registerTitle,
                style: GoogleFonts.montserrat(
                  color: AppColors.secondary,
                  fontSize: 26.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              20.h.hg,
              Text(
                AppTexts.registerDesc,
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
                  } else {
                    showDialog(
                      context: context,
                      builder: (ctx) {
                        return AlertDialog(
                          backgroundColor: AppColors.background,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          content: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 25.0,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  AppTexts.aktivHesab,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 26.sp,
                                    letterSpacing: -0.3,
                                    color: AppColors.secondary,
                                  ),
                                ),
                                12.h.hg,
                                Text(
                                  AppTexts.aktivHesabDesc,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16.sp,
                                    letterSpacing: -0.3,
                                    color: AppColors.disabled,
                                  ),
                                ),
                                25.h.hg,
                                PrimaryButton(text: AppTexts.beli, disabled: false, ontap: () {
                                  context.go('${AppRoutes.welcomeMobile.path}?number=${getIt<FieldNotifier>().controller.text}');
                                },),
                                5.h.hg,
                                SecondaryButton(text: AppTexts.xeyr, disabled: false, ontap: () => context.pop(),)
                              ],
                            ),
                          ),
                        );
                      },
                    );
                    // context.push('${AppRoutes.otp.path}?number=${getIt<FieldNotifier>().controller.text}');
                  }
                },
              ),
              40.h.hg,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    AppTexts.hesabVar,
                    style: GoogleFonts.montserrat(
                      color: AppColors.secondary,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      letterSpacing: -0.3,
                    ),
                  ),
                  5.w.wd,
                  GestureDetector(
                    onTap: () {
                      context.go(AppRoutes.gettingStarted.path);
                    },
                    child: Text(
                      AppTexts.daxilOlun,
                      style: GoogleFonts.montserrat(
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.primary,
                        color: AppColors.primary,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                ],
              ),

              // Column(
              //   children: [
              //     AppDimens.fieldPadding.hg,
              //     PrivacyAndAgreements(),
              //     AppDimens.privacyPadding.hg,
              //     Consumer<ButtonNotifier>(
              //       builder: (context, state, child) {
              //         return PrimaryButton(
              //           text: AppTexts.novbeti,
              //           ontap: state.disabled == true
              //               ? () {}
              //               : () {
              //                   // showDialog(
              //                   //   context: context,
              //                   //   builder: (context) {
              //                   //     return AppDialog(
              //                   //       text: AppTexts.yesAccount,
              //                   //       screenSize: screenSize,
              //                   //       phoneNumber: _phoneController.text,
              //                   //       onTap: () {
              //                   //         getIt<ButtonNotifier>().reset();
              //                   //         context.pop();
              //                   //         context.go(
              //                   //           AppRoutes.welcomeMobile.path,
              //                   //         );
              //                   //       },
              //                   //     );
              //                   //   },
              //                   // );
              //                   context.push('${AppRoutes.otp.path}/+994${_phoneController.text}');
              //                 },
              //           disabled: state.disabled,
              //         );
              //       },
              //     ),
              //     AppDimens.continuePadding.hg,
              //     PrimaryButton(
              //       text: AppTexts.giris,
              //       ontap: () {
              //         context.go(AppRoutes.welcomeMobile.path);
              //         getIt<ButtonNotifier>().reset();
              //         getIt<BaseNotifier>().change(BaseEnum.login.base);
              //       },
              //       disabled: false,
              //     ),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
