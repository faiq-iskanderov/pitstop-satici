import 'package:Pitstop_Partner/src/core/utils/app_colors.dart';
import 'package:Pitstop_Partner/src/core/utils/app_texts.dart';
import 'package:Pitstop_Partner/src/features/onboarding/data/onboarding_model.dart';

class PageviewList {
  PageviewList._();

  static List<OnboardingModel> items = <OnboardingModel>[
    OnboardingModel(
      color: AppColors.anim1Shadow,
      title: AppTexts.title,
      description: AppTexts.description,
    ),
    OnboardingModel(
      color: AppColors.anim2Shadow,
      title: AppTexts.title2,
      description: AppTexts.description2,
    ),
    OnboardingModel(
      color: AppColors.anim3Shadow,
      title: AppTexts.title3,
      description: AppTexts.description3,
    ),
  ];
}