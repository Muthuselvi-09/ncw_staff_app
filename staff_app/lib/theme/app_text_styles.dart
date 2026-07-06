import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Material 3 aligned type scale. Headings use a slightly tighter
/// letter-spacing for a "business app" feel rather than a marketing feel.
class AppTextStyles {
  AppTextStyles._();

  static const String fontFamily = 'Inter';

  static TextStyle _base({
    required double size,
    required FontWeight weight,
    double? letterSpacing,
    Color? color,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: weight,
      letterSpacing: letterSpacing,
      color: color,
      height: 1.3,
    );
  }

  static TextStyle headlineLarge({Color? color}) =>
      _base(size: 28, weight: FontWeight.w700, letterSpacing: -0.5, color: color);

  static TextStyle headlineMedium({Color? color}) =>
      _base(size: 22, weight: FontWeight.w700, letterSpacing: -0.3, color: color);

  static TextStyle titleLarge({Color? color}) =>
      _base(size: 18, weight: FontWeight.w600, color: color);

  static TextStyle titleMedium({Color? color}) =>
      _base(size: 16, weight: FontWeight.w600, color: color);

  static TextStyle bodyLarge({Color? color}) =>
      _base(size: 15, weight: FontWeight.w400, color: color);

  static TextStyle bodyMedium({Color? color}) =>
      _base(size: 13.5, weight: FontWeight.w400, color: color);

  static TextStyle labelLarge({Color? color}) =>
      _base(size: 14, weight: FontWeight.w600, color: color);

  static TextStyle labelSmall({Color? color}) =>
      _base(size: 11.5, weight: FontWeight.w500, color: color ?? AppColors.textSecondaryLight);

  static TextStyle caption({Color? color}) =>
      _base(size: 11, weight: FontWeight.w400, color: color ?? AppColors.textSecondaryLight);
}
