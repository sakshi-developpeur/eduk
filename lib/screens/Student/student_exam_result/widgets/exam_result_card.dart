import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../data_modal/exam_result_models.dart';

class ExamResultCard extends StatelessWidget {
  final ExamResultModel examResult;
  final VoidCallback onTap;

  const ExamResultCard({
    Key? key,
    required this.examResult,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
            // Header row
            Row(
              children: [
                // Exam type icon
                Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    color: AppColor.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    Icons.quiz_rounded,
                    color: AppColor.primaryColor,
                    size: 20.sp,
                  ),
                ),
                SizedBox(width: 12.w),

                // Exam info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        examResult.examType,
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.textPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        examResult.resultDate,
                        style: MyTextTheme.smallBCN.copyWith(
                          color: AppColor.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                // Overall grade
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: _getGradeColor(examResult.getOverallGrade()),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    examResult.getOverallGrade(),
                    style: MyTextTheme.smallBCB.copyWith(
                      color: AppColor.surfaceColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 16.h),

            // Performance metrics
            Row(
              children: [
                // Percentage
                Expanded(
                  child: _buildMetricItem(
                    'Percentage',
                    '${examResult.getOverallPercentage().toStringAsFixed(1)}%',
                    AppColor.successColor,
                    Icons.trending_up_rounded,
                  ),
                ),
                SizedBox(width: 12.w),

                // Total marks
                Expanded(
                  child: _buildMetricItem(
                    'Total Marks',
                    '${examResult.getTotalMarksObtained()}/${examResult.getTotalMarksPossible()}',
                    AppColor.infoColor,
                    Icons.assessment_rounded,
                  ),
                ),
                SizedBox(width: 12.w),

                // Subjects
                Expanded(
                  child: _buildMetricItem(
                    'Subjects',
                    '${examResult.subjectName.length}',
                    AppColor.warningColor,
                    Icons.subject_rounded,
                  ),
                ),
              ],
            ),

            SizedBox(height: 12.h),

            // Subject grades preview
            Wrap(
              spacing: 6.w,
              runSpacing: 6.h,
              children: examResult.subjectName.take(4).map((subject) {
                final index = examResult.subjectName.indexOf(subject);
                final grade = index < examResult.grade.length
                    ? examResult.grade[index]
                    : 'N/A';
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: _getGradeColor(grade).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: _getGradeColor(grade).withOpacity(0.3),
                      width: 1.w,
                    ),
                  ),
                  child: Text(
                    '$subject: $grade',
                    style: MyTextTheme.smallBCN.copyWith(
                      color: _getGradeColor(grade),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),

            if (examResult.subjectName.length > 4) ...[
              SizedBox(height: 8.h),
              Text(
                '+${examResult.subjectName.length - 4} more subjects',
                style: MyTextTheme.smallBCN.copyWith(
                  color: AppColor.textSecondary,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildMetricItem(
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
          Icon(icon, color: color, size: 16.sp),
          SizedBox(height: 4.h),
          Text(
            value,
            style: MyTextTheme.smallBCB.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            label,
            style: MyTextTheme.smallBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 10.sp,
            ),
          ),
        ],
      ),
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
