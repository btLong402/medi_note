import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:local_auth/local_auth.dart';

import 'package:medi_note/core/constants/preference_keys.dart';
import 'package:medi_note/core/error/exceptions.dart';

abstract class AuthLocalDataSource {
  Future<bool> hasPin();
  Future<void> savePin(String pin);
  Future<bool> verifyPin(String pin);
  Future<void> clearPin();
  Future<bool> isBiometricEnabled();
  Future<void> setBiometricEnabled(bool enabled);
  Future<bool> authenticateBiometric({String? localizedReason});
  Future<bool> hasEnrolledBiometrics();
}

@LazySingleton(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  AuthLocalDataSourceImpl({
    required FlutterSecureStorage secureStorage,
    required LocalAuthentication localAuth,
  }) : _secureStorage = secureStorage,
       _localAuth = localAuth;

  final FlutterSecureStorage _secureStorage;
  final LocalAuthentication _localAuth;

  static const _pinKey = PreferenceKeys.password;
  static const _pinSaltKey = PreferenceKeys.pinSalt;
  static const _biometricKey = PreferenceKeys.biometricFlag;

  @override
  Future<bool> hasPin() async {
    final hash = await _secureStorage.read(key: _pinKey);
    return hash != null && hash.isNotEmpty;
  }

  @override
  Future<void> savePin(String pin) async {
    if (pin.isEmpty) {
      throw const ValidationException('PIN must not be empty');
    }
    if (pin.length < 4) {
      throw const ValidationException('PIN must be at least 4 digits');
    }

    final random = Random.secure();
    final saltBytes = List<int>.generate(16, (_) => random.nextInt(256));
    final salt = base64UrlEncode(saltBytes);
    final hash = _hashPin(pin: pin, salt: salt);

    await _secureStorage.write(key: _pinSaltKey, value: salt);
    await _secureStorage.write(key: _pinKey, value: hash);
  }

  @override
  Future<bool> verifyPin(String pin) async {
    final storedHash = await _secureStorage.read(key: _pinKey);
    final salt = await _secureStorage.read(key: _pinSaltKey);
    if (storedHash == null || salt == null) {
      throw const AuthException('PIN not set');
    }
    final hash = _hashPin(pin: pin, salt: salt);
    return hash == storedHash;
  }

  @override
  Future<void> clearPin() async {
    await _secureStorage.delete(key: _pinKey);
    await _secureStorage.delete(key: _pinSaltKey);
  }

  @override
  Future<bool> isBiometricEnabled() async {
    final flag = await _secureStorage.read(key: _biometricKey);
    return flag == 'true';
  }

  @override
  Future<void> setBiometricEnabled(bool enabled) async {
    if (enabled) {
      await _secureStorage.write(key: _biometricKey, value: 'true');
    } else {
      await _secureStorage.delete(key: _biometricKey);
    }
  }

  @override
  Future<bool> authenticateBiometric({String? localizedReason}) async {
    final canCheck = await _localAuth.canCheckBiometrics;
    final isDeviceSupported = await _localAuth.isDeviceSupported();
    if (!canCheck || !isDeviceSupported) {
      throw const AuthException('Biometric authentication not available');
    }

    try {
      return await _localAuth.authenticate(
        localizedReason: localizedReason ?? 'Authenticate to continue',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );
    } on Exception catch (error) {
      throw AuthException('Biometric authentication failed', cause: error);
    }
  }

  @override
  Future<bool> hasEnrolledBiometrics() async {
    final canCheck = await _localAuth.canCheckBiometrics;
    if (!canCheck) {
      return false;
    }
    final types = await _localAuth.getAvailableBiometrics();
    return types.isNotEmpty;
  }

  String _hashPin({required String pin, required String salt}) {
    final bytes = utf8.encode('$salt:$pin');
    final digest = sha256.convert(bytes);
    return digest.toString();
  }
}
