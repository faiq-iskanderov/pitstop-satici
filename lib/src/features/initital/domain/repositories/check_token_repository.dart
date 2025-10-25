

import 'package:dartz/dartz.dart';
import 'package:Pitstop_Partner/src/core/errors/failures.dart';
import 'package:Pitstop_Partner/src/features/initital/domain/usecases/check_token_params.dart';

abstract class CheckTokenRepository {
    Future<Either<Failure, String?>> checkToken(CheckTokenParams params);
}