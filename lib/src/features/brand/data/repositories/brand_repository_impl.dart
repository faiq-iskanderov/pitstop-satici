import 'package:dartz/dartz.dart';
import 'package:Pitstop_Partner/src/core/errors/failures.dart';
import 'package:Pitstop_Partner/src/core/network/network_checker.dart';
import 'package:Pitstop_Partner/src/features/brand/data/datasources/brand_remote_datasource.dart';
import 'package:Pitstop_Partner/src/features/brand/domain/entities/brand_entity.dart';
import 'package:Pitstop_Partner/src/features/brand/domain/repositories/brand_repository.dart';

class BrandRepositoryImpl implements BrandRepository{

  final BrandRemoteDataSourceImpl _brandRemoteDataSourceImpl;
  final NetworkInfo _networkInfo;


  const BrandRepositoryImpl(this._brandRemoteDataSourceImpl, this._networkInfo);

  @override
  Future<Either<Failure, BrandEntity>> loadBrands() async {
    try {
      final result = await _networkInfo.check<BrandEntity>(
        connected: () async {
          final response = await _brandRemoteDataSourceImpl.loadBrands();
          return right(response);
        },
        notConnected: () async {
          return left(NetworkFailure("network islemedi"));
        }
      );
      return result;
    } catch (e) {
      
      return left(NetworkFailure("ala ne bilim catch dusdu"));
    }
  }

}