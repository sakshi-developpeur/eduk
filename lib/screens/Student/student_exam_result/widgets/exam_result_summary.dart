import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';

class ExamResultSummary extends StatelessWidget {
  final int totalExams;
  final double averagePercentage;
  final String overallGrade;
  final Map<String, int> gradeDistribution;

  const ExamResultSummary({
    Key? key,
    required this.totalExams,
    required this.averagePercentage,
    required this.overallGrade,
    required this.gradeDistribution,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 8.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Icon(
                Icons.analytics_rounded,
                color: AppColor.primaryColor,
                size: 20.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                'Performance Summary',
                style: MyTextTheme.mediumBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),

          // Summary metrics
          Row(
            children: [
              // Total exams
              Expanded(
                child: _buildSummaryItem(
                  'Total Exams',
                  totalExams.toString(),
                  AppColor.infoColor,
                  Icons.quiz_rounded,
                ),
              ),
              SizedBox(width: 12.w),

              // Average percentage
              Expanded(
                child: _buildSummaryItem(
                  'Average',
                  '${averagePercentage.toStringAsFixed(1)}%',
                  AppColor.successColor,
                  Icons.trending_up_rounded,
                ),
              ),
            ],
          ),

          if (gradeDistribution.isNotEmpty) ...[
            SizedBox(height: 16.h),

            // Grade distribution
            Text(
              'Grade Distribution',
              style: MyTextTheme.smallBCB.copyWith(
                color: AppColor.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8.h),

            // Grade bars
            ...gradeDistribution.entries.map(
              (entry) => Padding(
                padding: EdgeInsets.only(bottom: 8.h),
                child: _buildGradeBar(entry.key, entry.value),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSummaryItem(
    String label,
    String value,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: color.withOpacity(0.2), width: 1.w),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20.sp),
          SizedBox(height: 8.h),
          Text(
            value,
            style: MyTextTheme.largeBCB.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: MyTextTheme.smallBCN.copyWith(color: AppColor.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildGradeBar(String grade, int count) {
    final totalGrades = gradeDistribution.values.fold(
      0,
      (sum, count) => sum + count,
    );
    final percentage = totalGrades > 0 ? (count / totalGrades) * 100 : 0.0;

    return Row(
      children: [
        // Grade label
        Container(
          width: 30.w,
          child: Text(
            grade,
            style: MyTextTheme.smallBCB.copyWith(
              color: AppColor.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(width: 8.w),

        // Progress bar
        Expanded(
          child: Container(
            height: 8.h,
            decoration: BoxDecoration(
              color: AppColor.backgroundColor,
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: percentage / 100,
              child: Container(
                decoration: BoxDecoration(
                  color: _getGradeColor(grade),
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 8.w),

        // Count
        Text(
          count.toString(),
          style: MyTextTheme.smallBCN.copyWith(
            color: AppColor.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Color _getGradeColor(String grade) {
    switch (grade) {
      case 'A+':
        return AppColor.successColor;
      case 'A':
        return AppColor.successColor.withOpacity(0.8);
      case 'B+':
        return AppColor.infoColor;
      case 'B':
        return AppColor.warningColor;
      case 'C':
        return AppColor.warningColor.withOpacity(0.8);
      case 'D':
        return AppColor.errorColor.withOpacity(0.8);
      case 'E':
        return AppColor.errorColor;
      default:
        return AppColor.textSecondary;
    }
  }
}
