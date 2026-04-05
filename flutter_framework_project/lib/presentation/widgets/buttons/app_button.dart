import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_colors.dart';

enum AppButtonType { primary, secondary, outlined, text, danger }

enum AppButtonSize { small, medium, large }

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final AppButtonSize size;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? icon;
  final IconData? suffixIcon;
  final double? width;
  final double? height;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = AppButtonType.primary,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.icon,
    this.suffixIcon,
    this.width,
    this.height,
    this.padding,
    this.borderRadius,
  });

  factory AppButton.primary({
    required String text,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isFullWidth = false,
    IconData? icon,
    IconData? suffixIcon,
  }) {
    return AppButton(
      text: text,
      onPressed: onPressed,
      type: AppButtonType.primary,
      isLoading: isLoading,
      isFullWidth: isFullWidth,
      icon: icon,
      suffixIcon: suffixIcon,
    );
  }

  factory AppButton.secondary({
    required String text,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isFullWidth = false,
    IconData? icon,
    IconData? suffixIcon,
  }) {
    return AppButton(
      text: text,
      onPressed: onPressed,
      type: AppButtonType.secondary,
      isLoading: isLoading,
      isFullWidth: isFullWidth,
      icon: icon,
      suffixIcon: suffixIcon,
    );
  }

  factory AppButton.outlined({
    required String text,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isFullWidth = false,
    IconData? icon,
    IconData? suffixIcon,
  }) {
    return AppButton(
      text: text,
      onPressed: onPressed,
      type: AppButtonType.outlined,
      isLoading: isLoading,
      isFullWidth: isFullWidth,
      icon: icon,
      suffixIcon: suffixIcon,
    );
  }

  factory AppButton.text({
    required String text,
    VoidCallback? onPressed,
    bool isLoading = false,
    IconData? icon,
    IconData? suffixIcon,
  }) {
    return AppButton(
      text: text,
      onPressed: onPressed,
      type: AppButtonType.text,
      isLoading: isLoading,
      icon: icon,
      suffixIcon: suffixIcon,
    );
  }

  factory AppButton.danger({
    required String text,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isFullWidth = false,
    IconData? icon,
    IconData? suffixIcon,
  }) {
    return AppButton(
      text: text,
      onPressed: onPressed,
      type: AppButtonType.danger,
      isLoading: isLoading,
      isFullWidth: isFullWidth,
      icon: icon,
      suffixIcon: suffixIcon,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget buttonChild = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading) ...[
          SizedBox(
            width: _getIconSize(),
            height: _getIconSize(),
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(_getLoadingColor()),
            ),
          ),
          SizedBox(width: 8.w),
        ] else if (icon != null) ...[
          Icon(icon, size: _getIconSize()),
          SizedBox(width: 8.w),
        ],
        Text(text),
        if (suffixIcon != null && !isLoading) ...[
          SizedBox(width: 8.w),
          Icon(suffixIcon, size: _getIconSize()),
        ],
      ],
    );

    final buttonStyle = _getButtonStyle(theme);

    Widget button;
    switch (type) {
      case AppButtonType.primary:
      case AppButtonType.secondary:
      case AppButtonType.danger:
        button = ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: buttonStyle,
          child: buttonChild,
        );
        break;
      case AppButtonType.outlined:
        button = OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: buttonStyle,
          child: buttonChild,
        );
        break;
      case AppButtonType.text:
        button = TextButton(
          onPressed: isLoading ? null : onPressed,
          style: buttonStyle,
          child: buttonChild,
        );
        break;
    }

    if (isFullWidth) {
      return SizedBox(
        width: double.infinity,
        child: button,
      );
    }

    if (width != null || height != null) {
      return SizedBox(
        width: width,
        height: height,
        child: button,
      );
    }

    return button;
  }

  double _getIconSize() {
    switch (size) {
      case AppButtonSize.small:
        return 16.w;
      case AppButtonSize.medium:
        return 20.w;
      case AppButtonSize.large:
        return 24.w;
    }
  }

  Color _getLoadingColor() {
    switch (type) {
      case AppButtonType.primary:
      case AppButtonType.secondary:
      case AppButtonType.danger:
        return Colors.white;
      case AppButtonType.outlined:
      case AppButtonType.text:
        return AppColors.primary;
    }
  }

  ButtonStyle _getButtonStyle(ThemeData theme) {
    final basePadding = padding ?? _getPadding();
    final baseBorderRadius = borderRadius ?? _getBorderRadius();

    switch (type) {
      case AppButtonType.primary:
        return ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          padding: basePadding,
          shape: RoundedRectangleBorder(borderRadius: baseBorderRadius),
          textStyle: _getTextStyle(theme),
          minimumSize: Size(0, _getHeight()),
        );
      case AppButtonType.secondary:
        return ElevatedButton.styleFrom(
          backgroundColor: AppColors.secondary,
          foregroundColor: Colors.white,
          padding: basePadding,
          shape: RoundedRectangleBorder(borderRadius: baseBorderRadius),
          textStyle: _getTextStyle(theme),
          minimumSize: Size(0, _getHeight()),
        );
      case AppButtonType.danger:
        return ElevatedButton.styleFrom(
          backgroundColor: AppColors.error,
          foregroundColor: Colors.white,
          padding: basePadding,
          shape: RoundedRectangleBorder(borderRadius: baseBorderRadius),
          textStyle: _getTextStyle(theme),
          minimumSize: Size(0, _getHeight()),
        );
      case AppButtonType.outlined:
        return OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: BorderSide(color: AppColors.primary, width: 1.5),
          padding: basePadding,
          shape: RoundedRectangleBorder(borderRadius: baseBorderRadius),
          textStyle: _getTextStyle(theme),
          minimumSize: Size(0, _getHeight()),
        );
      case AppButtonType.text:
        return TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          padding: basePadding,
          shape: RoundedRectangleBorder(borderRadius: baseBorderRadius),
          textStyle: _getTextStyle(theme),
        );
    }
  }

  EdgeInsets _getPadding() {
    switch (size) {
      case AppButtonSize.small:
        return EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h);
      case AppButtonSize.medium:
        return EdgeInsets.symmetric(horizontal: 24.w, vertical: 14.h);
      case AppButtonSize.large:
        return EdgeInsets.symmetric(horizontal: 32.w, vertical: 18.h);
    }
  }

  double _getHeight() {
    switch (size) {
      case AppButtonSize.small:
        return 36.h;
      case AppButtonSize.medium:
        return 48.h;
      case AppButtonSize.large:
        return 56.h;
    }
  }

  BorderRadius _getBorderRadius() {
    switch (size) {
      case AppButtonSize.small:
        return BorderRadius.circular(8.r);
      case AppButtonSize.medium:
        return BorderRadius.circular(12.r);
      case AppButtonSize.large:
        return BorderRadius.circular(16.r);
    }
  }

  TextStyle _getTextStyle(ThemeData theme) {
    final baseStyle = theme.textTheme.labelLarge!;
    switch (size) {
      case AppButtonSize.small:
        return baseStyle.copyWith(fontSize: 12.sp);
      case AppButtonSize.medium:
        return baseStyle.copyWith(fontSize: 14.sp);
      case AppButtonSize.large:
        return baseStyle.copyWith(fontSize: 16.sp);
    }
  }
}
