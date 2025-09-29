import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/report_card_models.dart';

class SubjectMarksTable extends StatelessWidget {
  final List<SubjectModel> subjects;

  const SubjectMarksTable({
    super.key,
    required this.subjects,
  });

  @override
  Widget build(BuildContext context) {
    if (subjects.isEmpty) {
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
            Icons.subject_rounded,
            size: 48.sp,
            color: AppColor.textTertiary,
          ),
          SizedBox(height: 12.h),
          Text(
            'No subjects available',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textSecondary,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'Please select a class to view subjects',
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
            flex: isTablet ? 3 : 2,
            child: Text(
              'Subject',
              style: MyTextTheme.mediumBCB.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColor.primaryColor,
                fontSize: isMobile ? 12.sp : 14.sp,
              ),
            ),
          ),
          Expanded(
            child: Text(
              'Total',
              style: MyTextTheme.mediumBCB.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColor.primaryColor,
                fontSize: isMobile ? 12.sp : 14.sp,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Text(
              'Obtained',
              style: MyTextTheme.mediumBCB.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColor.primaryColor,
                fontSize: isMobile ? 12.sp : 14.sp,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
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
      itemCount: subjects.length,
      separatorBuilder: (context, index) => Divider(
        height: 1,
        color: AppColor.dividerColor,
      ),
      itemBuilder: (context, index) {
        final subject = subjects[index];
        return _buildSubjectRow(subject, index, isTablet, isMobile);
      },
    );
  }

  Widget _buildSubjectRow(SubjectModel subject, int index, bool isTablet, bool isMobile) {
    final grade = subject.grade ?? '-';
    final gradeColor = grade != '-' 
        ? GradeCalculator.getGradeColor(grade)
        : AppColor.textTertiary;

    return Container(
      padding: AppPaddings.symmetric(
        h: isMobile ? 8 : 16, 
        v: isMobile ? 8 : 12
      ),
      color: index % 2 == 0 
          ? AppColor.surfaceColor 
          : AppColor.backgroundColor,
      child: Row(
        children: [
          // Subject Name
          Expanded(
            flex: isTablet ? 3 : 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subject.subjectName,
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
          
          // Total Marks
          Expanded(
            child: Container(
              padding: AppPaddings.symmetric(
                h: isMobile ? 4 : 8, 
                v: isMobile ? 2 : 4
              ),
              decoration: BoxDecoration(
                color: AppColor.secondaryContainer,
                borderRadius: AppRadius.all(6),
              ),
              child: Text(
                '${subject.totalMarks}',
                style: MyTextTheme.mediumBCB.copyWith(
                  color: AppColor.secondaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: isMobile ? 11.sp : 13.sp,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          
          // Marks Obtained Display (Read-only)
          Expanded(
            child: Container(
              margin: AppPaddings.symmetric(h: isMobile ? 2 : 4),
              padding: AppPaddings.symmetric(
                h: isMobile ? 4 : 8, 
                v: isMobile ? 6 : 8
              ),
              decoration: BoxDecoration(
                color: subject.marksObtained != null 
                    ? AppColor.successColor.withOpacity(0.1)
                    : AppColor.textTertiary.withOpacity(0.1),
                borderRadius: AppRadius.all(8),
                border: Border.all(
                  color: subject.marksObtained != null 
                      ? AppColor.successColor.withOpacity(0.3)
                      : AppColor.borderColor,
                ),
              ),
              child: Text(
                subject.marksObtained?.toString() ?? '-',
                style: MyTextTheme.mediumBCB.copyWith(
                  color: subject.marksObtained != null 
                      ? AppColor.successColor
                      : AppColor.textTertiary,
                  fontWeight: FontWeight.w600,
                  fontSize: isMobile ? 12.sp : 14.sp,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          
          // Grade Display
          Expanded(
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
