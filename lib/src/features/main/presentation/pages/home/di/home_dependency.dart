import 'package:Pitstop_Partner/src/features/main/presentation/pages/home/presentation/notifiers/welcome_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class HomeDependency {
  HomeDependency._();

  static void init() {
    getIt.registerLazySingleton(() => WelcomeNotifier());
  }
}