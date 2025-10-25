import 'package:Pitstop_Partner/src/features/getting_started/presentation/notifiers/brand_notifier.dart';
import 'package:Pitstop_Partner/src/features/getting_started/presentation/notifiers/have_car_notifier.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

gettingStartedInit() {
  getIt.registerLazySingleton<HaveCarNotifier>(() => HaveCarNotifier());
  getIt.registerLazySingleton<BrandNotifier>(() => BrandNotifier());
}