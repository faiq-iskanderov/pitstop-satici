import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_icons.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/more/presentation/widgets/preference_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            20.h.hg,
            PreferenceButton(
              icon: Icon(CupertinoIcons.bell, size: 30.dg),
              ontap: null,
              text: AppTexts.bildirisler,
              isCheck: true,
            ),
            12.h.hg,
            PreferenceButton(
              icon: Icon(CupertinoIcons.info_circle, size: 30.dg),
              ontap: () {},
              text: AppTexts.faq,
            ),
            12.h.hg,
            PreferenceButton(
              icon: Icon(Icons.support_agent, size: 30.dg),
              ontap: () {},
              text: AppTexts.bizimleelaqe,
            ),
            12.h.hg,
            PreferenceButton(
              icon: Image.asset(AppIcons.dangerIcon),
              ontap: () {},
              text: AppTexts.hesabisil,
            ),
            12.h.hg,
            PreferenceButton(
              icon: Icon(
                Icons.arrow_circle_right_outlined,
                color: AppColors.errorColor,
                size: 30.dg,
              ),
              ontap: () {},
              text: AppTexts.cixis,
              color: AppColors.errorColor,
            ),
          ],
        ),
      ),
    );
  }
}
