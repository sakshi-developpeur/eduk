import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/subject_report_models.dart';

class StudentMarksTable extends StatelessWidget {
  final List<StudentMarksData> studentMarks;
  final Map<int, TextEditingController> marksControllers;
  final Function(int, String) onMarksChanged;
  final int totalMarks;

  const StudentMarksTable({
    super.key,
    required this.studentMarks,
    required this.marksControllers,
    required this.onMarksChanged,
    required this.totalMarks,
  });

  @override
  Widget build(BuildContext context) {
    if (studentMarks.isEmpty) {
      return _buildEmptyState();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth > 600;
        final isMobile = constraints.maxWidth < 400;
        
        return Container(
          decoration: BoxDecoration(
            borderRadius: AppRadius.all(12),
            border: Border.all(
              color: AppColor.borderColor,
            ),
          ),
          child: Column(
            children: [
              // Table Header
              _buildTableHeader(isTablet, isMobile),
              
              // Table Body
              _buildTableBody(isTablet, isMobile),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: AppPaddings.all(32),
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
            Icons.people_rounded,
            size: 48.sp,
            color: AppColor.textTertiary,
          ),
          SizedBox(height: 12.h),
          Text(
            'No students available',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textSecondary,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'Please select a class and section to view students',
            style: MyTextTheme.smallBCN.copyWith(
              color: AppColor.textTertiary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader(bool isTablet, bool isMobile) {
    return Container(
      padding: AppPaddings.symmetric(
        h: isMobile ? 8 : 16, 
        v: isMobile ? 8 : 12
      ),
      decoration: BoxDecoration(
        color: AppColor.primaryContainer,
        borderRadius: AppRadius.only(
          topLeft: 12,
          topRight: 12,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: isTablet ? 1 : 1,
            child: Text(
              'S.No.',
              style: MyTextTheme.mediumBCB.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColor.primaryColor,
                fontSize: isMobile ? 12.sp : 14.sp,
              ),
            ),
          ),
          Expanded(
            flex: isTablet ? 3 : 2,
            child: Text(
              'Student Name',
              style: MyTextTheme.mediumBCB.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColor.primaryColor,
                fontSize: isMobile ? 12.sp : 14.sp,
              ),
            ),
          ),
          Expanded(
            flex: isTablet ? 2 : 2,
            child: Text(
              'Marks (/$totalMarks)',
              style: MyTextTheme.mediumBCB.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColor.primaryColor,
                fontSize: isMobile ? 12.sp : 14.sp,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: isTablet ? 2 : 2,
            child: Text(
              'Grade',
              style: MyTextTheme.mediumBCB.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColor.primaryColor,
                fontSize: isMobile ? 12.sp : 14.sp,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableBody(bool isTablet, bool isMobile) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: studentMarks.length,
      separatorBuilder: (context, index) => Divider(
        height: 1,
        color: AppColor.dividerColor,
      ),
      itemBuilder: (context, index) {
        final studentMark = studentMarks[index];
        return _buildStudentRow(studentMark, index + 1, isTablet, isMobile);
      },
    );
  }

  Widget _buildStudentRow(StudentMarksData studentMark, int serialNumber, bool isTablet, bool isMobile) {
    final controller = marksControllers[studentMark.studentId];
    final grade = studentMark.grade ?? '-';
    final gradeColor = grade != '-' 
        ? GradeCalculator.getGradeColor(grade)
        : AppColor.textTertiary;

    return Container(
      padding: AppPaddings.symmetric(
        h: isMobile ? 8 : 16, 
        v: isMobile ? 8 : 12
      ),
      color: serialNumber % 2 == 0 
          ? AppColor.surfaceColor 
          : AppColor.backgroundColor,
      child: Row(
        children: [
          // Serial Number
          Expanded(
            flex: isTablet ? 1 : 1,
            child: Text(
              '$serialNumber',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: isMobile ? 12.sp : 14.sp,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          // Student Name
          Expanded(
            flex: isTablet ? 3 : 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  studentMark.studentName,
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: isMobile ? 12.sp : 14.sp,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          
          
          // Marks Input
          Expanded(
            flex: isTablet ? 2 : 2,
            child: Container(
              margin: AppPaddings.symmetric(h: isMobile ? 2 : 4),
              child: TextFormField(
                controller: controller,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(3),
                ],
                textAlign: TextAlign.center,
                style: MyTextTheme.mediumBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.w600,
                  fontSize: isMobile ? 12.sp : 14.sp,
                ),
                decoration: InputDecoration(
                  hintText: '0',
                  hintStyle: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textHint,
                    fontSize: isMobile ? 12.sp : 14.sp,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: AppRadius.all(8),
                    borderSide: BorderSide(
                      color: AppColor.borderColor,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: AppRadius.all(8),
                    borderSide: BorderSide(
                      color: AppColor.borderColor,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: AppRadius.all(8),
                    borderSide: BorderSide(
                      color: AppColor.primaryColor,
                      width: 2,
                    ),
                  ),
                  contentPadding: AppPaddings.symmetric(
                    h: isMobile ? 4 : 8, 
                    v: isMobile ? 6 : 8
                  ),
                  filled: true,
                  fillColor: AppColor.surfaceColor,
                ),
                onChanged: (value) {
                  onMarksChanged(studentMark.studentId, value);
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return null; // Allow empty for now
                  }
                  final marks = int.tryParse(value);
                  if (marks == null) {
                    return 'Invalid';
                  }
                  if (marks < 0 || marks > totalMarks) {
                    return 'Invalid';
                  }
                  return null;
                },
              ),
            ),
          ),
          
          // Grade Display
          Expanded(
            flex: isTablet ? 2 : 2,
            child: Container(
              padding: AppPaddings.symmetric(
                h: isMobile ? 4 : 8, 
                v: isMobile ? 2 : 4
              ),
              decoration: BoxDecoration(
                color: gradeColor.withOpacity(0.1),
                borderRadius: AppRadius.all(6),
                border: Border.all(
                  color: gradeColor.withOpacity(0.3),
                ),
              ),
              child: Text(
                grade,
                style: MyTextTheme.mediumBCB.copyWith(
                  color: gradeColor,
                  fontWeight: FontWeight.bold,
                  fontSize: isMobile ? 11.sp : 13.sp,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
