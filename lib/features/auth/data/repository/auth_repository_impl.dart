import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:medi_note/core/error/failures.dart';
import 'package:medi_note/core/network/base_repository.dart';
import 'package:medi_note/features/auth/data/data_source/auth_local_data_source.dart';
import 'package:medi_note/features/auth/domain/repository/auth_repository.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl extends BaseRepository implements AuthRepository {
  AuthRepositoryImpl(this._localDataSource);

  final AuthLocalDataSource _localDataSource;

  @override
  Future<Either<Failure, bool>> hasPin() {
    return safeApiCall(_localDataSource.hasPin);
  }

  @override
  Future<Either<Failure, bool>> verifyPin(String pin) {
    return safeApiCall(() => _localDataSource.verifyPin(pin));
  }

  @override
  Future<Either<Failure, void>> savePin(String pin) {
    return safeApiCall(() => _localDataSource.savePin(pin));
  }

  @override
  Future<Either<Failure, void>> clearPin() {
    return safeApiCall(_localDataSource.clearPin);
  }

  @override
  Future<Either<Failure, bool>> authenticateBiometric({String? reason}) {
    return safeApiCall(
      () => _localDataSource.authenticateBiometric(localizedReason: reason),
    );
  }

  @override
  Future<Either<Failure, bool>> isBiometricEnabled() {
    return safeApiCall(_localDataSource.isBiometricEnabled);
  }

  @override
  Future<Either<Failure, void>> setBiometricEnabled(bool enabled) {
    return safeApiCall(() => _localDataSource.setBiometricEnabled(enabled));
  }

  @override
  Future<Either<Failure, bool>> hasEnrolledBiometrics() {
    return safeApiCall(_localDataSource.hasEnrolledBiometrics);
  }
}
