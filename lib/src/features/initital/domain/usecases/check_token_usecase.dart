import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:Pitstop_Partner/src/core/errors/failures.dart';
import 'package:Pitstop_Partner/src/core/usecases/usecase.dart';
import 'package:Pitstop_Partner/src/features/initital/domain/repositories/check_token_repository.dart';


class CheckTokenUsecase implements UseCase<String?, Params>{
  final CheckTokenRepository _checkTokenRepository;
  const CheckTokenUsecase(this._checkTokenRepository);

  @override
  Future<Either<Failure, String?>> call(Params? params) {
    return _checkTokenRepository.checkToken(params!);
  }
}

class Params extends Equatable {
  final String key;
  const Params(this.key);

  @override
  List<Object?> get props => [key];
}