import 'package:Pitstop_Partner/src/features/onboarding/presentation/state/index_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';


void onboardingInit() {
  getIt.registerLazySingleton<IndexNotifier>(() => IndexNotifier());
}