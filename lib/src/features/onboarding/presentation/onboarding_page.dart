import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/onboarding/presentation/state/index_notifier.dart';
import 'package:Pitstop_Partner/src/features/onboarding/presentation/widgets/onboarding_main.dart';
import 'package:Pitstop_Partner/src/features/onboarding/presentation/widgets/skip_button.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';
import 'package:Pitstop_Partner/src/routes/app_routes.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController controller = PageController();
  bool isAnimating = false;
  

  @override
  void initState() {
    super.initState();
    controller.addListener(() {
      getIt<IndexNotifier>().set(controller.page!.round());
    });
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    return ValueListenableBuilder<int>(
      valueListenable: getIt<IndexNotifier>(),
      builder: (context, value, child) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (controller.hasClients && controller.page!.round() != value) {
          isAnimating = true;
          controller
              .animateToPage(
                value,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              )
              .then((_) => isAnimating = false);
        }
        });
        return Scaffold(
          backgroundColor: AppColors.background,
          body: Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                bottom: 0,
                child: OnboardingMain(
                  value: value,
                  screenSize: screenSize,
                  controller: controller,
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: SafeArea(
                  child: SkipButton(
                    text: AppTexts.skip,
                    ontap: () {
                      // context.go(AppRoutes.welcomeMobile.path);
                      context.go(AppRoutes.mainWrapper.path);
                      getIt.unregister<IndexNotifier>();
                    },
                  ),
                ),
              ),
              Positioned(
                left: 10,
                top: 10,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  child: value > 0
                      ? SafeArea(
                        child: SkipButton(
                          text: AppTexts.geri,
                          ontap: () => controller.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          ),
                        ),
                      )
                      : SizedBox(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
