import 'package:flutter/material.dart';

/// Centralized responsive utilities for consistent mobile/tablet/desktop detection
class ResponsiveHelper {
  // Breakpoints
  static const double mobileBreakpoint = 700;
  static const double tabletBreakpoint = 1024;

  /// Check if current screen is mobile (< 700px)
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < mobileBreakpoint;

  /// Check if current screen is tablet (>= 700px and < 1024px)
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= mobileBreakpoint && width < tabletBreakpoint;
  }

  /// Check if current screen is desktop (>= 1024px)
  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= tabletBreakpoint;

  /// Get responsive font size based on screen type
  static double getResponsiveFontSize(
    BuildContext context, {
    required double mobile,
    required double desktop,
    double? tablet,
  }) {
    if (isMobile(context)) return mobile;
    if (isTablet(context)) return tablet ?? desktop;
    return desktop;
  }

  /// Get responsive padding based on screen type
  static EdgeInsets getResponsivePadding(BuildContext context) {
    if (isMobile(context)) return const EdgeInsets.all(16);
    if (isTablet(context)) return const EdgeInsets.all(24);
    return const EdgeInsets.all(32);
  }

  /// Get responsive horizontal padding
  static EdgeInsets getResponsiveHorizontalPadding(BuildContext context) {
    if (isMobile(context)) return const EdgeInsets.symmetric(horizontal: 16);
    if (isTablet(context)) return const EdgeInsets.symmetric(horizontal: 24);
    return const EdgeInsets.symmetric(horizontal: 32);
  }

  /// Get responsive vertical padding
  static EdgeInsets getResponsiveVerticalPadding(BuildContext context) {
    if (isMobile(context)) return const EdgeInsets.symmetric(vertical: 16);
    if (isTablet(context)) return const EdgeInsets.symmetric(vertical: 24);
    return const EdgeInsets.symmetric(vertical: 32);
  }

  /// Get grid column count based on screen size
  static int getGridColumns(
    BuildContext context, {
    int mobile = 1,
    int tablet = 2,
    int desktop = 4,
  }) {
    if (isMobile(context)) return mobile;
    if (isTablet(context)) return tablet;
    return desktop;
  }

  /// Get responsive spacing
  static double getResponsiveSpacing(BuildContext context) {
    if (isMobile(context)) return 12;
    if (isTablet(context)) return 16;
    return 20;
  }

  /// Get responsive icon size
  static double getResponsiveIconSize(
    BuildContext context, {
    double mobile = 20,
    double desktop = 24,
  }) {
    return isMobile(context) ? mobile : desktop;
  }

  /// Get responsive button height
  static double getResponsiveButtonHeight(BuildContext context) {
    return isMobile(context) ? 48 : 56;
  }

  /// Get responsive container width with max constraint
  static double getResponsiveContainerWidth(
    BuildContext context, {
    double? maxWidth,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (maxWidth != null && screenWidth > maxWidth) {
      return maxWidth;
    }
    return screenWidth;
  }
}
