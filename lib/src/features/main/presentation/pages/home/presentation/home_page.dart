import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/shared/newappbar.dart';
import 'package:Pitstop_Partner/src/core/shared/primary_button.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_icons.dart';
import 'package:Pitstop_Partner/src/core/utils/app_images.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/notifier/bottom_bar_notifier.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/home/presentation/widgets/home_page_content.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/profile/presentation/notifiers/profile_image_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileImageNotifier>(
      builder: (context, state, child) {
        if (state.storeName == AppTexts.magazateyin) {
          return Scaffold(
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(100.h),
              child: Newappbar(padding: 10.0, blank: true,),
            ),
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      12.h.hg,
                      Text(
                        AppTexts.gozdenKecir,
                        style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.w400,
                          color: AppColors.disabled,
                          fontSize: 16.sp,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 35.0),
                        child: Align(
                          alignment: Alignment.center,
                          child: SvgPicture.asset(AppImages.homesvg)),
                      ),
                      10.h.hg,
                      PrimaryButton(
                        text: AppTexts.profilitamamla,
                        disabled: false,
                        ontap: () {
                          getIt<BottomBarNotifier>().change(2);
                        },
                      ),
                      10.h.hg,
                      Text(
                        AppTexts.etibar,
                        style: GoogleFonts.montserrat(
                          color: AppColors.secondary,
                          fontWeight: FontWeight.w700,
                          fontSize: 24.sp,
                        ),
                      ),
                      44.h.hg,
                      _buildBox(
                        AppTexts.etanswer,
                        AppTexts.etanswerdesc,
                        SvgPicture.asset(AppIcons.person),
                      ),
                      10.h.hg,
                      _buildBox(
                        AppTexts.ugurluxidmet,
                        AppTexts.ugurluxidmetdesc,
                        SvgPicture.asset(AppIcons.preferences),
                      ),
                      10.h.hg,
                      _buildBox(
                        AppTexts.gercek,
                        AppTexts.gercekdesc,
                        SvgPicture.asset(AppIcons.messages),
                      ),
                      80.h.hg,
                      _buildQuestion(AppTexts.qosulmaq, AppTexts.qosulmaqdesc),
                      _buildQuestion(AppTexts.qosulmaq, AppTexts.qosulmaqdesc),
                      _buildQuestion(AppTexts.qosulmaq, AppTexts.qosulmaqdesc),
                    ],
                  ),
                ),
              ),
            ),
          );
        } else {
          return HomePageContent();
        }
      },
    );
  }

  Widget _buildQuestion(String title, String description) {
    final ValueNotifier<bool> expanded = ValueNotifier<bool>(false);
    return ValueListenableBuilder(
      valueListenable: expanded,
      builder: (context, value, child) {
        return InkWell(
          onTap: () {
            expanded.value = !expanded.value;
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 1000),
            padding: const EdgeInsets.all(20.0),
            margin: const EdgeInsets.only(bottom: 12.0),
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(
                width: 1.w,
                color: value ? AppColors.borderColor : AppColors.primary,
              ),
              color: value ? AppColors.background : AppColors.primaryAlpha,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: GoogleFonts.montserrat(
                          color: AppColors.secondary,
                          fontWeight: FontWeight.w700,
                          fontSize: 20.sp,
                        ),
                      ),
                    ),
                    value
                        ? SvgPicture.asset(AppIcons.contracticon)
                        : Icon(
                            Icons.add,
                            color: AppColors.primary,
                            size: 30.dg,
                          ),
                  ],
                ),
                value
                    ? Text(
                        description,
                        style: GoogleFonts.montserrat(
                          color: AppColors.disabled,
                          fontWeight: FontWeight.w400,
                          fontSize: 16.sp,
                        ),
                      )
                    : SizedBox(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBox(String title, String description, Widget icon) {
    return Column(
      children: [
        icon,
        5.h.hg,
        Text(
          title,
          style: GoogleFonts.montserrat(
            fontWeight: FontWeight.w600,
            fontSize: 20.sp,
            color: AppColors.secondary,
          ),
        ),
        5.h.hg,
        Text(
          description,
          textAlign: TextAlign.center,
          style: GoogleFonts.montserrat(
            fontWeight: FontWeight.w400,
            fontSize: 16.sp,
            color: AppColors.disabled,
          ),
        ),
      ],
    );
  }
}
