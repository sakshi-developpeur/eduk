import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';

class PaymentHistoryCard extends StatelessWidget {
  final List<String> paidMonths;
  final List<String> pendingMonths;
  final String? lastPaymentDate;
  final String? lastPaymentMethod;

  const PaymentHistoryCard({
    super.key,
    required this.paidMonths,
    required this.pendingMonths,
    this.lastPaymentDate,
    this.lastPaymentMethod,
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
                Icons.history_rounded,
                color: AppColor.primaryColor,
                size: 24.w,
              ),
              Spacing.w(12),
              Text(
                'Payment History',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                ),
              ),
            ],
          ),

          Spacing.h(16),

          // Last payment info
          if (lastPaymentDate != null && lastPaymentDate != 'N/A')
            Container(
              padding: AppPaddings.all(12),
              decoration: BoxDecoration(
                color: AppColor.primaryColor.withOpacity(0.1),
                borderRadius: AppRadius.all(8),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.payment_rounded,
                    color: AppColor.primaryColor,
                    size: 20.w,
                  ),
                  Spacing.w(8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Last Payment',
                          style: MyTextTheme.smallBCB.copyWith(
                            color: AppColor.primaryColor,
                          ),
                        ),
                        Text(
                          '$lastPaymentDate • $lastPaymentMethod',
                          style: MyTextTheme.smallBCN.copyWith(
                            color: AppColor.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

          if (lastPaymentDate != null && lastPaymentDate != 'N/A')
            Spacing.h(16),

          // Paid months section
          if (paidMonths.isNotEmpty) ...[
            Text(
              'Paid Months (${paidMonths.length})',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textPrimary,
              ),
            ),
            Spacing.h(12),
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: paidMonths
                  .map(
                    (month) => _buildMonthChip(
                      month,
                      AppColor.successColor,
                      Icons.check_rounded,
                    ),
                  )
                  .toList(),
            ),
            Spacing.h(16),
          ],

          // Pending months section
          if (pendingMonths.isNotEmpty) ...[
            Text(
              'Pending Months (${pendingMonths.length})',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textPrimary,
              ),
            ),
            Spacing.h(12),
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: pendingMonths
                  .map(
                    (month) => _buildMonthChip(
                      month,
                      AppColor.warningColor,
                      Icons.schedule_rounded,
                    ),
                  )
                  .toList(),
            ),
          ],

          // Empty state
          if (paidMonths.isEmpty && pendingMonths.isEmpty)
            Center(
              child: Column(
                children: [
                  Icon(
                    Icons.event_busy_rounded,
                    color: AppColor.textSecondary,
                    size: 48.w,
                  ),
                  Spacing.h(12),
                  Text(
                    'No payment history available',
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildMonthChip(String month, Color color, IconData icon) {
    return Container(
      padding: AppPaddings.symmetric(h: 12, v: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: AppRadius.all(20),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 16.w),
          Spacing.w(6),
          Text(month, style: MyTextTheme.smallBCB.copyWith(color: color)),
        ],
      ),
    );
  }
}
