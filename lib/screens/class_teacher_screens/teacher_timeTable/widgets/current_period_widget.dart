import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/teacher_timetable_models.dart';

class CurrentPeriodWidget extends StatelessWidget {
  final TeacherTimetableEntry? currentPeriod;
  final TeacherTimetableEntry? nextPeriod;

  const CurrentPeriodWidget({super.key, this.currentPeriod, this.nextPeriod});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColor.primaryColor.withOpacity(0.1),
            AppColor.primaryColor.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppRadius.all(20),
        border: Border.all(color: AppColor.primaryColor.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: AppPaddings.all(8),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor.withOpacity(0.1),
                  borderRadius: AppRadius.all(8),
                ),
                child: Icon(
                  Icons.schedule_rounded,
                  color: AppColor.primaryColor,
                  size: 20.w,
                ),
              ),
              Spacing.w(12),
              Text(
                'Current Status',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              _buildLiveIndicator(),
            ],
          ),

          Spacing.h(20),

          if (currentPeriod != null) ...[
            _buildCurrentPeriodCard(),
          ] else if (nextPeriod != null) ...[
            _buildNextPeriodCard(),
          ] else ...[
            _buildNoClassCard(),
          ],
        ],
      ),
    );
  }

  Widget _buildLiveIndicator() {
    return Container(
      padding: AppPaddings.symmetric(h: 8, v: 4),
      decoration: BoxDecoration(
        color: AppColor.successColor.withOpacity(0.1),
        borderRadius: AppRadius.all(12),
        border: Border.all(color: AppColor.successColor.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8.w,
            height: 8.w,
            decoration: BoxDecoration(
              color: AppColor.successColor,
              shape: BoxShape.circle,
            ),
          ),
          Spacing.w(6),
          Text(
            'LIVE',
            style: MyTextTheme.smallBCB.copyWith(
              color: AppColor.successColor,
              fontSize: 10.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentPeriodCard() {
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status Row
          Row(
            children: [
              Icon(
                Icons.play_circle_filled_rounded,
                color: AppColor.primaryColor,
                size: 24.w,
              ),
              Spacing.w(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Currently Teaching',
                      style: MyTextTheme.smallBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      currentPeriod!.subjectName,
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: AppPaddings.symmetric(h: 12, v: 6),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor.withOpacity(0.1),
                  borderRadius: AppRadius.all(8),
                ),
                child: Text(
                  currentPeriod!.timeRange,
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          Spacing.h(16),

          // Details Row
          Row(
            children: [
              _buildDetailItem(
                Icons.group_rounded,
                'Class',
                currentPeriod!.classSection,
              ),
              Spacing.w(20),
              _buildDetailItem(
                Icons.schedule_rounded,
                'Period',
                currentPeriod!.periodInfo,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNextPeriodCard() {
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16),
        border: Border.all(color: AppColor.infoColor.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status Row
          Row(
            children: [
              Icon(
                Icons.upcoming_rounded,
                color: AppColor.infoColor,
                size: 24.w,
              ),
              Spacing.w(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Next Class',
                      style: MyTextTheme.smallBCB.copyWith(
                        color: AppColor.infoColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      nextPeriod!.subjectName,
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: AppPaddings.symmetric(h: 12, v: 6),
                decoration: BoxDecoration(
                  color: AppColor.infoColor.withOpacity(0.1),
                  borderRadius: AppRadius.all(8),
                ),
                child: Text(
                  nextPeriod!.timeRange,
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.infoColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          Spacing.h(16),

          // Details Row
          Row(
            children: [
              _buildDetailItem(
                Icons.group_rounded,
                'Class',
                nextPeriod!.classSection,
                color: AppColor.infoColor,
              ),
              Spacing.w(20),
              _buildDetailItem(
                Icons.schedule_rounded,
                'Period',
                nextPeriod!.periodInfo,
                color: AppColor.infoColor,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNoClassCard() {
    return Container(
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16),
        border: Border.all(color: AppColor.textSecondary.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(
            Icons.free_breakfast_rounded,
            color: AppColor.textSecondary,
            size: 32.w,
          ),
          Spacing.h(12),
          Text(
            'No Classes Right Now',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacing.h(4),
          Text(
            'Enjoy your free time!',
            style: MyTextTheme.smallBCN.copyWith(color: AppColor.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(
    IconData icon,
    String label,
    String value, {
    Color? color,
  }) {
    final itemColor = color ?? AppColor.primaryColor;

    return Row(
      children: [
        Icon(icon, color: itemColor.withOpacity(0.7), size: 16.w),
        Spacing.w(6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: MyTextTheme.smallBCN.copyWith(
                color: AppColor.textSecondary,
                fontSize: 10.sp,
              ),
            ),
            Text(
              value,
              style: MyTextTheme.smallBCB.copyWith(
                color: AppColor.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
