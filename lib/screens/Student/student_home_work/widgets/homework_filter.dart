import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';

class HomeworkFilter extends StatelessWidget {
  final List<String> subjectOptions;
  final List<String> statusOptions;
  final String selectedSubject;
  final String selectedStatus;
  final Function(String) onSubjectChanged;
  final Function(String) onStatusChanged;
  final VoidCallback? onClearFilters;

  const HomeworkFilter({
    Key? key,
    required this.subjectOptions,
    required this.statusOptions,
    required this.selectedSubject,
    required this.selectedStatus,
    required this.onSubjectChanged,
    required this.onStatusChanged,
    this.onClearFilters,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: BorderRadius.circular(12.r),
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
          // Filter header
          Row(
            children: [
              Icon(
                Icons.filter_list_rounded,
                color: AppColor.primaryColor,
                size: 20.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                'Filters',
                style: MyTextTheme.mediumBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              if (onClearFilters != null)
                TextButton(
                  onPressed: onClearFilters,
                  child: Text(
                    'Clear',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: AppColor.primaryColor,
                    ),
                  ),
                ),
            ],
          ),

          SizedBox(height: 16.h),

          // Subject filter
          Text(
            'Subject',
            style: MyTextTheme.smallBCB.copyWith(
              color: AppColor.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              border: Border.all(color: AppColor.borderColor),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value:
                    selectedSubject.isEmpty ||
                        !subjectOptions.contains(selectedSubject)
                    ? 'All'
                    : selectedSubject,
                isExpanded: true,
                items: subjectOptions.map((String subject) {
                  return DropdownMenuItem<String>(
                    value: subject,
                    child: Text(
                      subject,
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.textPrimary,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    onSubjectChanged(newValue);
                  }
                },
              ),
            ),
          ),

          SizedBox(height: 16.h),

          // Status filter
          Text(
            'Status',
            style: MyTextTheme.smallBCB.copyWith(
              color: AppColor.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              border: Border.all(color: AppColor.borderColor),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value:
                    selectedStatus.isEmpty ||
                        !statusOptions.contains(selectedStatus)
                    ? 'All'
                    : selectedStatus,
                isExpanded: true,
                items: statusOptions.map((String status) {
                  return DropdownMenuItem<String>(
                    value: status,
                    child: Text(
                      status,
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.textPrimary,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    onStatusChanged(newValue);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
