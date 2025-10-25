import 'package:dartz/dartz.dart';
import 'package:Pitstop_Partner/src/core/errors/failures.dart';
import 'package:Pitstop_Partner/src/features/initital/data/datasources/check_token_local_datasource.dart';
import 'package:Pitstop_Partner/src/features/initital/domain/repositories/check_token_repository.dart';
import 'package:Pitstop_Partner/src/features/initital/domain/usecases/check_token_params.dart';

class CheckTokenRepositoryImpl implements CheckTokenRepository {
  final CheckTokenLocalDatasource _checkTokenLocalDataSource;
  const CheckTokenRepositoryImpl(this._checkTokenLocalDataSource);

  @override
  Future<Either<Failure, String?>> checkToken(CheckTokenParams params) async {
    final result = await _checkTokenLocalDataSource.checkToken(params.key);

    return right(result);
  }
}
