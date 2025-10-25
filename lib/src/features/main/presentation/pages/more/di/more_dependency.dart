import 'package:Pitstop_Partner/src/features/main/presentation/pages/more/presentation/notifiers/switch_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class MoreDependency {
  MoreDependency._();

  static void init() {
    getIt.registerLazySingleton(() => SwitchNotifier());
  }
}