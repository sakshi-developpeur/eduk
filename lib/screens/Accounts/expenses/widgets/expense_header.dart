import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/value/dimension.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../controllers/expense_controller.dart';

class ExpenseHeader extends StatelessWidget {
  final ExpenseController controller;

  const ExpenseHeader({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppMargin.all(16),
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColor.primaryColor,
            AppColor.primaryColor.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Expense Overview',
                  style: MyTextTheme.veryLargeBCB.copyWith(
                    color: AppColor.surfaceColor,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              Spacing.w(8),
              Obx(
                () => Container(
                  padding: AppPaddings.symmetric(h: 12, v: 4),
                  decoration: BoxDecoration(
                    color: AppColor.surfaceColor.withOpacity(0.2),
                    borderRadius: AppRadius.all(20),
                  ),
                  child: Text(
                    '${controller.totalExpensesCount} Expenses',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: AppColor.surfaceColor,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ),
            ],
          ),
          Spacing.h(16),

          // Statistics cards
          Obx(
            () => Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Total Amount',
                    '₹${controller.totalAmount.toStringAsFixed(0)}',
                    Icons.account_balance_wallet,
                    AppColor.surfaceColor,
                  ),
                ),
                Spacing.w(12),
                Expanded(
                  child: _buildStatCard(
                    'Average Amount',
                    '₹${controller.averageAmount.toStringAsFixed(0)}',
                    Icons.trending_up,
                    AppColor.surfaceColor,
                  ),
                ),
              ],
            ),
          ),

          Spacing.h(12),

          Obx(
            () => Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Top Category',
                    controller.topCategory,
                    Icons.category,
                    AppColor.surfaceColor,
                  ),
                ),
                Spacing.w(12),
                Expanded(
                  child: _buildStatCard(
                    'Category Amount',
                    '₹${controller.topCategoryAmount.toStringAsFixed(0)}',
                    Icons.attach_money,
                    AppColor.surfaceColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: AppPaddings.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: AppRadius.all(8),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 16.sp),
              Spacing.w(4),
              Expanded(
                child: Text(
                  title,
                  style: MyTextTheme.smallBCB.copyWith(
                    color: color.withOpacity(0.9),
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),
          Spacing.h(4),
          Text(
            value,
            style: MyTextTheme.mediumBCB.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ],
      ),
    );
  }
}
