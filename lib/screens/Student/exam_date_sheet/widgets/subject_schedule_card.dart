import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../data_modal/exam_date_sheet_models.dart';

class SubjectScheduleCard extends StatelessWidget {
  final ExamSubjectModel subject;
  final String examName;
  final String examType;

  const SubjectScheduleCard({
    Key? key,
    required this.subject,
    required this.examName,
    required this.examType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: _getSubjectColor().withOpacity(0.3),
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
              // Subject indicator
              Container(
                width: 4.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: _getSubjectColor(),
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              SizedBox(width: 12.w),

              // Subject info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subject.subjectName,
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      '$examName ($examType)',
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              // Status badge
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: _getStatusColor().withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  subject.getExamStatus(),
                  style: MyTextTheme.smallBCB.copyWith(
                    color: _getStatusColor(),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 16.h),

          // Schedule info
          if (subject.isScheduled) ...[
            Row(
              children: [
                Icon(
                  Icons.calendar_today_rounded,
                  color: AppColor.primaryColor,
                  size: 16.sp,
                ),
                SizedBox(width: 8.w),
                Text(
                  subject.getFormattedExamDate() ?? '',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 8.w),
                if (subject.getDayOfWeek() != null) ...[
                  Text(
                    '(${subject.getDayOfWeek()})',
                    style: MyTextTheme.smallBCN.copyWith(
                      color: AppColor.textSecondary,
                    ),
                  ),
                ],
              ],
            ),

            SizedBox(height: 8.h),

            Row(
              children: [
                Icon(
                  Icons.access_time_rounded,
                  color: AppColor.textSecondary,
                  size: 16.sp,
                ),
                SizedBox(width: 8.w),
                Text(
                  subject.getFormattedTimeRange(),
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.textSecondary,
                  ),
                ),
                SizedBox(width: 16.w),
                Icon(
                  Icons.timer_rounded,
                  color: AppColor.textSecondary,
                  size: 16.sp,
                ),
                SizedBox(width: 8.w),
                Text(
                  subject.duration,
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.textSecondary,
                  ),
                ),
              ],
            ),
          ] else ...[
            Row(
              children: [
                Icon(
                  Icons.schedule_send_rounded,
                  color: Colors.orange,
                  size: 16.sp,
                ),
                SizedBox(width: 8.w),
                Text(
                  'Schedule not available',
                  style: MyTextTheme.smallBCN.copyWith(
                    color: Colors.orange,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Color _getSubjectColor() {
    return Color(int.parse(subject.getSubjectColor().replaceAll('#', '0xFF')));
  }

  Color _getStatusColor() {
    switch (subject.getExamStatus()) {
      case 'Today':
        return Colors.green;
      case 'Upcoming':
        return Colors.blue;
      case 'Completed':
        return Colors.grey;
      case 'Not Scheduled':
        return Colors.orange;
      default:
        return AppColor.textSecondary;
    }
  }
}

