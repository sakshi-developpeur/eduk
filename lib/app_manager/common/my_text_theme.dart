





import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import '../utils/app_color.dart';
import '../utils/font_utils.dart';

double fontSizeResponsive(double baseSize) {
  return FontUtils.getResponsiveFontSize(baseSize);
}




class MyTextTheme {
  // Font family constant
  static const String fontFamily = 'Inter';

  // Shortcut creator for bold text
  static TextStyle bold(double size, Color color) => FontUtils.createTextStyle(
    fontSize: size,
    color: color,
    fontWeight: FontWeight.w600,
  );

  // Shortcut creator for normal text
  static TextStyle normal(double size, Color color) => FontUtils.createTextStyle(
    fontSize: size,
    color: color,
    fontWeight: FontWeight.normal,
  );

  // Shortcut creator for light text
  static TextStyle light(double size, Color color) => FontUtils.createTextStyle(
    fontSize: size,
    color: color,
    fontWeight: FontWeight.w300,
  );

  // Shortcut creator for medium text
  static TextStyle medium(double size, Color color) => FontUtils.createTextStyle(
    fontSize: size,
    color: color,
    fontWeight: FontWeight.w500,
  );

  // Shortcut creator for semi-bold text
  static TextStyle semiBold(double size, Color color) => FontUtils.createTextStyle(
    fontSize: size,
    color: color,
    fontWeight: FontWeight.w600,
  );

  // Shortcut creator for extra bold text
  static TextStyle extraBold(double size, Color color) => FontUtils.createTextStyle(
    fontSize: size,
    color: color,
    fontWeight: FontWeight.w800,
  );

  // textSecondary Bold
  static final extraLargeWCB = bold(27, AppColor.textSecondary);
  static final veryLargeWCB = bold(22, AppColor.textSecondary);
  static final largeWCB = bold(16, AppColor.textSecondary);
  static final mediumWCB = bold(14, AppColor.textSecondary);
  static final smallWCB = bold(12, AppColor.textSecondary);

  // textSecondary Normal
  static final veryLargeWCN = normal(22, AppColor.textSecondary);
  static final largeWCN = normal(16, AppColor.textSecondary);
  static final mediumWCN = normal(14, AppColor.textSecondary);
  static final smallWCN = normal(12, AppColor.textSecondary);

  // textSecondary Bold
  static final extraLargeBCB = bold(27, AppColor.textSecondary);
  static final veryLargeBCB = bold(22, AppColor.textSecondary);
  static final veryLarge20 = bold(20, AppColor.textSecondary);
  static final largeBCB = bold(16, AppColor.textSecondary);
  static final mediumBCB = bold(14, AppColor.textSecondary);
  static final smallBCB = bold(12, AppColor.textSecondary);

  // textSecondary Normal
  static final largeBCN = normal(16, AppColor.textSecondary);
  static final mediumBCN = normal(14, AppColor.textSecondary);
  static final smallBCN = normal(12, AppColor.textSecondary);


}



