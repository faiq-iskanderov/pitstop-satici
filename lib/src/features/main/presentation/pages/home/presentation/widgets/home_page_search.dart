import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_icons.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/home/presentation/widgets/filter_sheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePageSearch extends StatelessWidget {
  const HomePageSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        prefixIconColor: WidgetStateColor.resolveWith((state) {
          if (state.contains(WidgetState.focused)) {
            return AppColors.primary;
          } else {
            return AppColors.borderColor;
          }
        }),
        hint: Text(
          AppTexts.searchHint,
          style: GoogleFonts.montserrat(
            color: AppColors.secondary,
            fontWeight: FontWeight.w400,
            fontSize: 18.0,
          ),
        ),
        prefixIcon: Icon(CupertinoIcons.search, color: AppColors.disabled,),
        suffixIcon: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () {
            _showFilterSheet(context);
          },
          child: Image.asset(AppIcons.filtericon),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(width: 1, color: AppColors.disabled),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(width: 1, color: AppColors.disabled),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(width: 1, color: AppColors.primary),
        ),
      ),
    );
  }

  _showFilterSheet(BuildContext context) {
    showModalBottomSheet(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12.0),
          topRight: Radius.circular(12.0),
        ),
      ),
      context: context,
      builder: (context) {
        return FilterSheet();
      },
    );
  }
}
