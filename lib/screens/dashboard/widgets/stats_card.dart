import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../core/value/dimension.dart';

class StatsCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String? subtitle;
  final VoidCallback? onTap;

  const StatsCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppPaddings.all(20),
        decoration: BoxDecoration(
          color: AppColor.surfaceColor,
          borderRadius: AppRadius.all(16),
          boxShadow: [
            BoxShadow(
              color: AppColor.shadowColor,
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon and title row
            Row(
              children: [
                Container(
                  padding: AppPaddings.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: AppRadius.all(12),
                  ),
                  child: Icon(icon, color: color, size: 24.w),
                ),
                Spacing.w(12),
                Expanded(
                  child: Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textSecondary,
                    ),
                  ),
                ),
              ],
            ),

            Spacing.h(16),

            // Value
            // Value - Large and prominent
            Text(
              value,
              style: MyTextTheme.veryLargeBCB.copyWith(
                color: AppColor.textPrimary,
              ),
            ),

            // Subtitle
            if (subtitle != null) ...[
              Spacing.h(4),
              Text(
                subtitle!,
                style: MyTextTheme.smallBCN.copyWith(
                  color: AppColor.textTertiary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class ProgressStatsCard extends StatelessWidget {
  final String title;
  final String value;
  final String progressText;
  final double progress;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const ProgressStatsCard({
    super.key,
    required this.title,
    required this.value,
    required this.progressText,
    required this.progress,
    required this.icon,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppPaddings.all(20),
        decoration: BoxDecoration(
          color: AppColor.surfaceColor,
          borderRadius: AppRadius.all(16),
          boxShadow: [
            BoxShadow(
              color: AppColor.shadowColor,
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon and title row
            Row(
              children: [
                Container(
                  padding: AppPaddings.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: AppRadius.all(12),
                  ),
                  child: Icon(icon, color: color, size: 24.w),
                ),
                Spacing.w(12),
                Expanded(
                  child: Text(
                    title,
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textSecondary,
                    ),
                  ),
                ),
              ],
            ),

            Spacing.h(16),

            // Value
            Text(
              value,
              style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
            ),

            Spacing.h(12),

            // Progress bar
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Progress',
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.textSecondary,
                      ),
                    ),
                    Text(
                      progressText,
                      style: MyTextTheme.smallBCB.copyWith(color: color),
                    ),
                  ],
                ),
                Spacing.h(8),
                Container(
                  height: 6.h,
                  decoration: BoxDecoration(
                    color: AppColor.borderColor,
                    borderRadius: AppRadius.all(3),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: progress,
                    child: Container(
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: AppRadius.all(3),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
