import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/teacher_timetable_models.dart';

class TeacherPeriodCard extends StatelessWidget {
  final TeacherTimetableEntry entry;
  final bool isCurrentPeriod;
  final bool isCompleted;
  final VoidCallback? onTap;

  const TeacherPeriodCard({
    super.key,
    required this.entry,
    this.isCurrentPeriod = false,
    this.isCompleted = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: AppMargin.only(bottom: 12),
        padding: AppPaddings.all(16),
        decoration: BoxDecoration(
          gradient: _getCardGradient(),
          borderRadius: AppRadius.all(16),
          border: Border.all(
            color: _getBorderColor(),
            width: isCurrentPeriod ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: _getShadowColor(),
              blurRadius: isCurrentPeriod ? 12 : 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Time Section
            Container(
              padding: AppPaddings.all(12),
              decoration: BoxDecoration(
                color: _getTimeBackgroundColor(),
                borderRadius: AppRadius.all(12),
              ),
              child: Column(
                children: [
                  Icon(_getTimeIcon(), color: _getTimeIconColor(), size: 22.w),
                  Spacing.h(8),
                  if (entry.hasValidTime) ...[
                    Text(
                      entry.startTime!,
                      style: MyTextTheme.smallBCB.copyWith(
                        color: _getTimeTextColor(),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      entry.endTime!,
                      style: MyTextTheme.smallBCN.copyWith(
                        color: _getTimeTextColor().withOpacity(0.8),
                      ),
                    ),
                  ] else
                    Text(
                      'No Time',
                      style: MyTextTheme.smallBCN.copyWith(
                        color: _getTimeTextColor(),
                      ),
                    ),
                ],
              ),
            ),

            Spacing.w(16),

            // Content Section
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Subject and Period Row
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          entry.subjectName,
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: _getTextColor(),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (entry.periodName != null)
                        Container(
                          padding: AppPaddings.symmetric(h: 8, v: 4),
                          decoration: BoxDecoration(
                            color: _getStatusColor().withOpacity(0.1),
                            borderRadius: AppRadius.all(6),
                            border: Border.all(
                              color: _getStatusColor().withOpacity(0.3),
                            ),
                          ),
                          child: Text(
                            entry.periodName!,
                            style: MyTextTheme.smallBCB.copyWith(
                              color: _getStatusColor(),
                              fontSize: 10.sp,
                            ),
                          ),
                        ),
                    ],
                  ),

                  Spacing.h(8),

                  // Class Section Info
                  Row(
                    children: [
                      Icon(
                        Icons.group_rounded,
                        color: _getSecondaryTextColor(),
                        size: 16.w,
                      ),
                      Spacing.w(6),
                      Text(
                        entry.classSection,
                        style: MyTextTheme.smallBCN.copyWith(
                          color: _getSecondaryTextColor(),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  Spacing.h(4),

                  // Additional Info Row
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        color: _getSecondaryTextColor(),
                        size: 14.w,
                      ),
                      Spacing.w(4),
                      Text(
                        entry.streamName ?? 'General',
                        style: MyTextTheme.smallBCN.copyWith(
                          color: _getSecondaryTextColor(),
                        ),
                      ),
                      const Spacer(),
                      if (isCurrentPeriod)
                        Container(
                          padding: AppPaddings.symmetric(h: 8, v: 2),
                          decoration: BoxDecoration(
                            color: AppColor.successColor.withOpacity(0.1),
                            borderRadius: AppRadius.all(8),
                          ),
                          child: Text(
                            'Current',
                            style: MyTextTheme.smallBCB.copyWith(
                              color: AppColor.successColor,
                              fontSize: 9.sp,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),

            // Status Icon
            Container(
              padding: AppPaddings.all(8),
              decoration: BoxDecoration(
                color: _getStatusColor().withOpacity(0.1),
                borderRadius: AppRadius.all(8),
              ),
              child: Icon(
                _getStatusIcon(),
                color: _getStatusColor(),
                size: 20.w,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Color and styling methods
  LinearGradient _getCardGradient() {
    if (isCurrentPeriod) {
      return LinearGradient(
        colors: [
          AppColor.primaryColor.withOpacity(0.1),
          AppColor.primaryColor.withOpacity(0.05),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else if (isCompleted) {
      return LinearGradient(
        colors: [
          AppColor.successColor.withOpacity(0.05),
          AppColor.successColor.withOpacity(0.02),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    }
    return LinearGradient(
      colors: [AppColor.surfaceColor, AppColor.surfaceColor],
    );
  }

  Color _getBorderColor() {
    if (isCurrentPeriod) return AppColor.primaryColor;
    if (isCompleted) return AppColor.successColor.withOpacity(0.3);
    return AppColor.borderColor;
  }

  Color _getShadowColor() {
    if (isCurrentPeriod) return AppColor.primaryColor.withOpacity(0.2);
    if (isCompleted) return AppColor.successColor.withOpacity(0.1);
    return AppColor.shadowColor.withOpacity(0.1);
  }

  Color _getTimeBackgroundColor() {
    if (isCurrentPeriod) return AppColor.primaryColor.withOpacity(0.1);
    if (isCompleted) return AppColor.successColor.withOpacity(0.1);
    return AppColor.backgroundColor;
  }

  IconData _getTimeIcon() {
    if (isCurrentPeriod) return Icons.play_circle_filled_rounded;
    if (isCompleted) return Icons.check_circle_rounded;
    return Icons.schedule_rounded;
  }

  Color _getTimeIconColor() {
    if (isCurrentPeriod) return AppColor.primaryColor;
    if (isCompleted) return AppColor.successColor;
    return AppColor.textSecondary;
  }

  Color _getTimeTextColor() {
    if (isCurrentPeriod) return AppColor.primaryColor;
    if (isCompleted) return AppColor.successColor;
    return AppColor.textPrimary;
  }

  Color _getTextColor() {
    if (isCurrentPeriod) return AppColor.primaryColor;
    return AppColor.textPrimary;
  }

  Color _getSecondaryTextColor() {
    if (isCurrentPeriod) return AppColor.primaryColor.withOpacity(0.7);
    return AppColor.textSecondary;
  }

  Color _getStatusColor() {
    if (isCurrentPeriod) return AppColor.primaryColor;
    if (isCompleted) return AppColor.successColor;
    return AppColor.infoColor;
  }

  IconData _getStatusIcon() {
    if (isCurrentPeriod) return Icons.play_arrow_rounded;
    if (isCompleted) return Icons.check_rounded;
    return Icons.class_rounded;
  }
}
