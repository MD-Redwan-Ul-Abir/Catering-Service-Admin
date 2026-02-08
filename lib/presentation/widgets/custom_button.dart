// lib/presentation/widgets/custom_button.dart

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_text_style.dart';

enum ButtonVariant {
  /// Solid filled button — primary action
  filled,

  /// Soft tinted background — secondary action
  soft,

  /// Border only — tertiary action
  outline,

  /// No background — minimal action
  text,

  /// Danger/destructive action
  danger,

  /// Success/confirm action
  success,
}

enum ButtonSize { small, medium, large }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonVariant variant;
  final ButtonSize size;
  final Color? color;
  final IconData? icon;
  final bool iconRight;
  final bool isLoading;
  final bool isDisabled;
  final bool fullWidth;
  final double? borderRadius;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.variant = ButtonVariant.filled,
    this.size = ButtonSize.medium,
    this.color,
    this.icon,
    this.iconRight = false,
    this.isLoading = false,
    this.isDisabled = false,
    this.fullWidth = true,
    this.borderRadius,
  });

  // Convenience constructors
  const CustomButton.filled({
    super.key,
    required this.text,
    this.onPressed,
    this.size = ButtonSize.medium,
    this.color,
    this.icon,
    this.iconRight = false,
    this.isLoading = false,
    this.isDisabled = false,
    this.fullWidth = true,
    this.borderRadius,
  }) : variant = ButtonVariant.filled;

  const CustomButton.soft({
    super.key,
    required this.text,
    this.onPressed,
    this.size = ButtonSize.medium,
    this.color,
    this.icon,
    this.iconRight = false,
    this.isLoading = false,
    this.isDisabled = false,
    this.fullWidth = true,
    this.borderRadius,
  }) : variant = ButtonVariant.soft;

  const CustomButton.outline({
    super.key,
    required this.text,
    this.onPressed,
    this.size = ButtonSize.medium,
    this.color,
    this.icon,
    this.iconRight = false,
    this.isLoading = false,
    this.isDisabled = false,
    this.fullWidth = true,
    this.borderRadius,
  }) : variant = ButtonVariant.outline;

  const CustomButton.text({
    super.key,
    required this.text,
    this.onPressed,
    this.size = ButtonSize.medium,
    this.color,
    this.icon,
    this.iconRight = false,
    this.isLoading = false,
    this.isDisabled = false,
    this.fullWidth = true,
    this.borderRadius,
  }) : variant = ButtonVariant.text;

  const CustomButton.danger({
    super.key,
    required this.text,
    this.onPressed,
    this.size = ButtonSize.medium,
    this.icon,
    this.iconRight = false,
    this.isLoading = false,
    this.isDisabled = false,
    this.fullWidth = true,
    this.borderRadius,
  }) : variant = ButtonVariant.danger,
       color = null;

  const CustomButton.success({
    super.key,
    required this.text,
    this.onPressed,
    this.size = ButtonSize.medium,
    this.icon,
    this.iconRight = false,
    this.isLoading = false,
    this.isDisabled = false,
    this.fullWidth = true,
    this.borderRadius,
  }) : variant = ButtonVariant.success,
       color = null;

  // Size values
  double get _height {
    switch (size) {
      case ButtonSize.small:
        return 38.h;
      case ButtonSize.medium:
        return 48.h;
      case ButtonSize.large:
        return 56.h;
    }
  }

  double get _fontSize {
    switch (size) {
      case ButtonSize.small:
        return 12.sp;
      case ButtonSize.medium:
        return 14.sp;
      case ButtonSize.large:
        return 16.sp;
    }
  }

  double get _iconSize {
    switch (size) {
      case ButtonSize.small:
        return 16.sp;
      case ButtonSize.medium:
        return 18.sp;
      case ButtonSize.large:
        return 20.sp;
    }
  }

  EdgeInsets get _padding {
    switch (size) {
      case ButtonSize.small:
        return EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h);
      case ButtonSize.medium:
        return EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h);
      case ButtonSize.large:
        return EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h);
    }
  }

  double get _radius => borderRadius?.r ?? 12.r;

  // Color values
  Color get _baseColor {
    if (variant == ButtonVariant.danger) return AppColors.error;
    if (variant == ButtonVariant.success) return AppColors.success;
    return color ?? AppColors.primary;
  }

  bool get _enabled => !isDisabled && !isLoading && onPressed != null;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: fullWidth ? double.infinity : null,
      height: _height,
      child: _buildButton(),
    );
  }

  Widget _buildButton() {
    switch (variant) {
      case ButtonVariant.filled:
      case ButtonVariant.danger:
      case ButtonVariant.success:
        return _buildFilledButton();
      case ButtonVariant.soft:
        return _buildSoftButton();
      case ButtonVariant.outline:
        return _buildOutlineButton();
      case ButtonVariant.text:
        return _buildTextButton();
    }
  }

  // ==================== FILLED ====================
  Widget _buildFilledButton() {
    return ElevatedButton(
      onPressed: _enabled ? onPressed : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: _enabled ? _baseColor : AppColors.grey200,
        foregroundColor: AppColors.white,
        elevation: 0,
        padding: _padding,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radius),
        ),
        disabledBackgroundColor: AppColors.grey200,
        disabledForegroundColor: AppColors.grey400,
      ),
      child: _buildContent(_enabled ? AppColors.white : AppColors.grey400),
    );
  }

  // ==================== SOFT ====================
  Widget _buildSoftButton() {
    final Color bgColor = _enabled
        ? _baseColor.withOpacity(0.1)
        : AppColors.grey100;
    final Color fgColor = _enabled ? _baseColor : AppColors.grey400;

    return ElevatedButton(
      onPressed: _enabled ? onPressed : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: fgColor,
        elevation: 0,
        padding: _padding,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radius),
        ),
        disabledBackgroundColor: AppColors.grey100,
        disabledForegroundColor: AppColors.grey400,
      ),
      child: _buildContent(fgColor),
    );
  }

  // ==================== OUTLINE ====================
  Widget _buildOutlineButton() {
    final Color borderColor = _enabled
        ? _baseColor.withOpacity(0.4)
        : AppColors.grey200;
    final Color fgColor = _enabled ? _baseColor : AppColors.grey400;

    return OutlinedButton(
      onPressed: _enabled ? onPressed : null,
      style: OutlinedButton.styleFrom(
        foregroundColor: fgColor,
        padding: _padding,
        side: BorderSide(color: borderColor, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radius),
        ),
        disabledForegroundColor: AppColors.grey400,
      ),
      child: _buildContent(fgColor),
    );
  }

  // ==================== TEXT ====================
  Widget _buildTextButton() {
    final Color fgColor = _enabled ? _baseColor : AppColors.grey400;

    return TextButton(
      onPressed: _enabled ? onPressed : null,
      style: TextButton.styleFrom(
        foregroundColor: fgColor,
        padding: _padding,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radius),
        ),
        disabledForegroundColor: AppColors.grey400,
      ),
      child: _buildContent(fgColor),
    );
  }

  // ==================== CONTENT ====================

  Widget _buildContent(Color contentColor) {
    if (isLoading) {
      return SizedBox(
        width: 20.w,
        height: 20.h,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          valueColor: AlwaysStoppedAnimation<Color>(contentColor),
        ),
      );
    }

    if (icon == null) {
      return Text(
        text,
        style: AppTextStyle.labelLarge.copyWith(
          color: contentColor,
          fontWeight: FontWeight.w600,
          fontSize: _fontSize,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (!iconRight) ...[
          Icon(icon, size: _iconSize, color: contentColor),
          SizedBox(width: 6.w),
        ],
        Flexible(
          child: Text(
            text,
            style: AppTextStyle.labelLarge.copyWith(
              color: contentColor,
              fontWeight: FontWeight.w600,
              fontSize: _fontSize,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (iconRight) ...[
          SizedBox(width: 6.w),
          Icon(icon, size: _iconSize, color: contentColor),
        ],
      ],
    );
  }
}

// ==================== BUTTON GROUP ====================

/// Two buttons side by side — commonly used in dialogs
class ButtonGroup extends StatelessWidget {
  final String primaryText;
  final String secondaryText;
  final VoidCallback? onPrimaryPressed;
  final VoidCallback? onSecondaryPressed;
  final ButtonVariant primaryVariant;
  final ButtonVariant secondaryVariant;
  final Color? primaryColor;
  final bool isLoading;

  const ButtonGroup({
    super.key,
    required this.primaryText,
    required this.secondaryText,
    this.onPrimaryPressed,
    this.onSecondaryPressed,
    this.primaryVariant = ButtonVariant.filled,
    this.secondaryVariant = ButtonVariant.outline,
    this.primaryColor,
    this.isLoading = false,
  });

  /// Delete confirmation preset
  const ButtonGroup.delete({
    super.key,
    this.primaryText = 'Delete',
    this.secondaryText = 'Cancel',
    this.onPrimaryPressed,
    this.onSecondaryPressed,
    this.isLoading = false,
  }) : primaryVariant = ButtonVariant.danger,
       secondaryVariant = ButtonVariant.outline,
       primaryColor = null;

  /// Save/Cancel preset
  const ButtonGroup.save({
    super.key,
    this.primaryText = 'Save',
    this.secondaryText = 'Cancel',
    this.onPrimaryPressed,
    this.onSecondaryPressed,
    this.isLoading = false,
  }) : primaryVariant = ButtonVariant.filled,
       secondaryVariant = ButtonVariant.outline,
       primaryColor = null;

  /// Confirm preset
  const ButtonGroup.confirm({
    super.key,
    this.primaryText = 'Confirm',
    this.secondaryText = 'Cancel',
    this.onPrimaryPressed,
    this.onSecondaryPressed,
    this.isLoading = false,
  }) : primaryVariant = ButtonVariant.success,
       secondaryVariant = ButtonVariant.outline,
       primaryColor = null;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomButton(
            text: secondaryText,
            onPressed: onSecondaryPressed,
            variant: secondaryVariant,
            size: ButtonSize.medium,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: CustomButton(
            text: primaryText,
            onPressed: onPrimaryPressed,
            variant: primaryVariant,
            color: primaryColor,
            isLoading: isLoading,
            size: ButtonSize.medium,
          ),
        ),
      ],
    );
  }
}
