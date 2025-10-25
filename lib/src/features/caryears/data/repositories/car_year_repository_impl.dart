import 'package:dartz/dartz.dart';
import 'package:Pitstop_Partner/src/core/errors/failures.dart';
import 'package:Pitstop_Partner/src/core/network/network_checker.dart';
import 'package:Pitstop_Partner/src/features/caryears/data/datasources/car_years_datasource.dart';
import 'package:Pitstop_Partner/src/features/caryears/domain/repositories/car_year_repository.dart';
import 'package:Pitstop_Partner/src/features/caryears/domain/usecases/car_year_params.dart';

class CarYearRepositoryImpl implements CarYearRepository {
  final CarYearsDatasource _carYearDataSource;
  final NetworkInfo _networkInfo;
  const CarYearRepositoryImpl(this._carYearDataSource, this._networkInfo);

  @override
  Future<Either<Failure, List<int>>> getYears(CarYearParams params) async {
    try {
      final result = await _networkInfo.check<List<int>>(
        connected: () async {
          final response = await _carYearDataSource.loadCarYears(params);
          return right(response);
          
        },
        notConnected: () async {
          return left(NetworkFailure("Connection fail"));
        },
      );
      return result;
    } catch (e) {
      return left(NetworkFailure(e.toString()));
    }
  }
}
