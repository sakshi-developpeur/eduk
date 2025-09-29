import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/value/dimension.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../controllers/teacher_salary_controller.dart';

class TeacherSalarySearchFilter extends StatelessWidget {
  final TeacherSalaryController controller;

  const TeacherSalarySearchFilter({Key? key, required this.controller})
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
              onChanged: controller.searchTeachers,
              decoration: InputDecoration(
                hintText: 'Search teachers by name, code, or subject...',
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
                            controller.searchTeachers('');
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

          // Filter chips
          Obx(
            () => SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: controller.filterOptions.map((filter) {
                  final isSelected = controller.selectedFilter.value == filter;
                  return Container(
                    margin: AppMargin.only(right: 8),
                    child: FilterChip(
                      label: Text(
                        filter,
                        style: MyTextTheme.smallBCB.copyWith(
                          color: isSelected
                              ? AppColor.surfaceColor
                              : AppColor.primaryColor,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                      selected: isSelected,
                      onSelected: (selected) {
                        controller.filterTeachers(filter);
                      },
                      backgroundColor: AppColor.surfaceColor,
                      selectedColor: AppColor.primaryColor,
                      checkmarkColor: AppColor.surfaceColor,
                      side: BorderSide(
                        color: isSelected
                            ? AppColor.primaryColor
                            : AppColor.textSecondary.withOpacity(0.3),
                        width: 1,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: AppRadius.all(20),
                      ),
                      padding: AppPaddings.symmetric(h: 12, v: 4),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          Spacing.h(8),

          // Results count
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Showing ${controller.filteredTeachers.length} of ${controller.teachers.length} teachers',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.textSecondary,
                  ),
                ),
                if (controller.searchQuery.value.isNotEmpty ||
                    controller.selectedFilter.value != 'All')
                  TextButton(
                    onPressed: () {
                      controller.searchQuery.value = '';
                      controller.selectedFilter.value = 'All';
                      controller.filterTeachers('All');
                    },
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
