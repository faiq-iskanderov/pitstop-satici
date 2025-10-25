import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:Pitstop_Partner/src/core/errors/failures.dart';
import 'package:Pitstop_Partner/src/core/usecases/usecase.dart';
import 'package:Pitstop_Partner/src/features/caryears/domain/repositories/car_year_repository.dart';

class CarYearUsecase implements UseCase<List<int>, Params>{
  final CarYearRepository _carYearRepository;
  const CarYearUsecase(this._carYearRepository);
  @override
  Future<Either<Failure, List<int>>> call(params) {
    return _carYearRepository.getYears(params);
  }
}


class Params extends Equatable {
  final String brandName;
  final String modelName;
  const Params({required this.brandName, required this.modelName});

  @override
  List<Object?> get props => [brandName, modelName];
}