import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:Pitstop_Partner/src/core/errors/failures.dart';
import 'package:Pitstop_Partner/src/core/usecases/usecase.dart';
import 'package:Pitstop_Partner/src/features/carmodels/domain/entities/car_models_entity.dart';
import 'package:Pitstop_Partner/src/features/carmodels/domain/repositories/car_models_repository.dart';
import 'package:Pitstop_Partner/src/features/carmodels/domain/usecases/car_models_params.dart';

class CarModelsUsecase implements UseCase<CarModelsEntity, Params>{
  final CarModelsRepository _carModelsRepository;

  const CarModelsUsecase(this._carModelsRepository);

  
  @override
  Future<Either<Failure, CarModelsEntity>> call(CarModelsParams params) {
    return _carModelsRepository.loadModels(params);
  }

}

class Params extends Equatable{
  final String brandName;
  const Params(this.brandName);

  @override
  List<Object?> get props => [brandName];
}