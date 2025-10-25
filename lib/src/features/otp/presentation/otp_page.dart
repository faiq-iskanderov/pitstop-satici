import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:otp_text_field/otp_text_field.dart';
import 'package:otp_text_field/style.dart';
import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/shared/primary_button.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_dimens.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/otp/enums/base_enum.dart';
import 'package:Pitstop_Partner/src/features/otp/presentation/notifiers/base_notifier.dart';
import 'package:Pitstop_Partner/src/features/otp/presentation/notifiers/completed_notifier.dart';
import 'package:Pitstop_Partner/src/features/welcome_mobile.dart/presentation/notifiers/button_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';
import 'package:Pitstop_Partner/src/routes/app_routes.dart';
import 'package:provider/provider.dart';

class OtpPage extends StatelessWidget {
  OtpPage({super.key, required this.number});
  final String? number;
  final OtpFieldController otpFieldController = OtpFieldController();
  final CompletedNotifier completedNotifier = getIt<CompletedNotifier>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  AppTexts.otpTitle,
                  style: GoogleFonts.dmSans(
                    color: AppColors.black,
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.3,
                  ),
                ),
                30.h.hg,
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                  style: GoogleFonts.montserrat(fontWeight: FontWeight.w400, letterSpacing: -0.3, fontSize: 18.sp),
                  children: [
                    TextSpan(text: "+994$number ", style: GoogleFonts.montserrat(color: AppColors.secondary)),
                    TextSpan(text: AppTexts.otpDesc, style: GoogleFonts.montserrat(color: AppColors.disabled))
                  ]
                )),
                54.h.hg,
                OTPTextField(
                  cursorColor: AppColors.primary,
                  controller: otpFieldController,
                  length: 4,
                  width: double.infinity,
                  textFieldAlignment: MainAxisAlignment.spaceEvenly,
                  fieldStyle: FieldStyle.box,
                  outlineBorderRadius: 8,
                  fieldWidth: AppDimens.fieldWidth,
                  otpFieldStyle: OtpFieldStyle(
                    focusBorderColor: AppColors.primary,
                  ),
                  onChanged: (value) {},
                  onCompleted: (value) {
                    completedNotifier.change(false);
                  },
                ),
                72.h.hg,
                Consumer<CompletedNotifier>(
                  builder: (context, state, child) {
                    return PrimaryButton(
                      text: AppTexts.submit,
                      disabled: state.disabled,
                      ontap: state.disabled == true
                          ? () {}
                          : () {
                              context.go(
                                getIt<BaseNotifier>().value == BaseEnum.register.base
                                    ? AppRoutes.gettingStarted.path
                                    : AppRoutes.mainWrapper.path,
                              );
                              getIt<CompletedNotifier>().reset();
                              getIt.unregister<CompletedNotifier>();
                              getIt.unregister<ButtonNotifier>();
                            },
                    );
                  },
                ),
                AppDimens.otpPadding.hg,
                SizedBox(
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppTexts.resend,
                        style: GoogleFonts.dmSans(
                          color: AppColors.accentGrey,
                          fontWeight: FontWeight.normal,
                          fontSize: AppDimens.size12,
                          letterSpacing: -0.3,
                        ),
                      ),
                      Text(
                        ' 00:59',
                        style: GoogleFonts.dmSans(
                          color: AppColors.primary,
                          fontWeight: FontWeight.normal,
                          fontSize: AppDimens.size12,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
