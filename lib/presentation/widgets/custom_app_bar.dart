// lib/presentation/widgets/custom_app_bar.dart

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_text_style.dart';

enum AppBarStyle {
  /// White background, dark text — default clean look
  light,

  /// Primary green background, white text
  primary,

  /// Transparent background, for overlay on content
  transparent,
}

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? subtitle;
  final List<Widget>? actions;
  final Widget? leading;
  final bool showBackButton;
  final AppBarStyle style;
  final VoidCallback? onBackPressed;
  final bool centerTitle;
  final double? toolbarHeight;
  final Widget? bottom;

  const CustomAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.actions,
    this.leading,
    this.showBackButton = false,
    this.style = AppBarStyle.light,
    this.onBackPressed,
    this.centerTitle = false,
    this.toolbarHeight,
    this.bottom,
  });

  Color get _backgroundColor {
    switch (style) {
      case AppBarStyle.light:
        return AppColors.white;
      case AppBarStyle.primary:
        return AppColors.primary;
      case AppBarStyle.transparent:
        return Colors.transparent;
    }
  }

  Color get _foregroundColor {
    switch (style) {
      case AppBarStyle.light:
        return AppColors.textPrimary;
      case AppBarStyle.primary:
      case AppBarStyle.transparent:
        return AppColors.white;
    }
  }

  Color get _subtitleColor {
    switch (style) {
      case AppBarStyle.light:
        return AppColors.grey500;
      case AppBarStyle.primary:
      case AppBarStyle.transparent:
        return AppColors.white.withOpacity(0.7);
    }
  }

  Color get _iconBgColor {
    switch (style) {
      case AppBarStyle.light:
        return AppColors.grey50;
      case AppBarStyle.primary:
      case AppBarStyle.transparent:
        return AppColors.white.withOpacity(0.15);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double height = toolbarHeight ?? (subtitle != null ? 70.h : 60.h);

    return Container(
      decoration: BoxDecoration(
        color: _backgroundColor,
        border: style == AppBarStyle.light
            ? Border(bottom: BorderSide(color: AppColors.grey100, width: 1))
            : null,
        boxShadow: style == AppBarStyle.primary
            ? [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.15),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        toolbarHeight: height,
        centerTitle: centerTitle,
        leadingWidth: showBackButton ? 56.w : null,

        // Back Button / Leading
        leading: showBackButton ? _buildBackButton(context) : leading,

        // Title
        title: Column(
          crossAxisAlignment: centerTitle
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: AppTextStyle.titleLarge.copyWith(
                fontSize: subtitle != null ? 18.sp : 20.sp,
                fontWeight: FontWeight.w700,
                color: _foregroundColor,
              ),
            ),
            if (subtitle != null) ...[
              SizedBox(height: 2.h),
              Text(
                subtitle!,
                style: AppTextStyle.bodySmall.copyWith(
                  color: _subtitleColor,
                  fontSize: 12.sp,
                ),
              ),
            ],
          ],
        ),

        // Actions
        actions: actions != null ? [...actions!, SizedBox(width: 8.w)] : null,
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 16.w, top: 8.h, bottom: 8.h),
      child: GestureDetector(
        onTap: onBackPressed ?? () => Navigator.of(context).pop(),
        child: Container(
          width: 38.w,
          height: 38.h,
          decoration: BoxDecoration(
            color: _iconBgColor,
            borderRadius: BorderRadius.circular(10.r),
            border: style == AppBarStyle.light
                ? Border.all(color: AppColors.grey200, width: 1)
                : null,
          ),
          child: Icon(
            Icons.arrow_back_rounded,
            size: 20.sp,
            color: _foregroundColor,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize {
    final double height = toolbarHeight ?? (subtitle != null ? 70.h : 60.h);
    return Size.fromHeight(height);
  }
}

/// Icon button for app bar actions
class AppBarIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final AppBarStyle style;
  final int badgeCount;

  const AppBarIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.style = AppBarStyle.light,
    this.badgeCount = 0,
  });

  Color get _bgColor {
    switch (style) {
      case AppBarStyle.light:
        return AppColors.grey50;
      case AppBarStyle.primary:
      case AppBarStyle.transparent:
        return AppColors.white.withOpacity(0.15);
    }
  }

  Color get _iconColor {
    switch (style) {
      case AppBarStyle.light:
        return AppColors.grey700;
      case AppBarStyle.primary:
      case AppBarStyle.transparent:
        return AppColors.white;
    }
  }

  Color get _borderColor {
    switch (style) {
      case AppBarStyle.light:
        return AppColors.grey200;
      case AppBarStyle.primary:
      case AppBarStyle.transparent:
        return AppColors.white.withOpacity(0.2);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38.w,
        height: 38.h,
        margin: EdgeInsets.only(right: 8.w),
        decoration: BoxDecoration(
          color: _bgColor,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: _borderColor, width: 1),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Center(
              child: Icon(icon, size: 20.sp, color: _iconColor),
            ),
            if (badgeCount > 0)
              Positioned(
                right: -2.w,
                top: -2.h,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                  decoration: BoxDecoration(
                    color: AppColors.error,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: AppColors.white, width: 1.5),
                  ),
                  constraints: BoxConstraints(minWidth: 16.w),
                  child: Center(
                    child: Text(
                      badgeCount > 99 ? '99+' : '$badgeCount',
                      style: AppTextStyle.caption.copyWith(
                        color: AppColors.white,
                        fontSize: 8.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Text button for app bar actions
class AppBarTextButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final AppBarStyle style;
  final Color? color;

  const AppBarTextButton({
    super.key,
    required this.text,
    required this.onTap,
    this.style = AppBarStyle.light,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(right: 8.w),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: (color ?? AppColors.primary).withOpacity(0.1),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Text(
          text,
          style: AppTextStyle.labelMedium.copyWith(
            color: color ?? AppColors.primary,
            fontWeight: FontWeight.w600,
            fontSize: 12.sp,
          ),
        ),
      ),
    );
  }
}
