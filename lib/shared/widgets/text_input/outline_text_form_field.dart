import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OutlineTextFormField extends StatelessWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final VoidCallback? onEditingComplete;
  final VoidCallback? onTap;

  final bool readOnly;
  final bool obscureText;
  final bool enabled;
  final bool autoFocus;
  final bool? showCursor;

  final TextAlign textAlign;
  final TextAlignVertical? textAlignVertical;
  final Clip clipBehavior;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final MouseCursor? mouseCursor;
  final List<TextInputFormatter>? inputFormatters;

  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Widget? label;
  final Widget? error;

  final EdgeInsetsGeometry? contentPadding;
  final BoxConstraints? suffixIconConstraints;
  final Color? fillColor;
  final Color? cursorColor;
  final TextStyle? style;
  final TextStyle? hintStyle;
  final TextStyle? labelStyle;
  final String? hintText;
  final String? labelText;

  final InputBorder? border;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final double? borderRadius;

  final AutovalidateMode autovalidateMode;
  final Function(PointerDownEvent)? onTapOutside;

  const OutlineTextFormField({
    super.key,
    this.controller,
    this.focusNode,
    this.validator,
    this.onChanged,
    this.onEditingComplete,
    this.onTap,
    this.readOnly = false,
    this.obscureText = false,
    this.enabled = true,
    this.autoFocus = false,
    this.showCursor,
    this.textAlign = TextAlign.start,
    this.textAlignVertical,
    this.clipBehavior = Clip.hardEdge,
    this.maxLines = 1,
    this.minLines = 1,
    this.maxLength,
    this.keyboardType,
    this.textInputAction,
    this.mouseCursor,
    this.inputFormatters,
    this.prefixIcon,
    this.suffixIcon,
    this.label,
    this.error,
    this.contentPadding,
    this.suffixIconConstraints,
    this.fillColor,
    this.cursorColor,
    this.style,
    this.hintStyle,
    this.labelStyle,
    this.hintText,
    this.labelText,
    this.border,
    this.enabledBorder,
    this.focusedBorder,
    this.borderRadius,
    this.autovalidateMode = AutovalidateMode.disabled,
    this.onTapOutside,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      readOnly: readOnly,
      obscureText: obscureText,
      autofocus: autoFocus,
      autovalidateMode: autovalidateMode,
      enabled: enabled,
      cursorColor: cursorColor ?? theme.colorScheme.primary,
      textAlign: textAlign,
      textAlignVertical: textAlignVertical,
      style: style ?? theme.textTheme.bodyMedium,
      onTap: onTap,
      onChanged: onChanged,
      validator: validator,
      inputFormatters: inputFormatters,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      clipBehavior: clipBehavior,
      showCursor: showCursor,
      mouseCursor: mouseCursor,
      maxLength: maxLength,
      minLines: minLines,
      maxLines: maxLines,
      onEditingComplete: () {
        onEditingComplete?.call();
        FocusScope.of(context).unfocus();
      },
      onTapOutside: onTapOutside,
      decoration: InputDecoration(
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        suffixIconConstraints: suffixIconConstraints,
        contentPadding:
            contentPadding ??
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        filled: true,
        fillColor:
            fillColor ??
            theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.7),
        hintText: hintText,
        label: label,
        labelText: labelText,
        labelStyle: labelStyle ?? theme.textTheme.labelMedium,
        hintStyle:
            hintStyle ??
            theme.textTheme.bodyMedium?.copyWith(color: theme.disabledColor),
        error: error,
        border: border ?? _defaultBorder(theme),
        enabledBorder: enabledBorder ?? _defaultBorder(theme),
        focusedBorder:
            focusedBorder ??
            _defaultBorder(theme, color: theme.colorScheme.primary, width: 1.4),
        disabledBorder: _defaultBorder(
          theme,
          color: theme.disabledColor.withValues(alpha: 0.3),
        ),
      ),
    );
  }

  OutlineInputBorder _defaultBorder(
    ThemeData theme, {
    Color? color,
    double width = 1,
  }) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius ?? 10),
      borderSide: BorderSide(
        color: color ?? theme.dividerColor.withValues(alpha: 0.6),
        width: width,
      ),
    );
  }
}
