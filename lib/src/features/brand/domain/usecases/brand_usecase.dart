import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:Pitstop_Partner/src/core/errors/failures.dart';
import 'package:Pitstop_Partner/src/core/usecases/usecase.dart';
import 'package:Pitstop_Partner/src/features/brand/data/repositories/brand_repository_impl.dart';
import 'package:Pitstop_Partner/src/features/brand/domain/entities/brand_entity.dart';

class BrandUsecase implements UseCase<BrandEntity, Params>{
  final BrandRepositoryImpl _brandRepository;

  const BrandUsecase(this._brandRepository);
  @override
  Future<Either<Failure, BrandEntity>> call(Params? params){
    return _brandRepository.loadBrands();
  }

}

class Params extends Equatable {
  const Params();

  @override
  List<Object?> get props => [];
}