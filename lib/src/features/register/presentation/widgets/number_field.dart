import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/register/presentation/notifiers/field_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class NumberField extends StatelessWidget {
  const NumberField({super.key, this.number});
  final String? number;

  @override
  Widget build(BuildContext context) {
    return Consumer<FieldNotifier>(
      builder: (context, state, child) {
        return SizedBox(
          height: 46.h,
          child: TextField(
            maxLength: 9,
            buildCounter: (context, {required currentLength, required isFocused, required maxLength}) => null,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            focusNode: state.focusNode,
            controller: state.controller,
            decoration: InputDecoration(
              hint: Text(
                AppTexts.numberHint,
                style: GoogleFonts.montserrat(
                  color: AppColors.borderColor,
                  fontWeight: FontWeight.w400,
                  fontSize: 18.sp,
                ),
              ),
              prefixIcon: Container(
                margin: const EdgeInsets.all(1),
                width: 85.w,
                height: 46.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(9.0),
                  color: state.isFocused == true
                      ? AppColors.primary
                      : AppColors.borderColor,
                ),
                child: Center(
                  child: Text(
                    AppTexts.prefix,
                    style: GoogleFonts.montserrat(
                      color: state.isFocused == true
                          ? AppColors.background
                          : AppColors.secondary,
                      fontWeight: FontWeight.w600,
                      fontSize: 18.sp,
                    ),
                  ),
                ),
              ),
              contentPadding: const EdgeInsets.all(0),
              enabledBorder: _buildBorder(
                state.isFocused == true
                    ? AppColors.primary
                    : AppColors.borderColor,
              ),
              border: _buildBorder(
                state.isFocused == true
                    ? AppColors.primary
                    : AppColors.borderColor,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: BorderSide(width: 1, color: AppColors.primary),
              ),
            ),
          ),
        );
      },
    );
  }

  OutlineInputBorder _buildBorder(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.0),
      borderSide: BorderSide(width: 1, color: color),
    );
  }
}
