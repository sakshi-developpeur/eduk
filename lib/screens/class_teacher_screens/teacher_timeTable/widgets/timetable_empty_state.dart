import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';

class TimetableEmptyState extends StatelessWidget {
  final String dayName;
  final VoidCallback? onRefresh;

  const TimetableEmptyState({super.key, required this.dayName, this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.all(32),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(20),
        border: Border.all(color: AppColor.borderColor.withOpacity(0.5)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Illustration
          Container(
            width: 120.w,
            height: 120.w,
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.calendar_today_rounded,
              size: 60.w,
              color: AppColor.primaryColor.withOpacity(0.7),
            ),
          ),

          Spacing.h(24),

          // Title
          Text(
            'No Classes on $dayName',
            style: MyTextTheme.largeBCB.copyWith(
              color: AppColor.textPrimary,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),

          Spacing.h(8),

          // Subtitle
          Text(
            'You have a free day! Use this time to prepare for upcoming classes or take a well-deserved break.',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),

          Spacing.h(24),

          // Action Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (onRefresh != null) ...[
                TextButton.icon(
                  onPressed: onRefresh,
                  icon: Icon(
                    Icons.refresh_rounded,
                    size: 18.w,
                    color: AppColor.primaryColor,
                  ),
                  label: Text(
                    'Refresh',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: AppColor.primaryColor,
                    ),
                  ),
                ),
                Spacing.w(16),
              ],
              TextButton.icon(
                onPressed: () {
                  // Add action for viewing other days or planning
                },
                icon: Icon(
                  Icons.event_note_rounded,
                  size: 18.w,
                  color: AppColor.infoColor,
                ),
                label: Text(
                  'View Week',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.infoColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
