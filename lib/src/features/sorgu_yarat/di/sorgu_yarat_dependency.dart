import 'package:Pitstop_Partner/src/features/sorgu_yarat/presentation/notifier/image_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class SorguYaratDependency {
  SorguYaratDependency._();

  void init() {
    getIt.registerLazySingleton(() => ImageNotifier());
  }
}