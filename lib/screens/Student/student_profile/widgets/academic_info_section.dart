import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/routes/app_routes.dart';
import 'profile_info_card.dart';

class AcademicInfoSection extends StatelessWidget {
  final String classSection;
  final String rollNumber;
  final String studentCode;
  final String academicYear;
  final String transportInfo;

  const AcademicInfoSection({
    Key? key,
    required this.classSection,
    required this.rollNumber,
    required this.studentCode,
    required this.academicYear,
    required this.transportInfo,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ProfileInfoCard(
      title: 'Academic Information',
      icon: Icons.school_rounded,
      children: [
        _buildInfoRow(
          icon: Icons.class_rounded,
          label: 'Class & Section',
          value: classSection,
        ),
        _buildDivider(),
        _buildInfoRow(
          icon: Icons.badge_rounded,
          label: 'Roll Number',
          value: rollNumber,
        ),
        _buildDivider(),
        _buildInfoRow(
          icon: Icons.qr_code_rounded,
          label: 'Student Code',
          value: studentCode,
        ),
        _buildDivider(),
        _buildInfoRow(
          icon: Icons.calendar_today_rounded,
          label: 'Academic Year',
          value: academicYear,
        ),
        _buildDivider(),
        _buildTransportRow(
          icon: Icons.directions_bus_rounded,
          label: 'Transport',
          value: transportInfo,
        ),
      ],
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(icon, size: 20.sp, color: AppColor.primaryColor),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  value,
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransportRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return GestureDetector(
      onTap: () => Get.toNamed(AppRoutes.studentTransport),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Row(
          children: [
            Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                color: AppColor.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(icon, size: 20.sp, color: AppColor.primaryColor),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: MyTextTheme.smallBCN.copyWith(
                      color: AppColor.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    value,
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16.sp,
              color: AppColor.primaryColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 4.h),
      height: 1.h,
      color: AppColor.borderColor,
    );
  }
}
