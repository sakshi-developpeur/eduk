import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../app_manager/utils/constant.dart';
import '../../../core/value/dimension.dart';

class DashboardHeader extends StatelessWidget {
  final String title;
  final String welcomeMessage;
  final String currentDate;
  final String currentTime;
  final VoidCallback? onMenuTap;

  const DashboardHeader({
    super.key,
    required this.title,
    required this.welcomeMessage,
    required this.currentDate,
    required this.currentTime,
    this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: AppColor.primaryGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppRadius.only(bottomLeft: 24, bottomRight: 24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row with menu, title and notification
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Menu button
              GestureDetector(
                onTap: onMenuTap,
                child: Container(
                  padding: AppPaddings.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: AppRadius.all(12),
                  ),
                  child: Icon(
                    Icons.menu_rounded,
                    color: Colors.white,
                    size: 24.w,
                  ),
                ),
              ),

              // Title and text (centered)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: MyTextTheme.veryLargeBCB.copyWith(
                        color: Colors.white,
                        fontSize: 20.sp,
                      ),
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    Spacing.h(4),
                    Text(
                      welcomeMessage,
                      style: MyTextTheme.mediumBCN.copyWith(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 14.sp,
                      ),
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ],
                ),
              ),

              // Logo (replacing notification button)
              Image.asset(
                Constant.logo,
                width: 50.w,
                height: 50.w,
                color: Colors.white,
                colorBlendMode: BlendMode.srcIn,
                errorBuilder: (context, error, stackTrace) => Icon(
                  Icons.school,
                  size: 50.w,
                  color: Colors.white,
                ),
              ),
            ],
          ),

          Spacing.h(24),

          // Date and time row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      currentDate,
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: Colors.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    Spacing.h(4),
                    Text(
                      currentTime,
                      style: MyTextTheme.mediumBCN.copyWith(
                        color: Colors.white.withOpacity(0.8),
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ],
                ),
              ),
              Container(
                padding: AppPaddings.symmetric(h: 16, v: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: AppRadius.all(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.schedule_rounded,
                      color: Colors.white,
                      size: 16.w,
                    ),
                    Spacing.w(8),
                    Text(
                      'Live',
                      style: MyTextTheme.smallBCB.copyWith(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
