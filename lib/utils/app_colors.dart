// lib/utils/app_colors.dart

import 'package:flutter/material.dart';

/// App Color Palette
/// Primary Color: Green - Representing freshness, food, and health
class AppColors {
  // Prevent instantiation
  AppColors._();

  // ==================== PRIMARY COLORS ====================

  /// Main brand color - Fresh Green
  static const Color primary = Color(0xFF2ECC71);
  static const Color primaryLight = Color(0xFF58D68D);
  static const Color primaryDark = Color(0xFF27AE60);
  static const Color primarySoft = Color(0xFFE8F8F5);

  // Primary color shades
  static const Color primary50 = Color(0xFFE8F8F5);
  static const Color primary100 = Color(0xFFD5F4E6);
  static const Color primary200 = Color(0xFFA9E9CD);
  static const Color primary300 = Color(0xFF7DDFB4);
  static const Color primary400 = Color(0xFF52D49B);
  static const Color primary500 = Color(0xFF2ECC71); // Main primary
  static const Color primary600 = Color(0xFF27AE60);
  static const Color primary700 = Color(0xFF1E8449);
  static const Color primary800 = Color(0xFF186A3B);
  static const Color primary900 = Color(0xFF0F4C2C);

  // ==================== SECONDARY COLORS ====================

  /// Secondary color - Warm Orange (for food/appetite appeal)
  static const Color secondary = Color(0xFFF39C12);
  static const Color secondaryLight = Color(0xFFF5B041);
  static const Color secondaryDark = Color(0xFFD68910);
  static const Color secondarySoft = Color(0xFFFEF5E7);

  // ==================== ACCENT COLORS ====================

  /// Accent color - Fresh Blue (trust and reliability)
  static const Color accent = Color(0xFF3498DB);
  static const Color accentLight = Color(0xFF5DADE2);
  static const Color accentDark = Color(0xFF2874A6);
  static const Color accentSoft = Color(0xFFEBF5FB);

  // ==================== NEUTRAL COLORS ====================

  /// Dark Navy (premium app bar / header backgrounds)
  static const Color darkNavy = Color(0xFF1B2838);

  /// Dark colors
  static const Color dark = Color(0xFF1C1C1E);
  static const Color dark700 = Color(0xFF2C2C2E);
  static const Color dark600 = Color(0xFF3A3A3C);
  static const Color dark500 = Color(0xFF48484A);

  /// Grey colors
  static const Color grey = Color(0xFF8E8E93);
  static const Color greyLight = Color(0xFFC7C7CC);
  static const Color greyDark = Color(0xFF636366);
  static const Color grey50 = Color(0xFFF2F2F7);
  static const Color grey100 = Color(0xFFE5E5EA);
  static const Color grey200 = Color(0xFFD1D1D6);
  static const Color grey300 = Color(0xFFC7C7CC);
  static const Color grey400 = Color(0xFFAEAEB2);
  static const Color grey500 = Color(0xFF8E8E93);
  static const Color grey600 = Color(0xFF636366);
  static const Color grey700 = Color(0xFF48484A);
  static const Color grey800 = Color(0xFF3A3A3C);
  static const Color grey900 = Color(0xFF2C2C2E);

  /// White and light colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFFAFAFA);
  static const Color lightBackground = Color(0xFFF8F9FA);

  // ==================== STATUS COLORS ====================

  /// Success color
  static const Color success = Color(0xFF27AE60);
  static const Color successLight = Color(0xFF52C67A);
  static const Color successDark = Color(0xFF1E8449);
  static const Color successSoft = Color(0xFFD5F4E6);

  /// Warning color
  static const Color warning = Color(0xFFF39C12);
  static const Color warningLight = Color(0xFFF5B041);
  static const Color warningDark = Color(0xFFD68910);
  static const Color warningSoft = Color(0xFFFEF5E7);

  /// Error/Danger color
  static const Color error = Color(0xFFE74C3C);
  static const Color errorLight = Color(0xFFEC7063);
  static const Color errorDark = Color(0xFFC0392B);
  static const Color errorSoft = Color(0xFFFDEDEC);

