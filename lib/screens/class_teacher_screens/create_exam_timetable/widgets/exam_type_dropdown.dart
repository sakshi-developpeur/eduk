import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/exam_timetable_models.dart';
import '../../../../app_manager/common/custom_dropdown.dart';

class ExamTypeDropdown extends StatelessWidget {
  final List<ExamTypeModel> examTypes;
  final ExamTypeModel? selectedExamType;
  final Function(ExamTypeModel?) onChanged;
  final bool isLoading;

  const ExamTypeDropdown({
    super.key,
    required this.examTypes,
    required this.selectedExamType,
    required this.onChanged,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Exam Type *',
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textPrimary,
            fontSize: 14.sp,
          ),
        ),
        Spacing.h(8),
        Container(
          width: double.infinity,
          padding: AppPaddings.symmetric(h: 16, v: 4),
          decoration: BoxDecoration(
            color: AppColor.surfaceColor,
            borderRadius: AppRadius.all(8),
            border: Border.all(color: AppColor.borderColor),
          ),
          child: isLoading
              ? Row(
                  children: [
                    SizedBox(
                      width: 16.w,
                      height: 16.w,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColor.primaryColor,
                      ),
                    ),
                    Spacing.w(12),
                    Text(
                      'Loading exam types...',
                      style: MyTextTheme.mediumBCN.copyWith(
                        color: AppColor.textSecondary,
                      ),
                    ),
                  ],
                )
              : DropdownButton<ExamTypeModel>(
                  value: selectedExamType,
                  hint: Text(
                    'Select Exam Type',
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textSecondary,
                    ),
                  ),
                  isExpanded: true,
                  underline: const SizedBox.shrink(),
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: AppColor.primaryColor,
                  ),
                  items: examTypes.map((examType) {
                    return DropdownMenuItem<ExamTypeModel>(
                      value: examType,
                      child: Text(
                        examType.examType,
                        style: MyTextTheme.mediumBCN.copyWith(
                          color: AppColor.textPrimary,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: onChanged,
                ),
        ),
      ],
    );
  }
}
