import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:Pitstop_Partner/src/core/extensions/sizedbox_extension.dart';
import 'package:Pitstop_Partner/src/core/shared/primary_button.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/onboarding/presentation/screens/page1.dart';
import 'package:Pitstop_Partner/src/features/onboarding/presentation/screens/page2.dart';
import 'package:Pitstop_Partner/src/features/onboarding/presentation/screens/page3.dart';
import 'package:Pitstop_Partner/src/features/onboarding/presentation/state/index_notifier.dart';
import 'package:Pitstop_Partner/src/features/onboarding/presentation/widgets/indicator_row.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';
import 'package:Pitstop_Partner/src/routes/app_routes.dart';

class OnboardingMain extends StatelessWidget {
  const OnboardingMain({
    super.key,
    required this.value,
    required this.screenSize,
    required this.controller,
  });
  final int value;
  final Size screenSize;
  final PageController controller;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Expanded(
        flex: 12,
        child: SizedBox(
          width: double.infinity,
          child: PageView(
            controller: controller,
            children: [Page1(), Page2(), Page3()],
          ),
        ),
      ),
      // indicators
      Expanded(
        flex: 1,
        child: IndicatorRow()),
      // button
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: SafeArea(
          child: value == 2 ? 
          PrimaryButton(
            text: AppTexts.getStarted ,
            disabled: false,
            ontap: () {
                    context.go(AppRoutes.welcomeMobile.path);
                    getIt.unregister<IndexNotifier>();
                  }
          )
          :
          PrimaryButton(
            text: AppTexts.next,
            disabled: false,
            ontap: () {
                    controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
                  }
          ),),
      ),
      20.h.hg
    ],);
  }
}
