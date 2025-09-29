import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../data_modal/exam_date_sheet_models.dart';

class ExamDateSheetHeader extends StatelessWidget {
  final ExamDateSheetSummary? summary;
  final VoidCallback? onRefresh;

  const ExamDateSheetHeader({Key? key, this.summary, this.onRefresh})
    : super(key: key);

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
                      'Exam Date Sheet',
                      style: MyTextTheme.largeBCB.copyWith(
                        color: AppColor.surfaceColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'View your exam schedule and dates',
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
                    'Total Exams',
                    '${summary!.totalExams}',
                    Icons.quiz_rounded,
                    AppColor.surfaceColor,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildSummaryCard(
                    'Scheduled Exams',
                    '${summary!.scheduledSubjects}',
                    Icons.schedule_rounded,
                    summary!.scheduledSubjects > 0
                        ? Colors.green
                        : AppColor.surfaceColor,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildSummaryCard(
                    'Unscheduled',
                    '${summary!.unscheduledSubjects}',
                    Icons.schedule_send_rounded,
                    summary!.unscheduledSubjects > 0
                        ? Colors.orange
                        : AppColor.surfaceColor,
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
