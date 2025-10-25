import 'package:Pitstop_Partner/src/features/main/presentation/notifier/bottom_bar_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class MainDependency {
  MainDependency._();

  static void init() {
    getIt.registerLazySingleton(() => BottomBarNotifier());
  }
}