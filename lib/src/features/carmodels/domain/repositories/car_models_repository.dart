import 'package:dartz/dartz.dart';
import 'package:Pitstop_Partner/src/core/errors/failures.dart';
import 'package:Pitstop_Partner/src/features/carmodels/domain/entities/car_models_entity.dart';
import 'package:Pitstop_Partner/src/features/carmodels/domain/usecases/car_models_params.dart';

abstract class CarModelsRepository {
  Future<Either<Failure, CarModelsEntity>> loadModels(CarModelsParams params);
}