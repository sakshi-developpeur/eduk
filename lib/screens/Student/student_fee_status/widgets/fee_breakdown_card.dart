import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';

class FeeBreakdownCard extends StatelessWidget {
  final Map<String, double> feeBreakdown;
  final double totalPayable;
  final double totalPaid;
  final double balanceDue;

  const FeeBreakdownCard({
    super.key,
    required this.feeBreakdown,
    required this.totalPayable,
    required this.totalPaid,
    required this.balanceDue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.receipt_rounded,
                color: AppColor.primaryColor,
                size: 24.w,
              ),
              Spacing.w(12),
              Text(
                'Fee Breakdown',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                ),
              ),
            ],
          ),

          Spacing.h(16),

          // Individual fee items
          ...feeBreakdown.entries.map(
            (entry) => _buildFeeItem(
              entry.key,
              entry.value,
              _getFeeItemColor(entry.key),
            ),
          ),

          Spacing.h(16),

          // Divider
          Container(height: 1, color: AppColor.borderColor),

          Spacing.h(16),

          // Summary
          _buildSummaryItem(
            'Total Payable',
            totalPayable,
            AppColor.textPrimary,
            isTotal: true,
          ),
          Spacing.h(8),
          _buildSummaryItem('Total Paid', totalPaid, AppColor.successColor),
          Spacing.h(8),
          _buildSummaryItem(
            'Balance Due',
            balanceDue,
            balanceDue > 0 ? AppColor.errorColor : AppColor.successColor,
          ),
        ],
      ),
    );
  }

  Widget _buildFeeItem(String title, double amount, Color iconColor) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          Container(
            width: 8.w,
            height: 8.w,
            decoration: BoxDecoration(color: iconColor, shape: BoxShape.circle),
          ),
          Spacing.w(12),
          Expanded(
            child: Text(
              title,
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textSecondary,
              ),
            ),
          ),
          Text(
            '₹${amount.toStringAsFixed(0)}',
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(
    String title,
    double amount,
    Color textColor, {
    bool isTotal = false,
  }) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: (isTotal ? MyTextTheme.mediumBCB : MyTextTheme.mediumBCN)
                .copyWith(
                  color: isTotal
                      ? AppColor.textPrimary
                      : AppColor.textSecondary,
                ),
          ),
        ),
        Text(
          '₹${amount.toStringAsFixed(0)}',
          style: (isTotal ? MyTextTheme.largeBCB : MyTextTheme.mediumBCB)
              .copyWith(color: textColor),
        ),
      ],
    );
  }

  Color _getFeeItemColor(String feeType) {
    switch (feeType.toLowerCase()) {
      case 'tuition fee':
        return AppColor.primaryColor;
      case 'exam fee':
        return AppColor.warningColor;
      case 'transport fee':
        return AppColor.infoColor;
      default:
        return AppColor.textSecondary;
    }
  }
}
