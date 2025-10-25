import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/shared/primary_button.dart';
import 'package:Pitstop_Partner/src/core/shared/secondary_button.dart';
import 'package:Pitstop_Partner/src/features/register/presentation/notifiers/field_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';
import 'package:Pitstop_Partner/src/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_dimens.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';

class AppDialog extends StatelessWidget {
  const AppDialog({
    super.key,
    required this.title,
    required this.description,
    required this.firstButton,
    this.secondButton
  });
  final String title;
  final String description;
  final String firstButton;
  final String? secondButton;

  @override
  Widget build(BuildContext context) {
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
                                  title,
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
                                  description,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16.sp,
                                    letterSpacing: -0.3,
                                    color: AppColors.disabled,
                                  ),
                                ),
                                25.h.hg,
                                PrimaryButton(text: firstButton, disabled: false, ontap: () {
                                  context.go('${AppRoutes.otp.path}?number=${getIt<FieldNotifier>().controller.text}');
                                },),
                                5.h.hg,
                                secondButton != null ? SecondaryButton(text: AppTexts.xeyr, disabled: false, ontap: () => context.pop(),) : SizedBox()
                              ],
                            ),
                          ),
                        );
  }

  SizedBox _buildButton(String text, VoidCallback onTap) {
    return SizedBox(
      width: AppDimens.buttonWidth,
      height: AppDimens.buttonHeight,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: text == AppTexts.xeyr
              ? AppColors.background
              : AppColors.primary,
          shape: text == AppTexts.xeyr
              ? RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                  side: BorderSide(color: AppColors.primary, width: 1),
                )
              : RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
        ),
        child: Text(
          text,
          style: GoogleFonts.dmSans(
            fontSize: AppDimens.size14,
            color: text == AppTexts.xeyr
                ? AppColors.primary
                : AppColors.background,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.3,
          ),
        ),
      ),
    );
  }
}
