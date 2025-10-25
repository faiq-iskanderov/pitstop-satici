import 'package:dartz/dartz.dart';
import 'package:Pitstop_Partner/src/core/errors/failures.dart';
import 'package:Pitstop_Partner/src/core/network/network_checker.dart';
import 'package:Pitstop_Partner/src/features/initital/data/datasources/api_login_local_datasource.dart';
import 'package:Pitstop_Partner/src/features/initital/data/datasources/api_login_remote_datasource.dart';
import 'package:Pitstop_Partner/src/features/initital/data/models/api_login_request_model.dart';
import 'package:Pitstop_Partner/src/features/initital/domain/repositories/api_login_repository.dart';
import 'package:Pitstop_Partner/src/features/initital/domain/usecases/loginparams.dart';

class ApiLoginRepositoryImpl implements ApiLoginRepository{
  final ApiLoginRemoteDatasource _remoteDataSource;
  final ApiLoginLocalDatasource _localDataSource;
  final NetworkInfo _networkInfo; 

  const ApiLoginRepositoryImpl(this._remoteDataSource, this._localDataSource, this._networkInfo);

  @override
  Future<Either<Failure, String>> login(LoginParams params) async {

    try {
      
      final result = await _networkInfo.check<String>(connected: () async {
        final response = await _remoteDataSource.login(ApiLoginRequestModel(apiToken: params.apiToken, apiSecret: params.apiSecret));
        await _localDataSource.writeAccessToken(response);
        return right(response);
      }, notConnected: () async {
        return left(NetworkFailure(""));
      });
      return result;
    } catch (e) {
      return left(EmptyFailure());
    }
     
  }

}