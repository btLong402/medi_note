import 'package:flutter/material.dart';

/// ✅ Modern version for Flutter 3.24+ (Dart 3.5)
/// Reusable custom AppBar compatible with Material 3 and withValues()
class AppBarCustom extends StatelessWidget implements PreferredSizeWidget {
  const AppBarCustom({
    super.key,
    this.title,
    this.titleWidget,
    this.bottom,
    this.actions,
    this.onBackPressed,
    this.leading,
    this.leadingWidth,
    this.backgroundColor,
    this.centerTitle = true,
    this.enableBackButton = true,
  });

  final String? title;
  final Widget? titleWidget;
  final PreferredSizeWidget? bottom;
  final List<Widget>? actions;
  final VoidCallback? onBackPressed;
  final Widget? leading;
  final double? leadingWidth;
  final Color? backgroundColor;
  final bool centerTitle;
  final bool enableBackButton;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final onSurfaceColor = colorScheme.onSurface.withValues(alpha: 0.6);

    return AppBar(
      backgroundColor: backgroundColor ?? colorScheme.surface,
      centerTitle: centerTitle,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      leadingWidth: leadingWidth,
      leading: _buildLeading(context, onSurfaceColor),
      title:
          titleWidget ??
          (title != null
              ? Text(title!, style: Theme.of(context).textTheme.titleLarge)
              : null),
      actions: actions,
      bottom: bottom,
    );
  }

  Widget? _buildLeading(BuildContext context, Color iconColor) {
    if (enableBackButton) {
      return IconButton(
        icon: Icon(
          Icons.arrow_back_ios_new_rounded,
          color: iconColor,
          size: 20,
        ),
        splashRadius: 24,
        onPressed: onBackPressed ?? () => Navigator.of(context).maybePop(),
      );
    }
    return leading;
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));
}
