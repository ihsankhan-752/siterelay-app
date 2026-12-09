import 'package:flutter/material.dart';

/// Official SiteRelay "Obsidian Telemetry" color tokens aligned with
/// `design_system.md` and the Google Stitch screen specifications.
abstract final class AppColors {
  // Brand & Primary Actions
  static const Color primary = Color(0xFFC0C1FF);
  static const Color onPrimary = Color(0xFF1000A9);
  static const Color primaryContainer = Color(0xFF8083FF);
  static const Color onPrimaryContainer = Color(0xFF0D0096);
  static const Color primaryFixed = Color(0xFFE1E0FF);
  static const Color primaryFixedDim = Color(0xFFC0C1FF);
  static const Color onPrimaryFixedVariant = Color(0xFF2F2EBE);

  // Design System Brand Tokens
  static const Color brandPrimary = Color(0xFF6366F1);
  static const Color brandPrimaryHover = Color(0xFF7275FF);
  static const Color brandOnPrimary = Color(0xFF000000);

  // Secondary & Accent
  static const Color secondary = Color(0xFFBDC2FF);
  static const Color onSecondary = Color(0xFF131E8C);
  static const Color secondaryContainer = Color(0xFF2F3AA3);
  static const Color onSecondaryContainer = Color(0xFFA8AFFF);
  static const Color secondaryFixed = Color(0xFFE0E0FF);

  static const Color tertiary = Color(0xFF4AE176);
  static const Color accent = Color(0xFF4AE176);
  static const Color onTertiary = Color(0xFF003915);
  static const Color tertiaryContainer = Color(0xFF00A74B);
  static const Color onTertiaryContainer = Color(0xFF003111);
  static const Color tertiaryFixedDim = Color(0xFF4AE176);

  // Surfaces & Backgrounds (Obsidian Dark Hierarchy)
  static const Color neutral = Color(0xFF0F131D);
  static const Color background = Color(0xFF0F131D);
  static const Color surface = Color(0xFF0F131D);
  static const Color surfaceDim = Color(0xFF0F131D);
  static const Color surfaceSlate = Color(0xFF1E293B);
  static const Color backgroundSlate = Color(0xFF0F172A);
  static const Color surfaceContainerSlate = Color(0xFF334155);

  static const Color surfaceContainerLowest = Color(0xFF0A0E18);
  static const Color surfaceContainerLow = Color(0xFF171B26);
  static const Color surfaceContainer = Color(0xFF1C1F2A);
  static const Color surfaceContainerHigh = Color(0xFF262A35);
  static const Color surfaceContainerHighest = Color(0xFF313540);
  static const Color surfaceBright = Color(0xFF353944);

  // Text & Iconography
  static const Color onSurface = Color(0xFFDFE2F1);
  static const Color onSurfaceVariant = Color(0xFFC7C4D7);
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF64748B);
  static const Color outline = Color(0xFF908FA0);
  static const Color outlineVariant = Color(0xFF464554);

  // Borders
  static const Color border = Color(0xFF334155);
  static const Color borderSubtle = Color(0xFF1E293B);

  // Semantic Status
  static const Color error = Color(0xFFEF4444);
  static const Color errorSoft = Color(0xFFFFB4AB);
  static const Color onError = Color(0xFF690005);
  static const Color errorContainer = Color(0xFF93000A);
  static const Color onErrorContainer = Color(0xFFFFDAD6);
  static const Color warning = Color(0xFFF59E0B);
  static const Color success = Color(0xFF10B981);

  // Utility
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Colors.transparent;

  // Onboarding Avatar Accent Swatches
  static const Color avatarIndigoDark = Color(0xFF3B3F5C);
  static const Color avatarIndigoMid = Color(0xFF5B5FC7);
  static const Color avatarIndigoDeep = Color(0xFF4749B3);

  // Brand Provider Colors (Google Mark)
  static const Color googleBlue = Color(0xFF4285F4);
  static const Color googleGreen = Color(0xFF34A853);
  static const Color googleYellow = Color(0xFFFBBC05);
  static const Color googleRed = Color(0xFFEA4335);
}
