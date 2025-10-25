import 'package:Pitstop_Partner/src/features/register/presentation/notifiers/field_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class RegisterDependency {
  RegisterDependency._();

  static void init() {
    getIt.registerLazySingleton(() => FieldNotifier());
  }
}