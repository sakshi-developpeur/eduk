import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/value/dimension.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../controllers/expense_controller.dart';

class ExpenseSearchFilter extends StatelessWidget {
  final ExpenseController controller;

  const ExpenseSearchFilter({Key? key, required this.controller})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppMargin.horizontal(16),
      child: Column(
        children: [
          // Search bar
          Container(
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
            child: TextField(
              onChanged: controller.searchExpenses,
              decoration: InputDecoration(
                hintText:
                    'Search expenses by name, category, or description...',
                hintStyle: MyTextTheme.mediumBCN.copyWith(
                  color: AppColor.textSecondary,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: AppColor.primaryColor,
                  size: 20.sp,
                ),
                suffixIcon: Obx(
                  () => controller.searchQuery.value.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            controller.searchQuery.value = '';
                            controller.searchExpenses('');
                          },
                          icon: Icon(
                            Icons.clear,
                            color: AppColor.textSecondary,
                            size: 20.sp,
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
                border: OutlineInputBorder(
                  borderRadius: AppRadius.all(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: AppColor.surfaceColor,
                contentPadding: AppPaddings.symmetric(h: 16, v: 12),
              ),
            ),
          ),

          Spacing.h(12),

          // Filter and sort row
          Row(
            children: [
              // Category filter
              Expanded(
                child: Obx(
                  () => DropdownButtonFormField<String>(
                    value: controller.selectedCategory.value,
                    decoration: InputDecoration(
                      hintText: 'Category',
                      hintStyle: MyTextTheme.mediumBCN.copyWith(
                        color: AppColor.textSecondary,
                      ),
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
                      fillColor: AppColor.surfaceColor,
                      contentPadding: AppPaddings.symmetric(h: 12, v: 8),
                    ),
                    items: controller.availableCategories.map((category) {
                      return DropdownMenuItem<String>(
                        value: category,
                        child: Text(
                          category,
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.textPrimary,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      );
                    }).toList(),
                    onChanged: (String? category) {
                      if (category != null) {
                        controller.filterByCategory(category);
                      }
                    },
                  ),
                ),
              ),

              Spacing.w(12),

              // Sort filter
              Expanded(
                child: Obx(
                  () => DropdownButtonFormField<String>(
                    value: controller.selectedSortBy.value,
                    decoration: InputDecoration(
                      hintText: 'Sort by',
                      hintStyle: MyTextTheme.mediumBCN.copyWith(
                        color: AppColor.textSecondary,
                      ),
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
                      fillColor: AppColor.surfaceColor,
                      contentPadding: AppPaddings.symmetric(h: 12, v: 8),
                    ),
                    items: controller.sortOptions.map((sort) {
                      return DropdownMenuItem<String>(
                        value: sort,
                        child: Text(
                          sort,
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.textPrimary,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      );
                    }).toList(),
                    onChanged: (String? sort) {
                      if (sort != null) {
                        controller.sortExpenses(sort);
                      }
                    },
                  ),
                ),
              ),
            ],
          ),

          Spacing.h(8),

          // Results count and clear filters
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Showing ${controller.filteredExpensesCount} of ${controller.totalExpensesCount} expenses',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.textSecondary,
                  ),
                ),
                if (controller.searchQuery.value.isNotEmpty ||
                    controller.selectedCategory.value != 'All' ||
                    controller.selectedSortBy.value != 'Date')
                  TextButton(
                    onPressed: controller.clearFilters,
                    child: Text(
                      'Clear Filters',
                      style: MyTextTheme.smallBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
