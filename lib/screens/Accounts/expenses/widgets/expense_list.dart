import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/value/dimension.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../controllers/expense_controller.dart';
import '../../../../data_modal/expense_models.dart';
import 'expense_card.dart';
import 'expense_form_bottom_sheet.dart';

class ExpenseList extends StatelessWidget {
  final ExpenseController controller;

  const ExpenseList({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.filteredExpenses.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.search_off,
                size: 64.sp,
                color: AppColor.textSecondary.withOpacity(0.5),
              ),
              Spacing.h(16),
              Text(
                'No expenses found',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Spacing.h(8),
              Text(
                'Try adjusting your search or filter criteria',
                style: MyTextTheme.mediumBCN.copyWith(
                  color: AppColor.textSecondary,
                ),
              ),
            ],
          ),
        );
      }

      return Column(
        children: [
          // Results count header
          Container(
            width: double.infinity,
            padding: AppPaddings.all(16),
            color: AppColor.backgroundColor,
            child: Text(
              'Showing ${controller.filteredExpensesCount} of ${controller.totalExpensesCount} expenses',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          // Expense list
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: AppPaddings.horizontal(16),
            itemCount: controller.filteredExpenses.length,
            itemBuilder: (context, index) {
              final expense = controller.filteredExpenses[index];
              return ExpenseCard(
                expense: expense,
                onTap: () => _showExpenseDetails(expense),
                onEdit: () => _editExpense(expense),
                onDelete: () => _deleteExpense(expense),
              );
            },
          ),
        ],
      );
    });
  }

  void _showExpenseDetails(ExpenseModel expense) {
    Get.bottomSheet(
      Container(
        constraints: BoxConstraints(maxHeight: Get.height * 0.7),
        decoration: BoxDecoration(
          color: AppColor.surfaceColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              margin: AppMargin.only(top: 8),
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColor.textSecondary.withOpacity(0.3),
                borderRadius: AppRadius.all(2),
              ),
            ),

            // Header
            Container(
              padding: AppPaddings.all(16),
              child: Row(
                children: [
                  Container(
                    padding: AppPaddings.all(12),
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor.withOpacity(0.1),
                      borderRadius: AppRadius.all(12),
                    ),
                    child: Icon(
                      Icons.receipt,
                      color: AppColor.primaryColor,
                      size: 24.sp,
                    ),
                  ),
                  Spacing.w(12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          expense.nameDisplay,
                          style: MyTextTheme.largeBCB.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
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
                  Text(
                    expense.formattedAmount,
                    style: MyTextTheme.largeBCB.copyWith(
                      color: AppColor.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Details
            Flexible(
              child: SingleChildScrollView(
                padding: AppPaddings.horizontal(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailSection('Expense Information', [
                      _buildDetailRow('Date', expense.formattedDate),
                      _buildDetailRow('Amount', expense.formattedAmount),
                      _buildDetailRow('Category', expense.categoryDisplay),
                      _buildDetailRow(
                        'Description',
                        expense.descriptionDisplay,
                      ),
                      if (expense.hasReceipt)
                        _buildDetailRow('Receipt', 'Available'),
                    ]),

                    Spacing.h(16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void _editExpense(ExpenseModel expense) {
    controller.setFormDataForEdit(expense);
    Get.bottomSheet(
      ExpenseFormBottomSheet(
        controller: controller,
        isEditing: true,
        expenseId: expense.addExpenseId,
      ),
      isScrollControlled: true,
    );
  }

  void _deleteExpense(ExpenseModel expense) {
    Get.dialog(
      AlertDialog(
        title: Text(
          'Delete Expense',
          style: MyTextTheme.largeBCB.copyWith(fontWeight: FontWeight.bold),
        ),
        content: Text(
          'Are you sure you want to delete "${expense.nameDisplay}"?',
          style: MyTextTheme.mediumBCN,
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Cancel',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textSecondary,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              controller.deleteExpense(expense.addExpenseId);
            },
            child: Text(
              'Delete',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.errorColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailSection(String title, List<Widget> children) {
    return Container(
      margin: AppMargin.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: MyTextTheme.mediumBCB.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColor.primaryColor,
            ),
          ),
          Spacing.h(8),
          Container(
            padding: AppPaddings.all(12),
            decoration: BoxDecoration(
              color: AppColor.backgroundColor,
              borderRadius: AppRadius.all(8),
            ),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: AppPaddings.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100.w,
            child: Text(
              label,
              style: MyTextTheme.smallBCB.copyWith(
                color: AppColor.textSecondary,
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: MyTextTheme.smallBCB.copyWith(fontWeight: FontWeight.w600),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}
