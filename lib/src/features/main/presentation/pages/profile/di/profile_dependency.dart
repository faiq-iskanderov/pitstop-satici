import 'package:Pitstop_Partner/src/features/main/presentation/pages/profile/presentation/notifiers/profile_image_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class ProfileDependency {
  ProfileDependency._();

  static void init() {
    getIt.registerLazySingleton(() => ProfileImageNotifier());
  }
}