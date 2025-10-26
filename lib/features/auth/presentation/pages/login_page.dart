import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:medi_note/core/di/injection_container.dart';
import 'package:medi_note/core/router/app_routes.dart';
import 'package:medi_note/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:medi_note/features/auth/presentation/widgets/pin_indicator.dart';
import 'package:medi_note/features/auth/presentation/widgets/pin_pad.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  static const int _pinLength = 4;

  String _currentPin = '';
  String? _firstPin;
  String? _localMessage;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AuthCubit>()..initialize(),
      child: BlocConsumer<AuthCubit, AuthState>(
        listenWhen: (previous, current) =>
            previous.stage != current.stage ||
            previous.message != current.message,
        listener: (context, state) {
          if (_currentPin.isNotEmpty) {
            setState(() => _currentPin = '');
          }

          if (state.stage != AuthStage.pinSetup &&
              (_firstPin != null || _localMessage != null)) {
            setState(() {
              _firstPin = null;
              _localMessage = null;
            });
          }

          if (state.stage == AuthStage.unlocked) {
            context.go(AppRoutes.dashboardPage);
            return;
          }

          if (state.message != null && state.message!.isNotEmpty) {
            _showSnack(state.message!);
            context.read<AuthCubit>().resetError();
          }
        },
        builder: (context, state) {
          if (state.stage == AuthStage.unknown ||
              (state.stage != AuthStage.error &&
                  state.isBusy &&
                  !state.hasPin)) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (state.stage == AuthStage.error) {
            return _buildErrorState(context, state);
          }

          if (state.stage == AuthStage.unlocked) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          return _buildPinStage(context, state);
        },
      ),
    );
  }

  Widget _buildPinStage(BuildContext context, AuthState state) {
    final theme = Theme.of(context);
    final cubit = context.read<AuthCubit>();
    final isConfirmStep = _firstPin != null;

    final headline = state.stage == AuthStage.pinSetup
        ? (isConfirmStep ? 'Confirm your PIN' : 'Create a PIN')
        : 'Enter your PIN';

    final helperText = state.stage == AuthStage.pinSetup
        ? 'Your PIN protects patient data on this device.'
        : 'Unlock to continue managing patient notes.';

    final message = _localMessage;

    return Scaffold(
      appBar: AppBar(title: const Text('Medi Note')),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 32,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 48),
                    Text(headline, style: theme.textTheme.headlineMedium),
                    const SizedBox(height: 12),
                    Text(helperText, textAlign: TextAlign.center),
                    const SizedBox(height: 32),
                    PinIndicator(
                      filled: _currentPin.length,
                      length: _pinLength,
                    ),
                    const SizedBox(height: 16),
                    if (message != null)
                      Text(
                        message,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.error,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    const SizedBox(height: 32),
                    PinPad(
                      onDigitPressed: (digit) =>
                          _onDigitPressed(context, digit, state),
                      onBackspace: () => _onBackspacePressed(state),
                      onBiometric: state.canAuthenticateWithBiometric
                          ? () => cubit.authenticateBiometric()
                          : null,
                      showBiometric: state.canAuthenticateWithBiometric,
                      enabled: !state.isBusy,
                    ),
                    const SizedBox(height: 24),
                    if (state.canUseBiometric)
                      SwitchListTile.adaptive(
                        value: state.isBiometricEnabled,
                        onChanged: (value) {
                          _clearMessages(context);
                          cubit.setBiometricEnabled(value);
                        },
                        title: const Text('Unlock with biometrics'),
                        subtitle: const Text(
                          'Face ID / Touch ID / Fingerprint',
                        ),
                      ),
                    if (state.hasPin)
                      TextButton(
                        onPressed: state.isBusy ? null : cubit.clearPin,
                        child: const Text('Reset PIN'),
                      ),
                  ],
                ),
              ),
            ),
            if (state.isBusy)
              Container(
                color: Colors.black.withValues(alpha: 0.2),
                child: const Center(child: CircularProgressIndicator()),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, AuthState state) {
    return Scaffold(
      appBar: AppBar(title: const Text('Medi Note')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text(state.message ?? 'Something went wrong'),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => context.read<AuthCubit>().initialize(),
              child: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }

  void _onDigitPressed(BuildContext context, String digit, AuthState state) {
    if (state.isBusy) return;
    _clearMessages(context);

    if (_currentPin.length >= _pinLength) {
      return;
    }

    final updatedPin = '$_currentPin$digit';
    setState(() => _currentPin = updatedPin);

    if (updatedPin.length == _pinLength) {
      final cubit = context.read<AuthCubit>();

      if (state.stage == AuthStage.locked) {
        cubit.verifyPin(updatedPin);
        setState(() => _currentPin = '');
        return;
      }

      if (state.stage == AuthStage.pinSetup) {
        if (_firstPin == null) {
          setState(() {
            _firstPin = updatedPin;
            _localMessage = 'Confirm the new PIN';
            _currentPin = '';
          });
          return;
        }

        if (_firstPin == updatedPin) {
          cubit.savePin(updatedPin);
        } else {
          setState(() {
            _localMessage = 'PIN codes do not match. Try again.';
            _firstPin = null;
          });
        }

        setState(() => _currentPin = '');
      }
    }
  }

  void _onBackspacePressed(AuthState state) {
    if (state.isBusy || _currentPin.isEmpty) {
      return;
    }

    setState(
      () => _currentPin = _currentPin.substring(0, _currentPin.length - 1),
    );
  }

  void _clearMessages(BuildContext context) {
    if (_localMessage != null) {
      setState(() => _localMessage = null);
    }
    final cubit = context.read<AuthCubit>();
    if (cubit.state.message != null) {
      cubit.resetError();
    }
  }

  void _showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
