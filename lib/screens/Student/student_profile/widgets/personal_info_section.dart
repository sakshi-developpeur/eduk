import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import 'profile_info_card.dart';

class PersonalInfoSection extends StatelessWidget {
  final String dateOfBirth;
  final String bloodGroup;
  final String gender;
  final String admissionDate;

  const PersonalInfoSection({
    Key? key,
    required this.dateOfBirth,
    required this.bloodGroup,
    required this.gender,
    required this.admissionDate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ProfileInfoCard(
      title: 'Personal Information',
      icon: Icons.person_rounded,
      children: [
        _buildInfoRow(
          icon: Icons.cake_rounded,
          label: 'Date of Birth',
          value: dateOfBirth,
        ),
        _buildDivider(),
        _buildInfoRow(
          icon: Icons.bloodtype_rounded,
          label: 'Blood Group',
          value: bloodGroup,
        ),
        _buildDivider(),
        _buildInfoRow(icon: Icons.wc_rounded, label: 'Gender', value: gender),
        _buildDivider(),
        _buildInfoRow(
          icon: Icons.school_rounded,
          label: 'Admission Date',
          value: admissionDate,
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
                ),
              ],
            ),
          ),
        ],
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
