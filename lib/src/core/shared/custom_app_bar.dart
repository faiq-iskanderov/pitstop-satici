import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_dimens.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, required this.title, this.ontap});
  final String? title;
  final VoidCallback? ontap;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      leading: ontap != null ? InkWell(
        onTap: ontap ?? () {
          context.pop();
        },
        child: Icon(Icons.arrow_back, color: AppColors.secondary,)) : null,
      centerTitle: true,
      title: Text(title ?? "", style: GoogleFonts.dmSans(
        color: AppColors.secondary,
        fontSize: AppDimens.size18,
        fontWeight: FontWeight.bold,
        letterSpacing: -0.4
      ),),
    );
  }
}