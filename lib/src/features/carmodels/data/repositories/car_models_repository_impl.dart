import 'package:dartz/dartz.dart';
import 'package:Pitstop_Partner/src/core/errors/failures.dart';
import 'package:Pitstop_Partner/src/core/network/network_checker.dart';
import 'package:Pitstop_Partner/src/features/carmodels/data/datasources/car_models_datasource.dart';
import 'package:Pitstop_Partner/src/features/carmodels/domain/entities/car_models_entity.dart';
import 'package:Pitstop_Partner/src/features/carmodels/domain/repositories/car_models_repository.dart';
import 'package:Pitstop_Partner/src/features/carmodels/domain/usecases/car_models_params.dart';

class CarModelsRepositoryImpl implements CarModelsRepository {
  final CarModelsDatasource _carModelsDatasource;
  final NetworkInfo _networkInfo;
  const CarModelsRepositoryImpl(this._carModelsDatasource, this._networkInfo);
  @override
  Future<Either<Failure, CarModelsEntity>> loadModels(
    CarModelsParams params,
  ) async {
    try {
      final result = await _networkInfo.check<CarModelsEntity>(
        connected: () async {
          final response = await _carModelsDatasource.loadModels(params);
          return right(response);
        },
        notConnected: () async {
          return left(NetworkFailure("Nə isə baş verdi"));
        },
      );
      return result;
    } catch (e) {
      return left(CacheFailure());
    }
  }
}
