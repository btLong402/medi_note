import 'package:flutter/material.dart';

class PinPad extends StatelessWidget {
  const PinPad({
    super.key,
    required this.onDigitPressed,
    required this.onBackspace,
    this.onBiometric,
    this.showBiometric = false,
    this.enabled = true,
  });

  final void Function(String digit) onDigitPressed;
  final VoidCallback onBackspace;
  final VoidCallback? onBiometric;
  final bool showBiometric;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    Widget buildDigitButton(String label) {
      return _PinPadButton(
        label: label,
        onPressed: enabled ? () => onDigitPressed(label) : null,
      );
    }

    Widget buildIconButton(IconData icon, {VoidCallback? onPressed}) {
      return _PinPadButton.icon(
        icon: icon,
        onPressed: enabled ? onPressed : null,
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              buildDigitButton('1'),
              buildDigitButton('2'),
              buildDigitButton('3'),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              buildDigitButton('4'),
              buildDigitButton('5'),
              buildDigitButton('6'),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              buildDigitButton('7'),
              buildDigitButton('8'),
              buildDigitButton('9'),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              showBiometric
                  ? buildIconButton(Icons.fingerprint, onPressed: onBiometric)
                  : const SizedBox(width: 64, height: 64),
              buildDigitButton('0'),
              buildIconButton(Icons.backspace_outlined, onPressed: onBackspace),
            ],
          ),
        ],
      ),
    );
  }
}

class _PinPadButton extends StatelessWidget {
  const _PinPadButton({required this.onPressed, required this.label})
    : icon = null;

  const _PinPadButton.icon({required this.onPressed, required this.icon})
    : label = null;

  final VoidCallback? onPressed;
  final String? label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final child = icon != null
        ? Icon(icon, size: 28)
        : Text(label ?? '', style: theme.textTheme.headlineSmall);

    return SizedBox(
      width: 64,
      height: 64,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
        ),
        child: child,
      ),
    );
  }
}
