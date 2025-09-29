import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../app_manager/common/my_text_theme.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../core/value/dimension.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double? height;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    this.icon,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 56.h,
      child: isOutlined
          ? OutlinedButton(
              onPressed: isLoading ? null : onPressed,
              style: OutlinedButton.styleFrom(
                foregroundColor: textColor ?? AppColor.primaryColor,
                side: BorderSide(
                  color: backgroundColor ?? AppColor.primaryColor,
                  width: 2,
                ),
                shape: RoundedRectangleBorder(borderRadius: AppRadius.all(12)),
                padding: AppPaddings.symmetric(h: 24, v: 16),
              ),
              child: _buildButtonContent(),
            )
          : ElevatedButton(
              onPressed: isLoading ? null : onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: backgroundColor ?? AppColor.primaryColor,
                foregroundColor: textColor ?? Colors.white,
                disabledBackgroundColor: AppColor.disabledColor,
                disabledForegroundColor: Colors.white70,
                elevation: 2,
                shadowColor: AppColor.shadowColor,
                shape: RoundedRectangleBorder(borderRadius: AppRadius.all(12)),
                padding: AppPaddings.symmetric(h: 24, v: 16),
              ),
              child: _buildButtonContent(),
            ),
    );
  }

  Widget _buildButtonContent() {
    if (isLoading) {
      return SizedBox(
        width: 20.w,
        height: 20.w,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            isOutlined ? (textColor ?? AppColor.primaryColor) : Colors.white,
          ),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20.w),
          Spacing.w(8),
          Text(
            text,
            style: MyTextTheme.mediumBCB.copyWith(
              color: isOutlined
                  ? (textColor ?? AppColor.primaryColor)
                  : (textColor ?? Colors.white),
            ),
          ),
        ],
      );
    }

    return Text(
      text,
      style: MyTextTheme.mediumBCB.copyWith(
        color: isOutlined
            ? (textColor ?? AppColor.primaryColor)
            : (textColor ?? Colors.white),
      ),
    );
  }
}