  /// Info color
  static const Color info = Color(0xFF3498DB);
  static const Color infoLight = Color(0xFF5DADE2);
  static const Color infoDark = Color(0xFF2874A6);
  static const Color infoSoft = Color(0xFFEBF5FB);

  // ==================== ORDER STATUS COLORS ====================

  /// Pending
  static const Color pending = Color(0xFFF39C12);
  static const Color pendingLight = Color(0xFFFEF5E7);

  /// Confirmed
  static const Color confirmed = Color(0xFF3498DB);
  static const Color confirmedLight = Color(0xFFEBF5FB);

  /// Preparing
  static const Color preparing = Color(0xFF9B59B6);
  static const Color preparingLight = Color(0xFFF4ECF7);

  /// Out for Delivery
  static const Color outForDelivery = Color(0xFF5DADE2);
  static const Color outForDeliveryLight = Color(0xFFD6EAF8);

  /// Delivered
  static const Color delivered = Color(0xFF27AE60);
  static const Color deliveredLight = Color(0xFFD5F4E6);

  /// Cancelled
  static const Color cancelled = Color(0xFFE74C3C);
  static const Color cancelledLight = Color(0xFFFDEDEC);

  /// Returned
  static const Color returned = Color(0xFF95A5A6);
  static const Color returnedLight = Color(0xFFECF0F1);

  // ==================== PAYMENT STATUS COLORS ====================

  /// Paid
  static const Color paid = Color(0xFF27AE60);
  static const Color paidLight = Color(0xFFD5F4E6);

  /// Pending Payment
  static const Color paymentPending = Color(0xFFF39C12);
  static const Color paymentPendingLight = Color(0xFFFEF5E7);

  /// Failed Payment
  static const Color paymentFailed = Color(0xFFE74C3C);
  static const Color paymentFailedLight = Color(0xFFFDEDEC);

  // ==================== CATEGORY COLORS ====================

  /// Breakfast
  static const Color breakfast = Color(0xFFF39C12);
  static const Color breakfastLight = Color(0xFFFEF5E7);

  /// Lunch
  static const Color lunch = Color(0xFFE74C3C);
  static const Color lunchLight = Color(0xFFFDEDEC);

  /// Dinner
  static const Color dinner = Color(0xFF9B59B6);
  static const Color dinnerLight = Color(0xFFF4ECF7);

  /// Snacks
  static const Color snacks = Color(0xFF3498DB);
  static const Color snacksLight = Color(0xFFEBF5FB);

  // ==================== UI ELEMENT COLORS ====================

  /// Shadows
  static const Color shadow = Color(0x1A000000);
  static const Color shadowLight = Color(0x0D000000);
  static const Color shadowDark = Color(0x33000000);

  /// Borders
  static const Color border = Color(0xFFE5E5EA);
  static const Color borderLight = Color(0xFFF2F2F7);
  static const Color borderDark = Color(0xFFD1D1D6);

  /// Dividers
  static const Color divider = Color(0xFFE5E5EA);

  /// Overlays
  static const Color overlay = Color(0x80000000);
  static const Color overlayLight = Color(0x40000000);
  static const Color overlayDark = Color(0xB3000000);

