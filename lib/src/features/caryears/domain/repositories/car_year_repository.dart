import 'package:dartz/dartz.dart';
import 'package:Pitstop_Partner/src/core/errors/failures.dart';
import 'package:Pitstop_Partner/src/features/caryears/domain/usecases/car_year_params.dart';

abstract class CarYearRepository {
  Future<Either<Failure, List<int>>> getYears(CarYearParams params);
}