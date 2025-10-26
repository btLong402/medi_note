import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:medi_note/features/auth/domain/usecases/authenticate_biometric_usecase.dart';
import 'package:medi_note/features/auth/domain/usecases/clear_pin_usecase.dart';
import 'package:medi_note/features/auth/domain/usecases/get_biometric_enabled_usecase.dart';
import 'package:medi_note/features/auth/domain/usecases/get_pin_status_usecase.dart';
import 'package:medi_note/features/auth/domain/usecases/has_enrolled_biometrics_usecase.dart';
import 'package:medi_note/features/auth/domain/usecases/save_pin_usecase.dart';
import 'package:medi_note/features/auth/domain/usecases/set_biometric_enabled_usecase.dart';
import 'package:medi_note/features/auth/domain/usecases/verify_pin_usecase.dart';

part 'auth_state.dart';
part 'auth_cubit.freezed.dart';

@injectable
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(
    this._getPinStatusUseCase,
    this._verifyPinUseCase,
    this._savePinUseCase,
    this._clearPinUseCase,
    this._authenticateBiometricUseCase,
    this._getBiometricEnabledUseCase,
    this._setBiometricEnabledUseCase,
    this._hasEnrolledBiometricsUseCase,
  ) : super(const AuthState());

  final GetPinStatusUseCase _getPinStatusUseCase;
  final VerifyPinUseCase _verifyPinUseCase;
  final SavePinUseCase _savePinUseCase;
  final ClearPinUseCase _clearPinUseCase;
  final AuthenticateBiometricUseCase _authenticateBiometricUseCase;
  final GetBiometricEnabledUseCase _getBiometricEnabledUseCase;
  final SetBiometricEnabledUseCase _setBiometricEnabledUseCase;
  final HasEnrolledBiometricsUseCase _hasEnrolledBiometricsUseCase;

  Future<void> initialize() async {
    emit(state.copyWith(isBusy: true, message: null));

    final hasPinResult = await _getPinStatusUseCase();
    final biometricEnabledResult = await _getBiometricEnabledUseCase();
    final hasBiometricsResult = await _hasEnrolledBiometricsUseCase();

    bool hasPin = false;
    bool isBiometricEnabled = false;
    bool canUseBiometric = false;
    String? errorMessage;

    hasPinResult.fold(
      (failure) => errorMessage = failure.message,
      (value) => hasPin = value,
    );

    biometricEnabledResult.fold(
      (failure) => errorMessage ??= failure.message,
      (value) => isBiometricEnabled = value,
    );

    hasBiometricsResult.fold(
      (failure) => errorMessage ??= failure.message,
      (value) => canUseBiometric = value,
    );

    emit(
      state.copyWith(
        isBusy: false,
        hasPin: hasPin,
        isBiometricEnabled: isBiometricEnabled,
        canUseBiometric: canUseBiometric,
        message: errorMessage,
        stage: hasPin ? AuthStage.locked : AuthStage.pinSetup,
      ),
    );
  }

  Future<void> verifyPin(String pin) async {
    emit(state.copyWith(isBusy: true, message: null));

    final result = await _verifyPinUseCase(VerifyPinParams(pin: pin));
    result.fold(
      (failure) => emit(
        state.copyWith(
          isBusy: false,
          stage: AuthStage.locked,
          message: failure.message,
        ),
      ),
      (isValid) {
        if (isValid) {
          emit(
            state.copyWith(
              isBusy: false,
              stage: AuthStage.unlocked,
              message: null,
            ),
          );
        } else {
          emit(
            state.copyWith(
              isBusy: false,
              stage: AuthStage.locked,
              message: 'Invalid PIN',
            ),
          );
        }
      },
    );
  }

  Future<void> savePin(String pin) async {
    emit(state.copyWith(isBusy: true, message: null));

    final result = await _savePinUseCase(SavePinParams(pin: pin));
    result.fold(
      (failure) => emit(
        state.copyWith(
          isBusy: false,
          stage: AuthStage.error,
          message: failure.message,
        ),
      ),
      (_) => emit(
        state.copyWith(
          isBusy: false,
          stage: AuthStage.locked,
          hasPin: true,
          message: null,
        ),
      ),
    );
  }

  Future<void> clearPin() async {
    emit(state.copyWith(isBusy: true, message: null));

    final result = await _clearPinUseCase();
    result.fold(
      (failure) => emit(
        state.copyWith(
          isBusy: false,
          stage: AuthStage.error,
          message: failure.message,
        ),
      ),
      (_) => emit(
        state.copyWith(
          isBusy: false,
          stage: AuthStage.pinSetup,
          hasPin: false,
          message: null,
        ),
      ),
    );
  }

  Future<void> authenticateBiometric({String? reason}) async {
    if (!state.canAuthenticateWithBiometric) {
      emit(state.copyWith(message: 'Biometric authentication unavailable'));
      return;
    }

    emit(state.copyWith(isBusy: true, message: null));

    final result = await _authenticateBiometricUseCase(
      AuthenticateBiometricParams(reason: reason),
    );

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            isBusy: false,
            stage: AuthStage.locked,
            message: failure.message,
          ),
        );
      },
      (isAuthenticated) {
        if (isAuthenticated) {
          emit(
            state.copyWith(
              isBusy: false,
              stage: AuthStage.unlocked,
              message: null,
            ),
          );
        } else {
          emit(state.copyWith(isBusy: false, stage: AuthStage.locked));
        }
      },
    );
  }

  Future<void> setBiometricEnabled(bool enabled) async {
    if (enabled && !state.canUseBiometric) {
      emit(state.copyWith(message: 'No biometric enrolled on device'));
      return;
    }

    emit(state.copyWith(isBusy: true, message: null));

    final result = await _setBiometricEnabledUseCase(
      SetBiometricEnabledParams(enabled: enabled),
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          isBusy: false,
          stage: state.stage,
          message: failure.message,
        ),
      ),
      (_) => emit(
        state.copyWith(
          isBusy: false,
          isBiometricEnabled: enabled,
          message: null,
        ),
      ),
    );
  }

  void resetError() {
    emit(state.copyWith(message: null));
  }
}
