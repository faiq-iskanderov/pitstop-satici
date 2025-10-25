import 'package:dartz/dartz.dart';
import 'package:Pitstop_Partner/src/core/errors/failures.dart';
import 'package:Pitstop_Partner/src/features/initital/domain/usecases/loginparams.dart';

abstract class ApiLoginRepository {
  Future<Either<Failure, String>> login(LoginParams params);
}