import 'package:dartz/dartz.dart';

import 'package:medi_note/core/error/failures.dart';

abstract class AuthRepository {
  Future<Either<Failure, bool>> hasPin();
  Future<Either<Failure, bool>> verifyPin(String pin);
  Future<Either<Failure, void>> savePin(String pin);
  Future<Either<Failure, void>> clearPin();
  Future<Either<Failure, bool>> authenticateBiometric({String? reason});
  Future<Either<Failure, bool>> isBiometricEnabled();
  Future<Either<Failure, void>> setBiometricEnabled(bool enabled);
  Future<Either<Failure, bool>> hasEnrolledBiometrics();
}
