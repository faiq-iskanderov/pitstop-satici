import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart' show GoogleFonts;
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/welcome_mobile.dart/presentation/notifiers/button_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class PrivacyAndAgreements extends StatelessWidget {
  PrivacyAndAgreements({super.key});

  final ValueNotifier<bool> selected = ValueNotifier<bool>(false);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: selected,
      builder: (context, value, child) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Checkbox(
              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              checkColor: AppColors.background,
              activeColor: AppColors.primary,
              value: selected.value,
              onChanged: (newValue) {
                selected.value = newValue!;
                getIt<ButtonNotifier>()
                  ..changeCheckBoxValue(newValue)
                  ..check();
              },
              side: BorderSide(color: AppColors.borderColor),
            ),
            
            GestureDetector(
              onTap: () {
                selected.value = selected.value == true ? false : true; 
                getIt<ButtonNotifier>()
                  ..changeCheckBoxValue(selected.value)
                  ..check();
              },
              child: Text(
                AppTexts.privacy,
                style: GoogleFonts.montserrat(
                  color: AppColors.secondary,
                  fontSize: 16.sp,
                  letterSpacing: -0.3,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