  /// Shimmer (for loading skeletons)
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);

  // ==================== TEXT COLORS ====================

  /// Primary text color
  static const Color textPrimary = Color(0xFF1C1C1E);
  static const Color textSecondary = Color(0xFF48484A);
  static const Color textTertiary = Color(0xFF8E8E93);
  static const Color textDisabled = Color(0xFFC7C7CC);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color textOnLight = Color(0xFF1C1C1E);

  // ==================== BACKGROUND COLORS ====================

  static const Color background = Color(0xFFFFFFFF);
  static const Color backgroundSecondary = Color(0xFFF8F9FA);
  static const Color backgroundTertiary = Color(0xFFF2F2F7);
  static const Color backgroundDark = Color(0xFF1C1C1E);

  // ==================== CARD COLORS ====================

  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color cardBackgroundElevated = Color(0xFFFFFFFF);
  static const Color cardBorder = Color(0xFFE5E5EA);

  // ==================== BOTTOM NAV COLORS ====================

  static const Color bottomNavBackground = Color(0xFFFFFFFF);
  static const Color bottomNavSelected = primary;
  static const Color bottomNavUnselected = Color(0xFF8E8E93);
  static const Color bottomNavIndicator = primary;

  // ==================== MATERIAL DESIGN COLORS ====================

  // Surface and background colors
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF5F5F5);
  static const Color backgroundVariant = Color(0xFFFAFAFA);

  // On colors (text and icons)
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color onBackground = Color(0xFF000000);
  static const Color onSurface = Color(0xFF000000);
  static const Color onSurfaceVariant = Color(0xFF49454F);

  // Status colors
  static const Color errorContainer = Color(0xFFFFCDD2);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFD1E8FF);

  // ==================== GRADIENTS ====================

  /// Primary gradient
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryDark],
  );

  /// Success gradient
  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [success, successDark],
  );

  /// Warning gradient
  static const LinearGradient warningGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [warning, warningDark],
  );

  /// Error gradient
  static const LinearGradient errorGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [error, errorDark],
  );

  /// Light gradient (for backgrounds)
  static const LinearGradient lightGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFFFFF), Color(0xFFF8F9FA)],
  );

  /// Shimmer gradient
  static const LinearGradient shimmerGradient = LinearGradient(
    begin: Alignment(-1.0, 0.0),
    end: Alignment(1.0, 0.0),
    colors: [shimmerBase, shimmerHighlight, shimmerBase],
    stops: [0.0, 0.5, 1.0],
  );

  // ==================== HELPER METHODS ====================

  /// Get status color by status name
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return pending;
      case 'confirmed':
        return confirmed;
      case 'preparing':
        return preparing;
      case 'out_for_delivery':
      case 'out for delivery':
        return outForDelivery;
      case 'delivered':
        return delivered;
      case 'cancelled':
        return cancelled;
      case 'returned':
        return returned;
      default:
        return grey;
    }
  }

  /// Get status background color
  static Color getStatusBackgroundColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return pendingLight;
      case 'confirmed':
        return confirmedLight;
      case 'preparing':
        return preparingLight;
      case 'out_for_delivery':
      case 'out for delivery':
        return outForDeliveryLight;
      case 'delivered':
        return deliveredLight;
      case 'cancelled':
        return cancelledLight;
      case 'returned':
        return returnedLight;
      default:
        return grey100;
    }
  }

  /// Get category color
  static Color getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'breakfast':
        return breakfast;
      case 'lunch':
        return lunch;
      case 'dinner':
        return dinner;
      case 'snacks':
        return snacks;
      default:
        return grey;
    }
  }

  /// Get category background color
  static Color getCategoryBackgroundColor(String category) {
    switch (category.toLowerCase()) {
      case 'breakfast':
        return breakfastLight;
      case 'lunch':
        return lunchLight;
      case 'dinner':
        return dinnerLight;
      case 'snacks':
        return snacksLight;
      default:
        return grey100;
    }
  }

  /// Get payment status color
  static Color getPaymentStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'paid':
      case 'completed':
        return paid;
      case 'pending':
        return paymentPending;
      case 'failed':
        return paymentFailed;
      default:
        return grey;
    }
  }

  /// Get payment status background color
  static Color getPaymentStatusBackgroundColor(String status) {
    switch (status.toLowerCase()) {
      case 'paid':
      case 'completed':
        return paidLight;
      case 'pending':
        return paymentPendingLight;
      case 'failed':
        return paymentFailedLight;
      default:
        return grey100;
    }
  }

  /// Get color with opacity
  static Color withOpacity(Color color, double opacity) {
    return color.withOpacity(opacity);
  }

  /// Lighten a color
  static Color lighten(Color color, [double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final lightness = (hsl.lightness + amount).clamp(0.0, 1.0);
    return hsl.withLightness(lightness).toColor();
  }

  /// Darken a color
  static Color darken(Color color, [double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final lightness = (hsl.lightness - amount).clamp(0.0, 1.0);
    return hsl.withLightness(lightness).toColor();
  }
}
