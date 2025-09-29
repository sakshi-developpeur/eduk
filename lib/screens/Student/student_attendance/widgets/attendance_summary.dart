import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';

class AttendanceSummary extends StatelessWidget {
  final int presentDays;
  final int absentDays;
  final int totalDays;

  const AttendanceSummary({
    Key? key,
    required this.presentDays,
    required this.absentDays,
    required this.totalDays,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Present Card
        Expanded(
          child: _buildSummaryCard(
            title: 'Present',
            count: presentDays,
            subtitle: 'Days attended',
            color: AppColor.successColor,
            icon: Icons.check_circle_rounded,
          ),
        ),

        SizedBox(width: 12.w),

        // Absent Card
        Expanded(
          child: _buildSummaryCard(
            title: 'Absent',
            count: absentDays,
            subtitle: 'Days missed',
            color: AppColor.errorColor,
            icon: Icons.cancel_rounded,
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required int count,
    required String subtitle,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: color.withOpacity(0.2), width: 1.w),
      ),
      child: Row(
        children: [
          // Left border
          Container(
            width: 4.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),

          SizedBox(width: 12.w),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '$count',
                  style: MyTextTheme.largeBCB.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 18.sp,
                  ),
                ),
                Text(
                  subtitle,
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          // Icon
          Icon(icon, color: color, size: 24.sp),
        ],
      ),
    );
  }
}
