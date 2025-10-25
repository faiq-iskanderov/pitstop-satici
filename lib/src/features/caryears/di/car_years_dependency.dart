import 'package:Pitstop_Partner/src/core/api/api_helper.dart';
import 'package:Pitstop_Partner/src/core/network/network_checker.dart';
import 'package:Pitstop_Partner/src/features/caryears/data/datasources/car_years_datasource.dart';
import 'package:Pitstop_Partner/src/features/caryears/data/repositories/car_year_repository_impl.dart';
import 'package:Pitstop_Partner/src/features/caryears/domain/usecases/car_year_usecase.dart';
import 'package:Pitstop_Partner/src/features/caryears/presentation/blocs/caryears_bloc.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class CarYearsDependency {
  CarYearsDependency._();

  static void init() {

    getIt.registerLazySingleton(() => CarYearsDataSourceImpl(getIt<ApiHelper>()));

    getIt.registerLazySingleton(() => CarYearRepositoryImpl(getIt<CarYearsDataSourceImpl>(), getIt<NetworkInfo>()));

    getIt.registerLazySingleton(() => CarYearUsecase(getIt<CarYearRepositoryImpl>()));

    getIt.registerFactory(() => CaryearsBloc(getIt<CarYearUsecase>()));
  }
}