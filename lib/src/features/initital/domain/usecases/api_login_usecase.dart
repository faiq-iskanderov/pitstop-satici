import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:Pitstop_Partner/src/core/errors/failures.dart';
import 'package:Pitstop_Partner/src/core/usecases/usecase.dart';
import 'package:Pitstop_Partner/src/features/initital/domain/repositories/api_login_repository.dart';

class ApiLoginUsecase implements UseCase<String, Params>{
  final ApiLoginRepository _apiLoginRepository;
  const ApiLoginUsecase(this._apiLoginRepository);
  @override
  Future<Either<Failure, String>> call(params) {
    return _apiLoginRepository.login(params);
  }
}


class Params extends Equatable {
  final String? apiToken;
  final String apiSecret;

  const Params(this.apiToken, this.apiSecret);

  @override
  List<Object?> get props => [apiToken, apiSecret];
}