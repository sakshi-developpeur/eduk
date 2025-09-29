import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../core/value/dimension.dart';
import '../controllers/leave_manager_controller.dart';

class LeaveManagerSearchFilter extends StatelessWidget {
  final LeaveManagerController controller;

  const LeaveManagerSearchFilter({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppMargin.symmetric(h: 16, v: 8),
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Search bar
          _buildSearchBar(),

          Spacing.h(16),

          // Filter chips
          _buildFilterChips(),

          Spacing.h(12),

          // Sort options
          _buildSortOptions(),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      onChanged: controller.searchLeaves,
      decoration: InputDecoration(
        hintText: 'Search by teacher name, reason, or leave type...',
        hintStyle: MyTextTheme.mediumBCN.copyWith(
          color: AppColor.textSecondary,
        ),
        prefixIcon: Icon(
          Icons.search_rounded,
          color: AppColor.textSecondary,
          size: 20.w,
        ),
        suffixIcon: Obx(
          () => controller.searchQuery.value.isNotEmpty
              ? IconButton(
                  onPressed: () {
                    controller.searchQuery.value = '';
                    controller.searchLeaves('');
                  },
                  icon: Icon(
                    Icons.clear_rounded,
                    color: AppColor.textSecondary,
                    size: 20.w,
                  ),
                )
              : const SizedBox.shrink(),
        ),
        filled: true,
        fillColor: AppColor.backgroundColor,
        border: OutlineInputBorder(
          borderRadius: AppRadius.all(8),
          borderSide: BorderSide(color: AppColor.borderColor, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.all(8),
          borderSide: BorderSide(color: AppColor.borderColor, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.all(8),
          borderSide: BorderSide(color: AppColor.primaryColor, width: 2),
        ),
        contentPadding: AppPaddings.symmetric(h: 16, v: 12),
      ),
    );
  }

  Widget _buildFilterChips() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Filter by Status',
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
        Spacing.h(8),
        Obx(
          () => Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: controller.statusOptions.map((status) {
              final isSelected = controller.selectedStatus.value == status;
              return FilterChip(
                label: Text(
                  status,
                  style: MyTextTheme.smallBCB.copyWith(
                    color: isSelected
                        ? AppColor.surfaceColor
                        : AppColor.textPrimary,
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),
                selected: isSelected,
                onSelected: (selected) {
                  controller.filterByStatus(status);
                },
                backgroundColor: AppColor.backgroundColor,
                selectedColor: AppColor.primaryColor,
                checkmarkColor: AppColor.surfaceColor,
                side: BorderSide(
                  color: isSelected
                      ? AppColor.primaryColor
                      : AppColor.borderColor,
                  width: 1,
                ),
                shape: RoundedRectangleBorder(borderRadius: AppRadius.all(20)),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildSortOptions() {
    return Row(
      children: [
        Icon(Icons.sort_rounded, color: AppColor.textSecondary, size: 18.w),
        Spacing.w(8),
        Text(
          'Sort by:',
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
        Spacing.w(12),
        Expanded(
          child: Obx(
            () => DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: controller.selectedSortBy.value,
                isExpanded: true,
                items: controller.sortOptions.map((String sortBy) {
                  return DropdownMenuItem<String>(
                    value: sortBy,
                    child: Text(
                      sortBy,
                      style: MyTextTheme.mediumBCN.copyWith(
                        color: AppColor.textPrimary,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    controller.sortLeaves(newValue);
                  }
                },
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: AppColor.textSecondary,
                  size: 20.w,
                ),
              ),
            ),
          ),
        ),
        Spacing.w(8),
        GestureDetector(
          onTap: controller.clearFilters,
          child: Container(
            padding: AppPaddings.all(8),
            decoration: BoxDecoration(
              color: AppColor.backgroundColor,
              borderRadius: AppRadius.all(6),
              border: Border.all(color: AppColor.borderColor, width: 1),
            ),
            child: Icon(
              Icons.clear_all_rounded,
              color: AppColor.textSecondary,
              size: 18.w,
            ),
          ),
        ),
      ],
    );
  }
}
