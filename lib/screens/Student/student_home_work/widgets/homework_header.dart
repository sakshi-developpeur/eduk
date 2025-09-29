import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/data_modal/student_student_modals.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';

class HomeworkHeader extends StatelessWidget {
  final HomeworkSummary? summary;
  final VoidCallback? onRefresh;

  const HomeworkHeader({super.key, this.summary, this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColor.primaryColor,
            AppColor.primaryColor.withOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24.r),
          bottomRight: Radius.circular(24.r),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title and refresh button
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'My Homework',
                      style: MyTextTheme.largeBCB.copyWith(
                        color: AppColor.surfaceColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Track your assignments and deadlines',
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.surfaceColor.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
              if (onRefresh != null)
                IconButton(
                  onPressed: onRefresh,
                  icon: Icon(
                    Icons.refresh_rounded,
                    color: AppColor.surfaceColor,
                    size: 24.sp,
                  ),
                ),
            ],
          ),

          SizedBox(height: 20.h),

          // Summary cards
          if (summary != null) ...[
            Row(
              children: [
                Expanded(
                  child: _buildSummaryCard(
                    'Total',
                    '${summary!.totalHomework}',
                    Icons.assignment_rounded,
                    AppColor.surfaceColor,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildSummaryCard(
                    'Due Today',
                    '${summary!.dueToday}',
                    Icons.today_rounded,
                    summary!.dueToday > 0
                        ? Colors.orange
                        : AppColor.surfaceColor,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildSummaryCard(
                    'Overdue',
                    '${summary!.overdue}',
                    Icons.warning_rounded,
                    summary!.overdue > 0 ? Colors.red : AppColor.surfaceColor,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSummaryCard(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: AppColor.surfaceColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20.sp),
          SizedBox(height: 8.h),
          Text(
            value,
            style: MyTextTheme.mediumBCB.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: MyTextTheme.smallBCN.copyWith(
              color: AppColor.surfaceColor.withOpacity(0.8),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
