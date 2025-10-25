import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/shared/appbar_notifier.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key, required this.appbarNotifier, required this.controller, required this.focusNode});
  final AppbarNotifier appbarNotifier;
  final TextEditingController controller;
  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: SizedBox(
        width: double.infinity,
        height: 50.h,
        child: TextFormField(
          style: GoogleFonts.dmSans(
            color: AppColors.background,
            fontSize: 18.sp,
            fontWeight: FontWeight.w300,
          ),
          textAlignVertical: TextAlignVertical.center,
          focusNode: focusNode,
          controller: controller,
          cursorColor: AppColors.background,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.only(left: 10),
            fillColor: AppColors.accentGrey,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(20)),
              borderSide: BorderSide.none,
            ),
            suffixIcon: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () {
                if (getIt<AppbarNotifier>().currentPage == "brand") {
                  getIt<AppbarNotifier>().controller.clear();
                } else {
                  getIt<AppbarNotifier>().modelsController.clear();
                }
                
              },
              child: Icon(CupertinoIcons.clear, color: AppColors.background),
            ),
          ),
        ),
      ),
    );
  }
}
