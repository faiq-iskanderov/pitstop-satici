import 'package:Pitstop_Partner/src/core/api/api_helper.dart';
import 'package:Pitstop_Partner/src/core/network/network_checker.dart';
import 'package:Pitstop_Partner/src/features/brand/data/datasources/brand_remote_datasource.dart';
import 'package:Pitstop_Partner/src/features/brand/data/repositories/brand_repository_impl.dart';
import 'package:Pitstop_Partner/src/features/brand/domain/usecases/brand_usecase.dart';
import 'package:Pitstop_Partner/src/features/brand/presentation/bloc/brand_bloc.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class BrandDependency {

  BrandDependency._();

  static void init() {

    getIt.registerFactory(() => BrandRemoteDataSourceImpl(getIt<ApiHelper>()));

    getIt.registerFactory(() => BrandRepositoryImpl(getIt<BrandRemoteDataSourceImpl>(), getIt<NetworkInfo>()));

    getIt.registerFactory(() => BrandUsecase(getIt<BrandRepositoryImpl>()));
    getIt.registerLazySingleton(() => BrandBloc(getIt<BrandUsecase>()));
  }
}