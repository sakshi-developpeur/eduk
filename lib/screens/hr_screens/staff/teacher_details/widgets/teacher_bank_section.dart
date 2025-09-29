import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';

class TeacherBankSection extends StatelessWidget {
  final String bankInfo;

  const TeacherBankSection({super.key, required this.bankInfo});

  @override
  Widget build(BuildContext context) {
    return _buildInfoCard(
      title: 'Bank Information',
      icon: Icons.account_balance_rounded,
      children: [
        _buildInfoItem(
          icon: Icons.credit_card_rounded,
          label: 'Bank Details',
          value: bankInfo,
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
                  color: AppColor.warningColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(icon, size: 20.sp, color: AppColor.warningColor),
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
    return Row(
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
                style: MyTextTheme.normal(12, AppColor.textSecondary).copyWith(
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
    );
  }
}
