import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import 'profile_info_card.dart';

class FamilyInfoSection extends StatelessWidget {
  final String fatherInfo;
  final String motherInfo;
  final String guardianInfo;

  const FamilyInfoSection({
    Key? key,
    required this.fatherInfo,
    required this.motherInfo,
    required this.guardianInfo,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ProfileInfoCard(
      title: 'Family Information',
      icon: Icons.family_restroom_rounded,
      children: [
        _buildInfoRow(
          icon: Icons.man_rounded,
          label: 'Father',
          value: fatherInfo,
        ),
        _buildDivider(),
        _buildInfoRow(
          icon: Icons.woman_rounded,
          label: 'Mother',
          value: motherInfo,
        ),
        _buildDivider(),
        _buildInfoRow(
          icon: Icons.person_pin_rounded,
          label: 'Guardian',
          value: guardianInfo,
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
        crossAxisAlignment: CrossAxisAlignment.start,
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

  Widget _buildDivider() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 4.h),
      height: 1.h,
      color: AppColor.borderColor,
    );
  }
}
