import 'package:Pitstop_Partner/src/features/main/presentation/pages/home/di/home_dependency.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/more/di/more_dependency.dart';
import 'package:Pitstop_Partner/src/features/main/presentation/pages/profile/di/profile_dependency.dart';
import 'package:Pitstop_Partner/src/features/register/di/register_dependency.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:Pitstop_Partner/src/core/cache/secure_local_storage.dart';
import 'package:Pitstop_Partner/src/core/network/network_checker.dart';
import 'package:Pitstop_Partner/src/core/shared/appbar_notifier.dart';
import 'package:Pitstop_Partner/src/core/shared/notifiers/appbarname.dart';
import 'package:Pitstop_Partner/src/features/brand/di/brand_dependency.dart';
import 'package:Pitstop_Partner/src/features/carmodels/di/carmodels_dependency.dart';
import 'package:Pitstop_Partner/src/features/caryears/di/car_years_dependency.dart';
import 'package:Pitstop_Partner/src/features/getting_started/di/getting_started_injector.dart';
import 'package:Pitstop_Partner/src/features/main/di/main_dependency.dart';
import 'package:Pitstop_Partner/src/features/onboarding/di/locator.dart';
import 'package:Pitstop_Partner/src/features/otp/di/otp_page_injector.dart';
import 'package:Pitstop_Partner/src/features/welcome_mobile.dart/di/injector.dart';
import 'package:Pitstop_Partner/src/features/initital/data/datasources/api_login_local_datasource.dart';
import 'package:Pitstop_Partner/src/features/initital/di/initial_dependency.dart';
import 'package:Pitstop_Partner/src/routes/app_router.dart';

final getIt = GetIt.instance;

Future<void> configurationDI() async {
  InitialDependency.init();
  BrandDependency.init();
  CarmodelsDependency.init();
  CarYearsDependency.init();
  MainDependency.init();
  RegisterDependency.init();
  ProfileDependency.init();
  MoreDependency.init();
  HomeDependency.init();
  onboardingInit();
  welcomeInjectorInit();
  otpinit();
  gettingStartedInit();
  
  getIt.registerLazySingleton(() => Appbarname());

  getIt.registerLazySingleton(() => AppbarNotifier());

  getIt.registerLazySingleton<AppRouter>(() => AppRouter());

  getIt.registerLazySingleton(() => FlutterSecureStorage());

  getIt.registerLazySingleton(() => SecureLocalStorage(getIt<FlutterSecureStorage>()));

  getIt.registerLazySingleton(() => InternetConnectionChecker.createInstance());

  getIt.registerLazySingleton(() => NetworkInfo(getIt<InternetConnectionChecker>()));

  getIt.registerLazySingleton(() => ApiLoginLocaldataSourceImpl(getIt<SecureLocalStorage>()));


  
}