part of 'auth_cubit.dart';

enum AuthStage { unknown, pinSetup, locked, unlocked, error }

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    @Default(AuthStage.unknown) AuthStage stage,
    @Default(false) bool hasPin,
    @Default(false) bool canUseBiometric,
    @Default(false) bool isBiometricEnabled,
    @Default(false) bool isBusy,
    String? message,
  }) = _AuthState;

  const AuthState._();

  bool get canAuthenticateWithBiometric =>
      canUseBiometric && isBiometricEnabled;
}
