import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_colors.dart';

class AppTextField extends StatelessWidget {
  final String? label;
  final String? hint;
  final String? errorText;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final bool obscureText;
  final bool readOnly;
  final bool enabled;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final FocusNode? focusNode;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final void Function()? onTap;
  final Widget? prefix;
  final Widget? suffix;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixTap;
  final EdgeInsets? contentPadding;
  final bool autofocus;
  final bool autocorrect;
  final bool enableSuggestions;
  final TextCapitalization textCapitalization;

  const AppTextField({
    super.key,
    this.label,
    this.hint,
    this.errorText,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.obscureText = false,
    this.readOnly = false,
    this.enabled = true,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.focusNode,
    this.inputFormatters,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.prefix,
    this.suffix,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixTap,
    this.contentPadding,
    this.autofocus = false,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.textCapitalization = TextCapitalization.none,
  });

  factory AppTextField.password({
    String? label,
    String? hint,
    String? errorText,
    TextEditingController? controller,
    TextInputAction textInputAction = TextInputAction.done,
    FocusNode? focusNode,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
    void Function(String)? onSubmitted,
    required bool isVisible,
    required VoidCallback onVisibilityToggle,
  }) {
    return AppTextField(
      label: label ?? 'Password',
      hint: hint ?? 'Enter your password',
      errorText: errorText,
      controller: controller,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: textInputAction,
      obscureText: !isVisible,
      focusNode: focusNode,
      validator: validator,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      prefixIcon: Icons.lock_outline,
      suffixIcon: isVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined,
      onSuffixTap: onVisibilityToggle,
    );
  }

  factory AppTextField.email({
    String? label,
    String? hint,
    String? errorText,
    TextEditingController? controller,
    TextInputAction textInputAction = TextInputAction.next,
    FocusNode? focusNode,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
    void Function(String)? onSubmitted,
  }) {
    return AppTextField(
      label: label ?? 'Email',
      hint: hint ?? 'Enter your email',
      errorText: errorText,
      controller: controller,
      keyboardType: TextInputType.emailAddress,
      textInputAction: textInputAction,
      focusNode: focusNode,
      validator: validator,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      prefixIcon: Icons.email_outlined,
      autocorrect: false,
    );
  }

  factory AppTextField.phone({
    String? label,
    String? hint,
    String? errorText,
    TextEditingController? controller,
    TextInputAction textInputAction = TextInputAction.next,
    FocusNode? focusNode,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
    void Function(String)? onSubmitted,
  }) {
    return AppTextField(
      label: label ?? 'Phone Number',
      hint: hint ?? 'Enter your phone number',
      errorText: errorText,
      controller: controller,
      keyboardType: TextInputType.phone,
      textInputAction: textInputAction,
      focusNode: focusNode,
      validator: validator,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      prefixIcon: Icons.phone_outlined,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
    );
  }

  factory AppTextField.search({
    String? hint,
    String? errorText,
    TextEditingController? controller,
    FocusNode? focusNode,
    void Function(String)? onChanged,
    void Function(String)? onSubmitted,
    VoidCallback? onClear,
  }) {
    return AppTextField(
      hint: hint ?? 'Search...',
      errorText: errorText,
      controller: controller,
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.search,
      focusNode: focusNode,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      prefixIcon: Icons.search,
      suffixIcon: controller?.text.isNotEmpty == true ? Icons.close : null,
      onSuffixTap: onClear,
    );
  }

  factory AppTextField.multiline({
    String? label,
    String? hint,
    String? errorText,
    TextEditingController? controller,
    TextInputAction textInputAction = TextInputAction.newline,
    FocusNode? focusNode,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
    int? maxLines = 5,
    int? minLines = 3,
    int? maxLength,
  }) {
    return AppTextField(
      label: label,
      hint: hint,
      errorText: errorText,
      controller: controller,
      keyboardType: TextInputType.multiline,
      textInputAction: textInputAction,
      focusNode: focusNode,
      validator: validator,
      onChanged: onChanged,
      maxLines: maxLines,
      minLines: minLines,
      maxLength: maxLength,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: theme.textTheme.labelLarge?.copyWith(
              color: enabled ? colorScheme.onSurface : colorScheme.onSurface.withOpacity(0.5),
            ),
          ),
          SizedBox(height: 8.h),
        ],
        TextFormField(
          controller: controller,
          focusNode: focusNode,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          obscureText: obscureText,
          readOnly: readOnly,
          enabled: enabled,
          maxLines: maxLines,
          minLines: minLines,
          maxLength: maxLength,
          autofocus: autofocus,
          autocorrect: autocorrect,
          enableSuggestions: enableSuggestions,
          textCapitalization: textCapitalization,
          inputFormatters: inputFormatters,
          validator: validator,
          onChanged: onChanged,
          onFieldSubmitted: onSubmitted,
          onTap: onTap,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: enabled ? colorScheme.onSurface : colorScheme.onSurface.withOpacity(0.5),
          ),
          decoration: InputDecoration(
            hintText: hint,
            errorText: errorText,
            prefixIcon: prefixIcon != null
                ? Icon(prefixIcon, size: 20.w, color: colorScheme.onSurfaceVariant)
                : prefix,
            suffixIcon: suffixIcon != null
                ? GestureDetector(
                    onTap: onSuffixTap,
                    child: Icon(suffixIcon, size: 20.w, color: colorScheme.onSurfaceVariant),
                  )
                : suffix,
            contentPadding: contentPadding,
          ),
        ),
      ],
    );
  }
}
