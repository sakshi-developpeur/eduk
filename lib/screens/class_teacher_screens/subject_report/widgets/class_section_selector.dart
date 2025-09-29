import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/student_registration_models.dart';

class ClassSectionSelector extends StatelessWidget {
  final List<ClassModel> classes;
  final List<SectionModel> sections;
  final ClassModel? selectedClass;
  final SectionModel? selectedSection;
  final Function(ClassModel?) onClassSelected;
  final Function(SectionModel?) onSectionSelected;
  final bool isLoading;

  const ClassSectionSelector({
    super.key,
    required this.classes,
    required this.sections,
    required this.selectedClass,
    required this.selectedSection,
    required this.onClassSelected,
    required this.onSectionSelected,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: AppPaddings.all(8),
                decoration: BoxDecoration(
                  color: AppColor.primaryContainer,
                  borderRadius: AppRadius.all(8),
                ),
                child: Icon(
                  Icons.school_rounded,
                  color: AppColor.primaryColor,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                'Class & Section',
                style: MyTextTheme.largeBCB.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          
          // Class and Section Dropdowns
          Row(
            children: [
              // Class Dropdown
              Expanded(
                child: _buildDropdown<ClassModel>(
                  label: 'Class',
                  value: selectedClass,
                  items: classes,
                  onChanged: onClassSelected,
                  itemBuilder: (classModel) => Text(classModel.className),
                  isLoading: isLoading,
                ),
              ),
              
              SizedBox(width: 16.w),
              
              // Section Dropdown
              Expanded(
                child: _buildDropdown<SectionModel>(
                  label: 'Section',
                  value: selectedSection,
                  items: sections,
                  onChanged: onSectionSelected,
                  itemBuilder: (sectionModel) => Text(sectionModel.sectionName),
                  isLoading: isLoading,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown<T>({
    required String label,
    required T? value,
    required List<T> items,
    required Function(T?) onChanged,
    required Widget Function(T) itemBuilder,
    required bool isLoading,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          width: double.infinity,
          padding: AppPaddings.symmetric(h: 12, v: 4),
          decoration: BoxDecoration(
            color: AppColor.backgroundColor,
            borderRadius: AppRadius.all(8),
            border: Border.all(
              color: AppColor.borderColor,
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              value: value,
              isExpanded: true,
              hint: Text(
                'Select $label',
                style: MyTextTheme.mediumBCN.copyWith(
                  color: AppColor.textHint,
                ),
              ),
              items: items.map((item) {
                return DropdownMenuItem<T>(
                  value: item,
                  child: itemBuilder(item),
                );
              }).toList(),
              onChanged: isLoading ? null : onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
