import 'package:flutter/material.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../app_manager/my_text_field.dart';
import '../../../../app_manager/common/custom_dropdown.dart';
import '../controllers/notice_controller.dart';

class NoticeSearchFilter extends StatelessWidget {
  final NoticeController controller;

  const NoticeSearchFilter({Key? key, required this.controller})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppMargin.symmetric(h: 16),
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Search Field
          MyTextField(
            hintText: 'Search notices...',
            prefixIcon: Icon(Icons.search, color: AppColor.primaryColor),
            onChanged: (value) => controller.searchNotices(value ?? ''),
          ),

          Spacing.h(16),

          // Filter Row
          Row(
            children: [
              // Status Filter
              Expanded(
                child: CustomDropdown<String>(
                  label: 'Filter by Status',
                  value: controller.selectedStatus.value.isNotEmpty
                      ? controller.selectedStatus.value
                      : null,
                  items: controller.statusOptions
                      .map(
                        (status) => DropdownMenuItem(
                          value: status,
                          child: Text(status),
                        ),
                      )
                      .toList(),
                  onChanged: (value) =>
                      controller.filterByStatus(value ?? 'All'),
                ),
              ),

              Spacing.w(12),

              // Sort Filter
              Expanded(
                child: CustomDropdown<String>(
                  label: 'Sort by',
                  value: controller.selectedSortBy.value.isNotEmpty
                      ? controller.selectedSortBy.value
                      : null,
                  items: controller.sortOptions
                      .map(
                        (sort) =>
                            DropdownMenuItem(value: sort, child: Text(sort)),
                      )
                      .toList(),
                  onChanged: (value) => controller.sortNotices(value ?? 'Date'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
