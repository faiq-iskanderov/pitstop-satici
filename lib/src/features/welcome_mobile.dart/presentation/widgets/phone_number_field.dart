import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_dimens.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/welcome_mobile.dart/presentation/notifiers/button_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class PhoneNumberField extends StatelessWidget {
  const PhoneNumberField({super.key, required this.controller, this.isNumber = true});
  final TextEditingController controller;
  final bool? isNumber;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: (value) {
        if (controller.text.length == 9) {
          getIt<ButtonNotifier>()
            ..changeTextLengthValue(true)
            ..check();
        } else {
          getIt<ButtonNotifier>()
            ..changeTextLengthValue(false)
            ..check();
        }
      },
      inputFormatters: isNumber == true ? <TextInputFormatter>[
        FilteringTextInputFormatter.digitsOnly,
        FilteringTextInputFormatter.deny(RegExp(r'^0')),
      ] : null,
      keyboardType: isNumber == true ? TextInputType.number : TextInputType.text,
      style: GoogleFonts.dmSans(
        color: AppColors.secondary,
        fontWeight: FontWeight.normal,
        letterSpacing: -0.36,
        fontSize: AppDimens.hintSize,
      ),
      cursorColor: AppColors.primary,
      controller: controller,
      maxLength: isNumber== true ? 9 : null,
      decoration: InputDecoration(
        counterText: '',
        prefix: isNumber == true ? Text(AppTexts.prefix) : null,
        label: Text(
          isNumber == true ? AppTexts.phoneNumber : AppTexts.fullName,
          style: GoogleFonts.dmSans(
            color: AppColors.accentGrey,
            fontSize: AppDimens.hintSize,
            fontWeight: FontWeight.normal,
            letterSpacing: -0.36,
          ),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.auto,

        fillColor: AppColors.background,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          borderSide: BorderSide(color: AppColors.disabled, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          borderSide: BorderSide(color: AppColors.primary, width: 1),
        ),
      ),
    );
  }
}
