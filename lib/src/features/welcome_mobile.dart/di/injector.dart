import 'package:Pitstop_Partner/src/features/welcome_mobile.dart/presentation/notifiers/button_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

void welcomeInjectorInit() {
  getIt.registerLazySingleton<ButtonNotifier>(() => ButtonNotifier());
}