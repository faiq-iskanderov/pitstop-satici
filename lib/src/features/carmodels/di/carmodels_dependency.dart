import 'package:Pitstop_Partner/src/core/api/api_helper.dart';
import 'package:Pitstop_Partner/src/core/network/network_checker.dart';
import 'package:Pitstop_Partner/src/features/carmodels/data/datasources/car_models_datasource.dart';
import 'package:Pitstop_Partner/src/features/carmodels/data/repositories/car_models_repository_impl.dart';
import 'package:Pitstop_Partner/src/features/carmodels/domain/usecases/car_models_usecase.dart';
import 'package:Pitstop_Partner/src/features/carmodels/presentation/blocs/carmodels_bloc.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class CarmodelsDependency {
  CarmodelsDependency._();


  static void init() {

    getIt.registerLazySingleton(() => CarModelsDatasourceImpl(getIt<ApiHelper>()));

    getIt.registerLazySingleton(() => CarModelsRepositoryImpl(getIt<CarModelsDatasourceImpl>(), getIt<NetworkInfo>()));

    getIt.registerLazySingleton(() => CarModelsUsecase(getIt<CarModelsRepositoryImpl>()));

    getIt.registerFactory(() => CarmodelsBloc(getIt<CarModelsUsecase>()));
  }
}