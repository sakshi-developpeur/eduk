import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/report_card_models.dart';

class ExamDateSelector extends StatelessWidget {
  final List<ExamTypeModel> examTypes;
  final ExamTypeModel? selectedExam;
  final DateTime selectedDate;
  final Function(ExamTypeModel?) onExamSelected;
  final Function(DateTime) onDateSelected;
  final bool isLoading;

  const ExamDateSelector({
    super.key,
    required this.examTypes,
    required this.selectedExam,
    required this.selectedDate,
    required this.onExamSelected,
    required this.onDateSelected,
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
                  color: AppColor.accentContainer,
                  borderRadius: AppRadius.all(8),
                ),
                child: Icon(
                  Icons.quiz_rounded,
                  color: AppColor.accentColor,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                'Exam & Date',
                style: MyTextTheme.largeBCB.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          
          // Responsive layout
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth < 600) {
                // Mobile layout - stacked
                return Column(
                  children: [
                    _buildExamDropdown(),
                    SizedBox(height: 16.h),
                    _buildDateSelector(context),
                  ],
                );
              } else {
                // Tablet/Desktop layout - side by side
                return Row(
                  children: [
                    Expanded(child: _buildExamDropdown()),
                    SizedBox(width: 16.w),
                    Expanded(child: _buildDateSelector(context)),
                  ],
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildExamDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Exam Type',
          style: MyTextTheme.mediumBCB.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColor.textPrimary,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          decoration: BoxDecoration(
            borderRadius: AppRadius.all(12),
            border: Border.all(
              color: selectedExam != null 
                  ? AppColor.primaryColor 
                  : AppColor.borderColor,
              width: selectedExam != null ? 2 : 1,
            ),
          ),
          child: DropdownButtonFormField<ExamTypeModel>(
            value: selectedExam,
            decoration: InputDecoration(
              hintText: 'Select exam type',
              hintStyle: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textHint,
              ),
              prefixIcon: Icon(
                Icons.assignment_rounded,
                color: AppColor.primaryColor,
                size: 20.sp,
              ),
              border: InputBorder.none,
              contentPadding: AppPaddings.symmetric(h: 16, v: 12),
            ),
            items: examTypes.map((examType) {
              return DropdownMenuItem<ExamTypeModel>(
                value: examType,
                child: Text(
                  examType.examType,
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.textPrimary,
                  ),
                ),
              );
            }).toList(),
            onChanged: isLoading ? null : onExamSelected,
            icon: Icon(
              Icons.keyboard_arrow_down_rounded,
              color: AppColor.primaryColor,
            ),
            dropdownColor: AppColor.surfaceColor,
            isExpanded: true,
          ),
        ),
      ],
    );
  }

  Widget _buildDateSelector(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Result Date',
          style: MyTextTheme.mediumBCB.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColor.textPrimary,
          ),
        ),
        SizedBox(height: 8.h),
        GestureDetector(
          onTap: () => _selectDate(context),
          child: Container(
            width: double.infinity,
            padding: AppPaddings.symmetric(h: 16, v: 12),
            decoration: BoxDecoration(
              borderRadius: AppRadius.all(12),
              border: Border.all(
                color: AppColor.borderColor,
                width: 1,
              ),
              color: AppColor.backgroundColor,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.calendar_today_rounded,
                  color: AppColor.primaryColor,
                  size: 20.sp,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    _formatDate(selectedDate),
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.textPrimary,
                    ),
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: AppColor.primaryColor,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColor.primaryColor,
              onPrimary: Colors.white,
              surface: AppColor.surfaceColor,
              onSurface: AppColor.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    
    if (picked != null && picked != selectedDate) {
      onDateSelected(picked);
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}-${date.month.toString().padLeft(2, '0')}-${date.year}';
  }
}
