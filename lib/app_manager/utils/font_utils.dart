import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Font utility class for consistent font usage across the app
class FontUtils {
  // Font family constant
  static const String fontFamily = 'Inter';

  /// Get responsive font size based on screen width
  static double getResponsiveFontSize(double baseSize) {
    final screenWidth = ScreenUtil().screenWidth;

    if (screenWidth <= 400) {
      // Small phones
      return baseSize.sp;
    } else if (screenWidth <= 600) {
      // Large phones / small tablets
      return (baseSize + 1).sp;
    } else if (screenWidth <= 900) {
      // Mid-size tablets
      return (baseSize + 2).sp;
    } else {
      // Large tablets or desktops
      return (baseSize + 2.5).sp;
    }
  }

  /// Create text style with Inter font family
  static TextStyle createTextStyle({
    required double fontSize,
    required Color color,
    FontWeight fontWeight = FontWeight.normal,
    double? letterSpacing,
    double? lineHeight,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: getResponsiveFontSize(fontSize),
      color: color,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: lineHeight,
      decoration: decoration,
    );
  }

  /// Predefined text styles for common use cases
  static final Styles styles = Styles();
}

/// Predefined text styles for common use cases
class Styles {
  // Headings
  static TextStyle h1(Color color) => FontUtils.createTextStyle(
    fontSize: 32,
    color: color,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
  );

  static TextStyle h2(Color color) => FontUtils.createTextStyle(
    fontSize: 28,
    color: color,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.25,
  );

  static TextStyle h3(Color color) => FontUtils.createTextStyle(
    fontSize: 24,
    color: color,
    fontWeight: FontWeight.w600,
  );

  static TextStyle h4(Color color) => FontUtils.createTextStyle(
    fontSize: 20,
    color: color,
    fontWeight: FontWeight.w600,
  );

  static TextStyle h5(Color color) => FontUtils.createTextStyle(
    fontSize: 18,
    color: color,
    fontWeight: FontWeight.w600,
  );

  static TextStyle h6(Color color) => FontUtils.createTextStyle(
    fontSize: 16,
    color: color,
    fontWeight: FontWeight.w600,
  );

  // Body text
  static TextStyle bodyLarge(Color color) => FontUtils.createTextStyle(
    fontSize: 16,
    color: color,
    fontWeight: FontWeight.normal,
    lineHeight: 1.5,
  );

  static TextStyle bodyMedium(Color color) => FontUtils.createTextStyle(
    fontSize: 14,
    color: color,
    fontWeight: FontWeight.normal,
    lineHeight: 1.4,
  );

  static TextStyle bodySmall(Color color) => FontUtils.createTextStyle(
    fontSize: 12,
    color: color,
    fontWeight: FontWeight.normal,
    lineHeight: 1.3,
  );

  // Caption and labels
  static TextStyle caption(Color color) => FontUtils.createTextStyle(
    fontSize: 11,
    color: color,
    fontWeight: FontWeight.normal,
    lineHeight: 1.2,
  );

  static TextStyle labelLarge(Color color) => FontUtils.createTextStyle(
    fontSize: 14,
    color: color,
    fontWeight: FontWeight.w500,
  );

  static TextStyle labelMedium(Color color) => FontUtils.createTextStyle(
    fontSize: 12,
    color: color,
    fontWeight: FontWeight.w500,
  );

  static TextStyle labelSmall(Color color) => FontUtils.createTextStyle(
    fontSize: 10,
    color: color,
    fontWeight: FontWeight.w500,
  );

  // Button text
  static TextStyle buttonLarge(Color color) => FontUtils.createTextStyle(
    fontSize: 16,
    color: color,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
  );

  static TextStyle buttonMedium(Color color) => FontUtils.createTextStyle(
    fontSize: 14,
    color: color,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.25,
  );

  static TextStyle buttonSmall(Color color) => FontUtils.createTextStyle(
    fontSize: 12,
    color: color,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.25,
  );

  // Special text styles
  static TextStyle overline(Color color) => FontUtils.createTextStyle(
    fontSize: 10,
    color: color,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.5,
  );

  static TextStyle subtitle1(Color color) => FontUtils.createTextStyle(
    fontSize: 16,
    color: color,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.15,
  );

  static TextStyle subtitle2(Color color) => FontUtils.createTextStyle(
    fontSize: 14,
    color: color,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
  );
}

/// Font weights for easy access
class Weights {
  static const FontWeight thin = FontWeight.w100;
  static const FontWeight extraLight = FontWeight.w200;
  static const FontWeight light = FontWeight.w300;
  static const FontWeight normal = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight extraBold = FontWeight.w800;
  static const FontWeight black = FontWeight.w900;
}
