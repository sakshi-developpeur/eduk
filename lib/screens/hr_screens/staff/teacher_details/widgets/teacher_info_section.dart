import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/data_modal/teacher_models.dart';

class TeacherInfoSection extends StatelessWidget {
  final TeacherModel teacher;
  final String statusInfo;
  final String experienceInfo;

  const TeacherInfoSection({
    super.key,
    required this.teacher,
    required this.statusInfo,
    required this.experienceInfo,
  });

  @override
  Widget build(BuildContext context) {
    return _buildInfoCard(
      title: 'Basic Information',
      icon: Icons.info_outline_rounded,
      children: [
        _buildInfoItem(
          icon: Icons.work_outline_rounded,
          label: 'Experience',
          value: experienceInfo,
        ),
        _buildInfoItem(
          icon: Icons.verified_user_rounded,
          label: 'Status',
          value: statusInfo,
        ),
        _buildInfoItem(
          icon: Icons.calendar_today_rounded,
          label: 'Join Date',
          value: _formatJoinDate(),
        ),
      ],
    );
  }

  Widget _buildInfoCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: AppColor.textPrimary.withOpacity(0.05),
            blurRadius: 8.r,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(icon, size: 20.sp, color: AppColor.primaryColor),
              ),
              Spacing.w(12),
              Text(
                title,
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Spacing.h(16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16.sp, color: AppColor.textSecondary),
          Spacing.w(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: MyTextTheme.normal(12, AppColor.textSecondary)
                      .copyWith(
                        color: AppColor.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                ),
                Spacing.h(2),
                Text(
                  value,
                  style: MyTextTheme.normal(14, AppColor.textPrimary).copyWith(
                    color: AppColor.textPrimary,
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

  String _formatJoinDate() {
    // Since we don't have a join date field in the API response,
    // we'll use the teacher ID as a placeholder or show "Not available"
    return 'Not available';
  }
}
