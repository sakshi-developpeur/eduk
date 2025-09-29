import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';

class ProfileHeader extends StatelessWidget {
  final String studentName;
  final String classSection;
  final String rollNumber;
  final String studentCode;
  final String academicYear;

  const ProfileHeader({
    Key? key,
    required this.studentName,
    required this.classSection,
    required this.rollNumber,
    required this.studentCode,
    required this.academicYear,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColor.primaryColor, AppColor.primaryLight],
        ),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withOpacity(0.3),
            blurRadius: 12.r,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            
            // Profile Avatar
            Container(
              width: 100.w,
              height: 100.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColor.surfaceColor,
                border: Border.all(color: AppColor.surfaceColor, width: 4.w),
                boxShadow: [
                  BoxShadow(
                    color: AppColor.shadowColor,
                    blurRadius: 8.r,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(
                Icons.person_rounded,
                size: 50.sp,
                color: AppColor.primaryColor,
              ),
            ),

            SizedBox(height: 16.h),

            // Student Name
            Text(
              studentName,
              style: MyTextTheme.largeBCB.copyWith(
                color: AppColor.surfaceColor,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 8.h),

            // Class and Section
            Text(
              classSection,
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.surfaceColor.withOpacity(0.9),
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 16.h),

            // Student Details Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildDetailItem(
                  icon: Icons.badge_rounded,
                  label: 'Roll No.',
                  value: rollNumber,
                ),
                Container(
                  width: 1.w,
                  height: 40.h,
                  color: AppColor.surfaceColor.withOpacity(0.3),
                ),
                _buildDetailItem(
                  icon: Icons.qr_code_rounded,
                  label: 'Student ID',
                  value: studentCode,
                ),
                Container(
                  width: 1.w,
                  height: 40.h,
                  color: AppColor.surfaceColor.withOpacity(0.3),
                ),
                _buildDetailItem(
                  icon: Icons.calendar_today_rounded,
                  label: 'Academic Year',
                  value: academicYear,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Expanded(
      child: Column(
        children: [
          Icon(
            icon,
            size: 20.sp,
            color: AppColor.surfaceColor.withOpacity(0.8),
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: MyTextTheme.smallBCN.copyWith(
              color: AppColor.surfaceColor.withOpacity(0.7),
              fontSize: 10.sp,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 2.h),
          Text(
            value,
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.surfaceColor,
              fontWeight: FontWeight.w600,
              fontSize: 12.sp,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
