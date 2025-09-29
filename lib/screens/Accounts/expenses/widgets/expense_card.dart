import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/value/dimension.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../data_modal/expense_models.dart';

class ExpenseCard extends StatelessWidget {
  final ExpenseModel expense;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ExpenseCard({
    Key? key,
    required this.expense,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppMargin.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.textPrimary.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.all(12),
          child: Padding(
            padding: AppPaddings.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row
                Row(
                  children: [
                    // Icon
                    Container(
                      padding: AppPaddings.all(10),
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor.withOpacity(0.1),
                        borderRadius: AppRadius.all(8),
                      ),
                      child: Icon(
                        Icons.receipt,
                        color: AppColor.primaryColor,
                        size: 20.sp,
                      ),
                    ),
                    Spacing.w(12),

                    // Title and category
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            expense.nameDisplay,
                            style: MyTextTheme.mediumBCB.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                          Spacing.h(2),
                          Text(
                            expense.categoryDisplay,
                            style: MyTextTheme.smallBCB.copyWith(
                              color: AppColor.primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ],
                      ),
                    ),

                    // Amount
                    Text(
                      expense.formattedAmount,
                      style: MyTextTheme.largeBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                Spacing.h(12),

                // Details row
                Row(
                  children: [
                    // Date
                    Expanded(
                      child: _buildInfoItem(
                        Icons.calendar_today,
                        'Date',
                        expense.formattedDate,
                      ),
                    ),
                    Spacing.w(12),

                    // Receipt status
                    Expanded(
                      child: _buildInfoItem(
                        expense.hasReceipt
                            ? Icons.attach_file
                            : Icons.attach_file_outlined,
                        'Receipt',
                        expense.hasReceipt ? 'Available' : 'Not Available',
                      ),
                    ),
                  ],
                ),

                // Description
                if (expense.description.isNotEmpty) ...[
                  Spacing.h(8),
                  Container(
                    width: double.infinity,
                    padding: AppPaddings.all(8),
                    decoration: BoxDecoration(
                      color: AppColor.backgroundColor,
                      borderRadius: AppRadius.all(6),
                    ),
                    child: Text(
                      expense.descriptionDisplay,
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.textSecondary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],

                Spacing.h(12),

                // Action buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton.icon(
                      onPressed: onEdit,
                      icon: Icon(
                        Icons.edit,
                        size: 16.sp,
                        color: AppColor.primaryColor,
                      ),
                      label: Text(
                        'Edit',
                        style: MyTextTheme.smallBCB.copyWith(
                          color: AppColor.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Spacing.w(8),
                    TextButton.icon(
                      onPressed: onDelete,
                      icon: Icon(
                        Icons.delete,
                        size: 16.sp,
                        color: AppColor.errorColor,
                      ),
                      label: Text(
                        'Delete',
                        style: MyTextTheme.smallBCB.copyWith(
                          color: AppColor.errorColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 14.sp, color: AppColor.textSecondary),
        Spacing.w(4),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: MyTextTheme.smallBCB.copyWith(
                  color: AppColor.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              Text(
                value,
                style: MyTextTheme.smallBCB.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
