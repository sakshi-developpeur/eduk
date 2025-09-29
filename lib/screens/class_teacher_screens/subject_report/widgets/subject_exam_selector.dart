import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/report_card_models.dart';

class SubjectExamSelector extends StatelessWidget {
  final List<SubjectModel> subjects;
  final List<ExamTypeModel> examTypes;
  final SubjectModel? selectedSubject;
  final ExamTypeModel? selectedExam;
  final Function(SubjectModel?) onSubjectSelected;
  final Function(ExamTypeModel?) onExamSelected;
  final bool isLoading;

  const SubjectExamSelector({
    super.key,
    required this.subjects,
    required this.examTypes,
    required this.selectedSubject,
    required this.selectedExam,
    required this.onSubjectSelected,
    required this.onExamSelected,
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
                  color: AppColor.secondaryContainer,
                  borderRadius: AppRadius.all(8),
                ),
                child: Icon(
                  Icons.subject_rounded,
                  color: AppColor.secondaryColor,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                'Subject & Exam',
                style: MyTextTheme.largeBCB.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          
          // Subject and Exam Dropdowns
          Row(
            children: [
              // Subject Dropdown
              Expanded(
                child: _buildDropdown<SubjectModel>(
                  label: 'Subject',
                  value: selectedSubject,
                  items: subjects,
                  onChanged: onSubjectSelected,
                  itemBuilder: (subjectModel) => Text(subjectModel.subjectName),
                  isLoading: isLoading,
                ),
              ),
              
              SizedBox(width: 16.w),
              
              // Exam Dropdown
              Expanded(
                child: _buildDropdown<ExamTypeModel>(
                  label: 'Exam',
                  value: selectedExam,
                  items: examTypes,
                  onChanged: onExamSelected,
                  itemBuilder: (examModel) => Text(examModel.examType),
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
