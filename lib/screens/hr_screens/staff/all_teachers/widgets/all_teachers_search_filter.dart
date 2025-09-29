import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';

class AllTeachersSearchFilter extends StatelessWidget {
  final String searchQuery;
  final String selectedRole;
  final String selectedGender;
  final String selectedSortBy;
  final List<String> roleOptions;
  final List<String> genderOptions;
  final List<String> sortOptions;
  final Function(String) onSearchChanged;
  final Function(String) onRoleChanged;
  final Function(String) onGenderChanged;
  final Function(String) onSortChanged;
  final VoidCallback onClearFilters;

  const AllTeachersSearchFilter({
    super.key,
    required this.searchQuery,
    required this.selectedRole,
    required this.selectedGender,
    required this.selectedSortBy,
    required this.roleOptions,
    required this.genderOptions,
    required this.sortOptions,
    required this.onSearchChanged,
    required this.onRoleChanged,
    required this.onGenderChanged,
    required this.onSortChanged,
    required this.onClearFilters,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Search & Filter',
                style: MyTextTheme.mediumBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextButton.icon(
                onPressed: onClearFilters,
                icon: Icon(
                  Icons.clear_all_rounded,
                  size: 16.w,
                  color: AppColor.primaryColor,
                ),
                label: Text(
                  'Clear All',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),

          Spacing.h(16),

          // Search bar
          TextFormField(
            initialValue: searchQuery,
            onChanged: onSearchChanged,
            decoration: InputDecoration(
              hintText: 'Search by name, email, or subject...',
              hintStyle: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textSecondary,
              ),
              prefixIcon: Icon(
                Icons.search_rounded,
                color: AppColor.primaryColor,
                size: 20.w,
              ),
              suffixIcon: searchQuery.isNotEmpty
                  ? IconButton(
                      onPressed: () => onSearchChanged(''),
                      icon: Icon(
                        Icons.clear_rounded,
                        color: AppColor.textSecondary,
                        size: 20.w,
                      ),
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: AppRadius.all(8),
                borderSide: BorderSide(color: AppColor.borderColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: AppRadius.all(8),
                borderSide: BorderSide(color: AppColor.borderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: AppRadius.all(8),
                borderSide: BorderSide(color: AppColor.primaryColor, width: 2),
              ),
              contentPadding: AppPaddings.symmetric(h: 16, v: 12),
              filled: true,
              fillColor: AppColor.backgroundColor,
            ),
          ),

          Spacing.h(16),

          // Filter chips
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              // Role filter
              _buildFilterChip(
                'Role: $selectedRole',
                selectedRole != 'All',
                () => _showRoleFilter(context),
                Icons.work_rounded,
              ),
              // Gender filter
              _buildFilterChip(
                'Gender: $selectedGender',
                selectedGender != 'All',
                () => _showGenderFilter(context),
                Icons.person_rounded,
              ),
              // Sort filter
              _buildFilterChip(
                'Sort: $selectedSortBy',
                selectedSortBy != 'Name',
                () => _showSortFilter(context),
                Icons.sort_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(
    String label,
    bool isSelected,
    VoidCallback onTap,
    IconData icon,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.all(20),
      child: Container(
        padding: AppPaddings.symmetric(h: 12, v: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.primaryColor : AppColor.backgroundColor,
          borderRadius: AppRadius.all(20),
          border: Border.all(
            color: isSelected ? AppColor.primaryColor : AppColor.borderColor,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16.w,
              color: isSelected
                  ? AppColor.surfaceColor
                  : AppColor.textSecondary,
            ),
            Spacing.w(6),
            Text(
              label,
              style: MyTextTheme.smallBCB.copyWith(
                color: isSelected
                    ? AppColor.surfaceColor
                    : AppColor.textPrimary,
                fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
              ),
            ),
            if (isSelected) ...[
              Spacing.w(4),
              Icon(
                Icons.close_rounded,
                size: 14.w,
                color: AppColor.surfaceColor,
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showRoleFilter(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColor.surfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (context) => _buildFilterBottomSheet(
        'Select Role',
        roleOptions,
        selectedRole,
        onRoleChanged,
      ),
    );
  }

  void _showGenderFilter(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColor.surfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (context) => _buildFilterBottomSheet(
        'Select Gender',
        genderOptions,
        selectedGender,
        onGenderChanged,
      ),
    );
  }

  void _showSortFilter(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColor.surfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (context) => _buildFilterBottomSheet(
        'Sort By',
        sortOptions,
        selectedSortBy,
        onSortChanged,
      ),
    );
  }

  Widget _buildFilterBottomSheet(
    String title,
    List<String> options,
    String selectedValue,
    Function(String) onChanged,
  ) {
    return Container(
      padding: AppPaddings.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              IconButton(
                onPressed: () => Get.back(),
                icon: Icon(
                  Icons.close_rounded,
                  color: AppColor.textSecondary,
                  size: 24.w,
                ),
              ),
            ],
          ),

          Spacing.h(16),

          // Options list
          ...options
              .map(
                (option) => ListTile(
                  title: Text(
                    option,
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.textPrimary,
                      fontWeight: selectedValue == option
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                  leading: Radio<String>(
                    value: option,
                    groupValue: selectedValue,
                    onChanged: (value) {
                      if (value != null) {
                        onChanged(value);
                        Get.back();
                      }
                    },
                    activeColor: AppColor.primaryColor,
                  ),
                  onTap: () {
                    onChanged(option);
                    Get.back();
                  },
                ),
              )
              .toList(),

          Spacing.h(20),
        ],
      ),
    );
  }
}
