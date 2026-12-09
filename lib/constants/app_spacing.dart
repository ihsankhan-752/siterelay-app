import 'package:flutter/material.dart';

/// Spacing, border radius, and motion tokens from `design_system.md`
/// and the Stitch HTML mobile grid.
abstract final class AppSpacing {
  // Base 8px Grid & Mobile Layout Tokens
  static const double unit = 8;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;

  static const double screenMargin = 16;
  static const double screenMarginWide = 24;
  static const double gutter = 12;

  // Border Radius Tokens
  static const double radiusSm = 2;
  static const double radiusDefault = 4;
  static const double radiusMd = 6;
  static const double radiusLg = 8;
  static const double radiusXl = 12;
  static const double radiusXxl = 16;
  static const double radiusCard = 18;
  static const double radiusFull = 9999;

  // Component Heights
  static const double buttonHeight = 52;
  static const double secondaryButtonHeight = 48;
  static const double inputHeight = 48;

  // Motion Durations
  static const Duration motionFast = Duration(milliseconds: 150);
  static const Duration motionStandard = Duration(milliseconds: 250);
  static const Curve curveFast = Curves.easeOut;
  static const Curve curveStandard = Curves.easeInOut;
}
