import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/timetable_models.dart';

class PeriodCard extends StatelessWidget {
  final TimetableEntry entry;
  final bool isCurrentPeriod;
  final bool isCompleted;

  const PeriodCard({
    super.key,
    required this.entry,
    this.isCurrentPeriod = false,
    this.isCompleted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: _getCardColor(),
        borderRadius: AppRadius.all(12),
        border: Border.all(
          color: _getBorderColor(),
          width: isCurrentPeriod ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: _getShadowColor(),
            blurRadius: isCurrentPeriod ? 12 : 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Time section
          Container(
            padding: AppPaddings.all(12),
            decoration: BoxDecoration(
              color: _getTimeBackgroundColor(),
              borderRadius: AppRadius.all(8),
            ),
            child: Column(
              children: [
                Icon(_getTimeIcon(), color: _getTimeIconColor(), size: 20.w),
                Spacing.h(8),
                Text(
                  entry.startTime,
                  style: MyTextTheme.smallBCB.copyWith(
                    color: _getTimeTextColor(),
                  ),
                ),
                Text(
                  entry.endTime,
                  style: MyTextTheme.smallBCN.copyWith(
                    color: _getTimeTextColor(),
                  ),
                ),
              ],
            ),
          ),

          Spacing.w(16),

          // Subject and teacher info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Subject name
                Text(
                  entry.subjectName,
                  style: MyTextTheme.mediumBCB.copyWith(color: _getTextColor()),
                ),
                Spacing.h(4),

                // Teacher name
                Row(
                  children: [
                    Icon(
                      Icons.person_rounded,
                      color: _getSecondaryTextColor(),
                      size: 14.w,
                    ),
                    Spacing.w(4),
                    Text(
                      entry.teacherName,
                      style: MyTextTheme.smallBCN.copyWith(
                        color: _getSecondaryTextColor(),
                      ),
                    ),
                  ],
                ),
                Spacing.h(4),

                // Period info
                Row(
                  children: [
                    Icon(
                      Icons.schedule_rounded,
                      color: _getSecondaryTextColor(),
                      size: 14.w,
                    ),
                    Spacing.w(4),
                    Text(
                      entry.periodName,
                      style: MyTextTheme.smallBCN.copyWith(
                        color: _getSecondaryTextColor(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Status indicator
          Container(
            padding: AppPaddings.symmetric(h: 8, v: 4),
            decoration: BoxDecoration(
              color: _getStatusColor(),
              borderRadius: AppRadius.all(12),
            ),
            child: Text(
              _getStatusText(),
              style: MyTextTheme.smallBCB.copyWith(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Color _getCardColor() {
    if (isCurrentPeriod) {
      return AppColor.primaryColor.withOpacity(0.1);
    } else if (isCompleted) {
      return AppColor.successColor.withOpacity(0.05);
    } else {
      return AppColor.surfaceColor;
    }
  }

  Color _getBorderColor() {
    if (isCurrentPeriod) {
      return AppColor.primaryColor;
    } else if (isCompleted) {
      return AppColor.successColor.withOpacity(0.3);
    } else {
      return AppColor.borderColor;
    }
  }

  Color _getShadowColor() {
    if (isCurrentPeriod) {
      return AppColor.primaryColor.withOpacity(0.3);
    } else if (isCompleted) {
      return AppColor.successColor.withOpacity(0.2);
    } else {
      return AppColor.shadowColor;
    }
  }

  Color _getTimeBackgroundColor() {
    if (isCurrentPeriod) {
      return AppColor.primaryColor;
    } else if (isCompleted) {
      return AppColor.successColor;
    } else {
      return AppColor.primaryColor.withOpacity(0.1);
    }
  }

  Color _getTimeIconColor() {
    if (isCurrentPeriod || isCompleted) {
      return Colors.white;
    } else {
      return AppColor.primaryColor;
    }
  }

  Color _getTimeTextColor() {
    if (isCurrentPeriod || isCompleted) {
      return Colors.white;
    } else {
      return AppColor.primaryColor;
    }
  }

  Color _getTextColor() {
    if (isCurrentPeriod) {
      return AppColor.primaryColor;
    } else if (isCompleted) {
      return AppColor.textSecondary;
    } else {
      return AppColor.textPrimary;
    }
  }

  Color _getSecondaryTextColor() {
    if (isCurrentPeriod) {
      return AppColor.primaryColor.withOpacity(0.8);
    } else if (isCompleted) {
      return AppColor.textTertiary;
    } else {
      return AppColor.textSecondary;
    }
  }

  Color _getStatusColor() {
    if (isCurrentPeriod) {
      return AppColor.primaryColor;
    } else if (isCompleted) {
      return AppColor.successColor;
    } else {
      return AppColor.infoColor;
    }
  }

  String _getStatusText() {
    if (isCurrentPeriod) {
      return 'NOW';
    } else if (isCompleted) {
      return 'DONE';
    } else {
      return 'UPCOMING';
    }
  }

  IconData _getTimeIcon() {
    if (isCurrentPeriod) {
      return Icons.play_circle_filled_rounded;
    } else if (isCompleted) {
      return Icons.check_circle_rounded;
    } else {
      return Icons.schedule_rounded;
    }
  }
}
