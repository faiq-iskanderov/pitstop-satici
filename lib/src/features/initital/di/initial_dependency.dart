import 'package:dio/dio.dart';
import 'package:Pitstop_Partner/src/core/api/api_helper.dart';
import 'package:Pitstop_Partner/src/core/cache/secure_local_storage.dart';
import 'package:Pitstop_Partner/src/core/network/network_checker.dart';
import 'package:Pitstop_Partner/src/features/initital/data/datasources/api_login_local_datasource.dart';
import 'package:Pitstop_Partner/src/features/initital/data/datasources/api_login_remote_datasource.dart';
import 'package:Pitstop_Partner/src/features/initital/data/datasources/check_token_local_datasource.dart';
import 'package:Pitstop_Partner/src/features/initital/data/repositories/api_login_repository_impl.dart';
import 'package:Pitstop_Partner/src/features/initital/data/repositories/check_token_repository_impl.dart';
import 'package:Pitstop_Partner/src/features/initital/domain/usecases/api_login_usecase.dart';
import 'package:Pitstop_Partner/src/features/initital/domain/usecases/check_token_usecase.dart';
import 'package:Pitstop_Partner/src/features/initital/presentation/blocs/apiloginbloc/api_login_bloc.dart';
import 'package:Pitstop_Partner/src/features/initital/presentation/blocs/checktokenbloc/check_token_bloc.dart';
import 'package:Pitstop_Partner/src/injector/injector_conf.dart';

class InitialDependency {

  InitialDependency._();

  static void init() {

    getIt.registerFactory(() => CheckTokenLocalDataSourceImpl(getIt<SecureLocalStorage>()));

    getIt.registerFactory(() => CheckTokenRepositoryImpl(getIt<CheckTokenLocalDataSourceImpl>()));

    getIt.registerFactory(() => CheckTokenUsecase(getIt<CheckTokenRepositoryImpl>()));

    getIt.registerFactory(() => CheckTokenBloc(getIt<CheckTokenUsecase>()));

    getIt.registerLazySingleton(() => Dio());

    getIt.registerLazySingleton(() => ApiHelper(getIt<Dio>()));

    getIt.registerLazySingleton(() => ApiLoginRemoteDatasourceImpl(getIt<ApiHelper>()));

    getIt.registerLazySingleton(
      () => ApiLoginRepositoryImpl(
        getIt<ApiLoginRemoteDatasourceImpl>(),
        getIt<ApiLoginLocaldataSourceImpl>(),
        getIt<NetworkInfo>(),
      ),
    );

    getIt.registerLazySingleton(
      () => ApiLoginUsecase(getIt<ApiLoginRepositoryImpl>()),
    );

    getIt.registerFactory(() => ApiLoginBloc(getIt<ApiLoginUsecase>()));
  }
}
