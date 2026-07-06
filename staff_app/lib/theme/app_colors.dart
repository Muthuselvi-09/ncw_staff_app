import 'package:flutter/material.dart';

/// Centralized color tokens. Never hardcode a color in a widget —
/// pull it from here (or from Theme.of(context) once ThemeData is built).
class AppColors {
  AppColors._();

  // Brand
  static const Color primary = Color(0xFF2A4B8D); // deep business blue
  static const Color primaryLight = Color(0xFF4C6FB5);
  static const Color primaryDark = Color(0xFF1B3363);
  static const Color secondary = Color(0xFF0EA5A4); // teal
  static const Color accent = Color(0xFFF97316); // orange CTA (Add / FAB)

  // Status
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFDC2626);
  static const Color info = Color(0xFF2563EB);

  // Status chips (business states)
  static const Color statusActive = Color(0xFF16A34A);
  static const Color statusDraft = Color(0xFF64748B);
  static const Color statusCancelled = Color(0xFFDC2626);
  static const Color statusPending = Color(0xFFF59E0B);

  // Light theme neutrals
  static const Color backgroundLight = Color(0xFFF5F7FA);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE4E8EE);
  static const Color textPrimaryLight = Color(0xFF1A2233);
  static const Color textSecondaryLight = Color(0xFF6B7385);

  // Dark theme neutrals
  static const Color backgroundDark = Color(0xFF0F1420);
  static const Color surfaceDark = Color(0xFF1A2130);
  static const Color borderDark = Color(0xFF2B3448);
  static const Color textPrimaryDark = Color(0xFFEDEFF5);
  static const Color textSecondaryDark = Color(0xFF9AA3B5);

  // Chip fills
  static const Color yesChip = Color(0xFF16A34A);
  static const Color noChip = Color(0xFFDC2626);

  // Theme Compatibility Aliases
  static const Color background = backgroundLight;
  static const Color surface = surfaceLight;
  static const Color border = borderLight;
  static const Color textPrimary = textPrimaryLight;
  static const Color textSecondary = textSecondaryLight;
  static const Color textMuted = Color(0xFF9AA3B5);
  static const Color danger = error;
}
