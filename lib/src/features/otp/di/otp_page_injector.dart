
import 'package:Pitstop_Partner/src/features/otp/presentation/notifiers/base_notifier.dart';
import 'package:Pitstop_Partner/src/features/otp/presentation/notifiers/completed_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

void otpinit() {
  getIt.registerLazySingleton<CompletedNotifier>(() => CompletedNotifier());
  getIt.registerLazySingleton<BaseNotifier>(() => BaseNotifier());
}