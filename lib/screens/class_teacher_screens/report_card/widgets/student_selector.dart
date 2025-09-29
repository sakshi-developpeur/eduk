import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/report_card_models.dart';

class StudentSelector extends StatelessWidget {
  final List<StudentModel> students;
  final StudentModel? selectedStudent;
  final Function(StudentModel?) onStudentSelected;
  final bool isLoading;

  const StudentSelector({
    super.key,
    required this.students,
    required this.selectedStudent,
    required this.onStudentSelected,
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
                  Icons.person_rounded,
                  color: AppColor.primaryColor,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                'Select Student',
                style: MyTextTheme.largeBCB.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          
          if (students.isEmpty)
            _buildEmptyState()
          else
            _buildStudentList(),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: AppPaddings.all(24),
      decoration: BoxDecoration(
        color: AppColor.backgroundColor,
        borderRadius: AppRadius.all(12),
        border: Border.all(
          color: AppColor.borderColor,
          style: BorderStyle.solid,
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.people_outline_rounded,
            size: 48.sp,
            color: AppColor.textTertiary,
          ),
          SizedBox(height: 12.h),
          Text(
            'No students found',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textSecondary,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'Please select a class and section first',
            style: MyTextTheme.smallBCN.copyWith(
              color: AppColor.textTertiary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStudentList() {
    return Container(
      constraints: BoxConstraints(
        maxHeight: 300.h,
      ),
      decoration: BoxDecoration(
        borderRadius: AppRadius.all(12),
        border: Border.all(
          color: AppColor.borderColor,
        ),
      ),
      child: ListView.separated(
        shrinkWrap: true,
        padding: AppPaddings.all(8),
        itemCount: students.length,
        separatorBuilder: (context, index) => Divider(
          height: 1,
          color: AppColor.dividerColor,
        ),
        itemBuilder: (context, index) {
          final student = students[index];
          final isSelected = selectedStudent?.studentId == student.studentId;
          
          return _buildStudentItem(student, isSelected);
        },
      ),
    );
  }

  Widget _buildStudentItem(StudentModel student, bool isSelected) {
    return InkWell(
      onTap: isLoading ? null : () => onStudentSelected(student),
      borderRadius: AppRadius.all(8),
      child: Container(
        padding: AppPaddings.all(12),
        decoration: BoxDecoration(
          color: isSelected 
              ? AppColor.primaryContainer.withOpacity(0.3)
              : Colors.transparent,
          borderRadius: AppRadius.all(8),
          border: isSelected 
              ? Border.all(
                  color: AppColor.primaryColor,
                  width: 2,
                )
              : null,
        ),
        child: Row(
          children: [
            // Student Avatar
            Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                color: isSelected 
                    ? AppColor.primaryColor 
                    : AppColor.primaryContainer,
                borderRadius: AppRadius.all(20),
              ),
              child: Icon(
                Icons.person_rounded,
                color: isSelected 
                    ? Colors.white 
                    : AppColor.primaryColor,
                size: 20.sp,
              ),
            ),
            
            SizedBox(width: 12.w),
            
            // Student Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    student.fullName,
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: isSelected 
                          ? AppColor.primaryColor 
                          : AppColor.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    'Roll No: ${student.rollNo}',
                    style: MyTextTheme.smallBCN.copyWith(
                      color: AppColor.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            
            // Selection Indicator
            if (isSelected)
              Container(
                width: 24.w,
                height: 24.w,
                decoration: BoxDecoration(
                  color: AppColor.primaryColor,
                  borderRadius: AppRadius.all(12),
                ),
                child: Icon(
                  Icons.check_rounded,
                  color: Colors.white,
                  size: 16.sp,
                ),
              )
            else
              Container(
                width: 24.w,
                height: 24.w,
                decoration: BoxDecoration(
                  color: AppColor.backgroundColor,
                  borderRadius: AppRadius.all(12),
                  border: Border.all(
                    color: AppColor.borderColor,
                    width: 2,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
