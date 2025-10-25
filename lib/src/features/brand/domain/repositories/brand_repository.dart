import 'package:dartz/dartz.dart';
import 'package:Pitstop_Partner/src/core/errors/failures.dart';
import 'package:Pitstop_Partner/src/features/brand/domain/entities/brand_entity.dart';

abstract class BrandRepository {
  Future<Either<Failure, BrandEntity>> loadBrands();
}