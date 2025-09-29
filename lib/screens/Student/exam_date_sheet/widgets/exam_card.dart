import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../data_modal/exam_date_sheet_models.dart';

class ExamCard extends StatelessWidget {
  final ExamDateSheetModel exam;
  final VoidCallback? onTap;

  const ExamCard({Key? key, required this.exam, this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColor.surfaceColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: AppColor.primaryColor.withOpacity(0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColor.shadowColor.withOpacity(0.1),
              blurRadius: 8,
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
                // Exam type indicator
                Container(
                  width: 4.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: _getExamTypeColor(),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
                SizedBox(width: 12.w),

                // Exam info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        exam.examName,
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.textPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: _getExamTypeColor().withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Text(
                          exam.examType,
                          style: MyTextTheme.smallBCB.copyWith(
                            color: _getExamTypeColor(),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Class info
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      exam.className,
                      style: MyTextTheme.smallBCB.copyWith(
                        color: AppColor.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      exam.sectionName,
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 16.h),

            // Teacher info
            Row(
              children: [
                Icon(
                  Icons.person_rounded,
                  color: AppColor.textSecondary,
                  size: 16.sp,
                ),
                SizedBox(width: 8.w),
                Text(
                  exam.firstName,
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.textSecondary,
                  ),
                ),
              ],
            ),

            SizedBox(height: 12.h),

            // Subjects summary
            Row(
              children: [
                Icon(
                  Icons.book_rounded,
                  color: AppColor.textSecondary,
                  size: 16.sp,
                ),
                SizedBox(width: 8.w),
                Text(
                  '${exam.totalSubjects} subjects',
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.textSecondary,
                  ),
                ),
                SizedBox(width: 16.w),
                Icon(
                  Icons.schedule_rounded,
                  color: AppColor.textSecondary,
                  size: 16.sp,
                ),
                SizedBox(width: 8.w),
                Text(
                  '${exam.scheduledSubjectsCount} scheduled',
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.textSecondary,
                  ),
                ),
              ],
            ),

            if (exam.hasScheduledSubjects) ...[
              SizedBox(height: 12.h),

              // Date range
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_rounded,
                    color: AppColor.primaryColor,
                    size: 16.sp,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    exam.getExamDateRange() ?? 'No dates scheduled',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: AppColor.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _getExamTypeColor() {
    switch (exam.examType.toLowerCase()) {
      case 'half-yearly':
        return Colors.blue;
      case 'yearly':
        return Colors.purple;
      case 'test':
        return Colors.green;
      case 'quiz':
        return Colors.orange;
      case 'mid-term':
        return Colors.teal;
      default:
        return AppColor.primaryColor;
    }
  }
}

