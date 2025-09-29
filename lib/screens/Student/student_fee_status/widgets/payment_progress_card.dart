import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';

class PaymentProgressCard extends StatelessWidget {
  final double paymentProgress;
  final double totalPaid;
  final double totalPayable;
  final String status;

  const PaymentProgressCard({
    super.key,
    required this.paymentProgress,
    required this.totalPaid,
    required this.totalPayable,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final progressPercentage = (paymentProgress * 100).toInt();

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
                Icons.trending_up_rounded,
                color: AppColor.primaryColor,
                size: 24.w,
              ),
              Spacing.w(12),
              Text(
                'Payment Progress',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                ),
              ),
            ],
          ),

          Spacing.h(20),

          // Progress circle with percentage
          Center(
            child: SizedBox(
              width: 120.w,
              height: 120.w,
              child: Stack(
                children: [
                  // Background circle
                  SizedBox(
                    width: 120.w,
                    height: 120.w,
                    child: CircularProgressIndicator(
                      value: 1.0,
                      strokeWidth: 8,
                      backgroundColor: AppColor.borderColor,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColor.borderColor,
                      ),
                    ),
                  ),
                  // Progress circle
                  SizedBox(
                    width: 120.w,
                    height: 120.w,
                    child: CircularProgressIndicator(
                      value: paymentProgress,
                      strokeWidth: 8,
                      backgroundColor: Colors.transparent,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        _getProgressColor(progressPercentage),
                      ),
                    ),
                  ),
                  // Center text
                  Positioned.fill(
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$progressPercentage%',
                            style: MyTextTheme.largeBCB.copyWith(
                              color: AppColor.textPrimary,
                              fontSize: 24.sp,
                            ),
                          ),
                          Text(
                            'Paid',
                            style: MyTextTheme.smallBCN.copyWith(
                              color: AppColor.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Spacing.h(20),

          // Payment details
          Row(
            children: [
              Expanded(
                child: _buildProgressDetail(
                  'Paid Amount',
                  '₹${totalPaid.toStringAsFixed(0)}',
                  AppColor.successColor,
                  Icons.check_circle_rounded,
                ),
              ),
              Spacing.w(16),
              Expanded(
                child: _buildProgressDetail(
                  'Total Amount',
                  '₹${totalPayable.toStringAsFixed(0)}',
                  AppColor.primaryColor,
                  Icons.account_balance_wallet_rounded,
                ),
              ),
            ],
          ),

          Spacing.h(16),

          // Status indicator
          Container(
            width: double.infinity,
            padding: AppPaddings.symmetric(h: 16, v: 12),
            decoration: BoxDecoration(
              color: _getStatusBackgroundColor(status),
              borderRadius: AppRadius.all(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _getStatusIcon(status),
                  color: _getProgressColor(progressPercentage),
                  size: 20.w,
                ),
                Spacing.w(8),
                Text(
                  _getStatusMessage(status, progressPercentage),
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: _getProgressColor(progressPercentage),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressDetail(
    String title,
    String value,
    Color color,
    IconData icon,
  ) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24.w),
        Spacing.h(8),
        Text(
          title,
          style: MyTextTheme.smallBCN.copyWith(color: AppColor.textSecondary),
          textAlign: TextAlign.center,
        ),
        Spacing.h(4),
        Text(
          value,
          style: MyTextTheme.mediumBCB.copyWith(color: color),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Color _getProgressColor(int percentage) {
    if (percentage >= 100) return AppColor.successColor;
    if (percentage >= 70) return AppColor.primaryColor;
    if (percentage >= 30) return AppColor.warningColor;
    return AppColor.errorColor;
  }

  Color _getStatusBackgroundColor(String status) {
    switch (status.toLowerCase()) {
      case 'paid':
        return AppColor.successColor.withOpacity(0.1);
      case 'partial':
        return AppColor.warningColor.withOpacity(0.1);
      case 'pending':
        return AppColor.errorColor.withOpacity(0.1);
      default:
        return AppColor.borderColor.withOpacity(0.1);
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'paid':
        return Icons.check_circle_rounded;
      case 'partial':
        return Icons.schedule_rounded;
      case 'pending':
        return Icons.pending_rounded;
      default:
        return Icons.info_rounded;
    }
  }

  String _getStatusMessage(String status, int percentage) {
    switch (status.toLowerCase()) {
      case 'paid':
        return 'All fees paid successfully!';
      case 'partial':
        return '$percentage% fees paid';
      case 'pending':
        return 'Payment pending';
      default:
        return 'Status: $status';
    }
  }
}
