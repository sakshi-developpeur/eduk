import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';

class AttendanceHeader extends StatelessWidget {
  final String studentName;
  final double attendanceRate;

  const AttendanceHeader({
    Key? key,
    required this.studentName,
    required this.attendanceRate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 20.h),
      decoration: BoxDecoration(
        color: AppColor.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24.r),
          bottomRight: Radius.circular(24.r),
        ),
      ),
      child: Row(
        children: [
          // Left side - Title and subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 32.w,
                      height: 32.w,
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor,
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Icon(
                        Icons.person_rounded,
                        size: 16.sp,
                        color: AppColor.surfaceColor,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Student Attendance',
                      style: MyTextTheme.largeBCB.copyWith(
                        color: AppColor.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4.h),
                Text(
                  'Track your daily attendance record',
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          // Right side - Attendance rate
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: AppColor.successColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: AppColor.successColor.withOpacity(0.3),
                width: 1.w,
              ),
            ),
            child: Column(
              children: [
                Text(
                  '${attendanceRate.toStringAsFixed(1)}%',
                  style: MyTextTheme.largeBCB.copyWith(
                    color: AppColor.successColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'Attendance Rate',
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.successColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
