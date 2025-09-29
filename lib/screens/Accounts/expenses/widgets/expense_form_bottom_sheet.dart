import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/value/dimension.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../data_modal/expense_models.dart';
import '../controllers/expense_controller.dart';

class ExpenseFormBottomSheet extends StatelessWidget {
  final ExpenseController controller;
  final bool isEditing;
  final int? expenseId;

  const ExpenseFormBottomSheet({
    Key? key,
    required this.controller,
    this.isEditing = false,
    this.expenseId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: Get.height * 0.85),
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
                Icon(
                  isEditing ? Icons.edit : Icons.add,
                  color: AppColor.primaryColor,
                  size: 24.sp,
                ),
                Spacing.w(8),
                Text(
                  isEditing ? 'Edit Expense' : 'Add New Expense',
                  style: MyTextTheme.largeBCB.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Get.back(),
                  icon: Icon(
                    Icons.close,
                    color: AppColor.textSecondary,
                    size: 20.sp,
                  ),
                ),
              ],
            ),
          ),

          // Form
          Flexible(
            child: SingleChildScrollView(
              padding: AppPaddings.horizontal(16),
              child: Column(
                children: [
                  // Expense Name
                  Obx(
                    () => _buildTextField(
                      label: 'Expense Name',
                      hint: 'Enter expense name',
                      value: controller.formData.value.expenseName,
                      onChanged: (value) =>
                          controller.updateFormField('expenseName', value),
                      icon: Icons.receipt,
                    ),
                  ),

                  Spacing.h(16),

                  // Category
                  Obx(
                    () => _buildDropdownField(
                      label: 'Category',
                      hint: 'Select category',
                      value: controller.formData.value.expenseCategory,
                      items: ExpenseCategory.categories,
                      onChanged: (value) =>
                          controller.updateFormField('expenseCategory', value),
                      icon: Icons.category,
                    ),
                  ),

                  Spacing.h(16),

                  // Date
                  Obx(
                    () => _buildDateField(
                      label: 'Expense Date',
                      hint: 'Select date',
                      value: controller.formData.value.expenseDate,
                      onChanged: (value) =>
                          controller.updateFormField('expenseDate', value),
                      icon: Icons.calendar_today,
                    ),
                  ),

                  Spacing.h(16),

                  // Amount
                  Obx(
                    () => _buildTextField(
                      label: 'Amount',
                      hint: 'Enter amount',
                      value: controller.formData.value.amount.toString(),
                      onChanged: (value) {
                        final amount = int.tryParse(value) ?? 0;
                        controller.updateFormField('amount', amount);
                      },
                      icon: Icons.currency_rupee,
                      keyboardType: TextInputType.number,
                    ),
                  ),

                  Spacing.h(16),

                  // Description
                  Obx(
                    () => _buildTextField(
                      label: 'Description',
                      hint: 'Enter description (optional)',
                      value: controller.formData.value.description,
                      onChanged: (value) =>
                          controller.updateFormField('description', value),
                      icon: Icons.description,
                      maxLines: 3,
                    ),
                  ),

                  Spacing.h(16),

                  // Receipt Upload
                  Obx(() => _buildReceiptUploadField()),

                  Spacing.h(24),

                  // Action buttons
                  Obx(
                    () => Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Get.back(),
                            style: OutlinedButton.styleFrom(
                              padding: AppPaddings.symmetric(v: 12),
                              side: BorderSide(color: AppColor.textSecondary),
                              shape: RoundedRectangleBorder(
                                borderRadius: AppRadius.all(8),
                              ),
                            ),
                            child: Text(
                              'Cancel',
                              style: MyTextTheme.mediumBCB.copyWith(
                                color: AppColor.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        Spacing.w(12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: controller.isFormValid.value
                                ? () {
                                    if (isEditing && expenseId != null) {
                                      controller.updateExpense(expenseId!);
                                    } else {
                                      controller.addExpense();
                                    }
                                  }
                                : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColor.primaryColor,
                              padding: AppPaddings.symmetric(v: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: AppRadius.all(8),
                              ),
                            ),
                            child:
                                controller.isAddingExpense.value ||
                                    controller.isUpdatingExpense.value
                                ? SizedBox(
                                    width: 20.w,
                                    height: 20.h,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        AppColor.surfaceColor,
                                      ),
                                    ),
                                  )
                                : Text(
                                    isEditing
                                        ? 'Update Expense'
                                        : 'Add Expense',
                                    style: MyTextTheme.mediumBCB.copyWith(
                                      color: AppColor.surfaceColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Spacing.h(16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    required String value,
    required Function(String) onChanged,
    required IconData icon,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.w600),
        ),
        Spacing.h(8),
        TextField(
          onChanged: onChanged,
          controller: TextEditingController(text: value)
            ..selection = TextSelection.collapsed(offset: value.length),
          keyboardType: keyboardType,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
            ),
            prefixIcon: Icon(icon, color: AppColor.primaryColor, size: 20.sp),
            border: OutlineInputBorder(
              borderRadius: AppRadius.all(8),
              borderSide: BorderSide(
                color: AppColor.textSecondary.withOpacity(0.3),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppRadius.all(8),
              borderSide: BorderSide(
                color: AppColor.textSecondary.withOpacity(0.3),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppRadius.all(8),
              borderSide: BorderSide(color: AppColor.primaryColor),
            ),
            filled: true,
            fillColor: AppColor.backgroundColor,
            contentPadding: AppPaddings.symmetric(h: 12, v: 12),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String hint,
    required String value,
    required List<String> items,
    required Function(String) onChanged,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.w600),
        ),
        Spacing.h(8),
        DropdownButtonFormField<String>(
          value: value.isNotEmpty ? value : null,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
            ),
            prefixIcon: Icon(icon, color: AppColor.primaryColor, size: 20.sp),
            border: OutlineInputBorder(
              borderRadius: AppRadius.all(8),
              borderSide: BorderSide(
                color: AppColor.textSecondary.withOpacity(0.3),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppRadius.all(8),
              borderSide: BorderSide(
                color: AppColor.textSecondary.withOpacity(0.3),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppRadius.all(8),
              borderSide: BorderSide(color: AppColor.primaryColor),
            ),
            filled: true,
            fillColor: AppColor.backgroundColor,
            contentPadding: AppPaddings.symmetric(h: 12, v: 8),
          ),
          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: MyTextTheme.mediumBCB.copyWith(
                  color: AppColor.textPrimary,
                ),
              ),
            );
          }).toList(),
          onChanged: (String? newValue) {
            if (newValue != null) {
              onChanged(newValue);
            }
          },
        ),
      ],
    );
  }

  Widget _buildDateField({
    required String label,
    required String hint,
    required String value,
    required Function(String) onChanged,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.w600),
        ),
        Spacing.h(8),
        InkWell(
          onTap: () async {
            final date = await showDatePicker(
              context: Get.context!,
              initialDate: value.isNotEmpty
                  ? DateTime.parse(value)
                  : DateTime.now(),
              firstDate: DateTime(2020),
              lastDate: DateTime.now().add(const Duration(days: 365)),
            );
            if (date != null) {
              onChanged(date.toIso8601String().split('T')[0]);
            }
          },
          child: Container(
            padding: AppPaddings.symmetric(h: 12, v: 12),
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColor.textSecondary.withOpacity(0.3),
              ),
              borderRadius: AppRadius.all(8),
              color: AppColor.backgroundColor,
            ),
            child: Row(
              children: [
                Icon(icon, color: AppColor.primaryColor, size: 20.sp),
                Spacing.w(12),
                Expanded(
                  child: Text(
                    value.isNotEmpty ? value : hint,
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: value.isNotEmpty
                          ? AppColor.textPrimary
                          : AppColor.textSecondary,
                    ),
                  ),
                ),
                Icon(
                  Icons.calendar_today,
                  color: AppColor.textSecondary,
                  size: 16.sp,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildReceiptUploadField() {
    final hasFile = controller.formData.value.receiptFile != null;
    final fileName =
        controller.formData.value.receiptFile?.path.split('/').last ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Receipt Upload',
          style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.w600),
        ),
        Spacing.h(8),
        Container(
          padding: AppPaddings.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: AppColor.textSecondary.withOpacity(0.3)),
            borderRadius: AppRadius.all(8),
            color: AppColor.backgroundColor,
          ),
          child: Column(
            children: [
              if (hasFile) ...[
                // File selected
                Row(
                  children: [
                    Icon(
                      Icons.attach_file,
                      color: AppColor.primaryColor,
                      size: 20.sp,
                    ),
                    Spacing.w(8),
                    Expanded(
                      child: Text(
                        fileName,
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.textPrimary,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    IconButton(
                      onPressed: controller.removeReceiptFile,
                      icon: Icon(
                        Icons.close,
                        color: AppColor.errorColor,
                        size: 20.sp,
                      ),
                    ),
                  ],
                ),
              ] else ...[
                // No file selected
                InkWell(
                  onTap: controller.pickReceiptFile,
                  child: Container(
                    padding: AppPaddings.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColor.primaryColor.withOpacity(0.3),
                        style: BorderStyle.solid,
                      ),
                      borderRadius: AppRadius.all(8),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.cloud_upload,
                          color: AppColor.primaryColor,
                          size: 32.sp,
                        ),
                        Spacing.h(8),
                        Text(
                          'Tap to upload receipt',
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacing.h(4),
                        Text(
                          'JPG, PNG, PDF (Max 5MB)',
                          style: MyTextTheme.smallBCB.copyWith(
                            color: AppColor.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
