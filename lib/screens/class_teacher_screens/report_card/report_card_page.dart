import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/my_appbar.dart';
import '../../../../core/value/dimension.dart';
import 'controllers/report_card_controller.dart';
import 'widgets/class_section_selector.dart';
import 'widgets/exam_date_selector.dart';
import 'widgets/student_selector.dart';
import 'widgets/subject_marks_table.dart';
import 'widgets/summary_card.dart';

class ReportCardPage extends StatelessWidget {
  const ReportCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: MyAppbar(
        title: 'Report Card',
        action: [
          IconButton(
            icon: Icon(Icons.refresh_rounded),
            onPressed: () {
              final controller = Get.find<ReportCardController>();
              controller.loadInitialData();
            },
          ),
          IconButton(
            icon: Icon(Icons.bug_report_rounded),
            onPressed: () {
              final controller = Get.find<ReportCardController>();
              if (controller.selectedClass.value != null) {
                print('Manual test: Loading sections for class ${controller.selectedClass.value!.classId}');
                controller.onClassSelected(controller.selectedClass.value);
              } else {
                print('No class selected for testing');
              }
            },
          ),
        ],
      ),
      body: GetBuilder<ReportCardController>(
        builder: (controller) {
          return RefreshIndicator(
            onRefresh: () => controller.loadInitialData(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: AppPaddings.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Card
                  _buildHeaderCard(),
                  
                  SizedBox(height: 16.h),
                  
                  // Error Display
                  if (controller.errorMessage.value.isNotEmpty)
                    _buildErrorCard(controller.errorMessage.value),
                  
                  // Selection Cards
                  _buildSelectionCards(controller),
                  
                  SizedBox(height: 16.h),
                  
                  // Subject Marks Section
                  if (controller.selectedClass.value != null && 
                      controller.subjects.isNotEmpty)
                    _buildSubjectMarksSection(controller),
                  
                  SizedBox(height: 16.h),
                  
                  // Summary Section
                  if (controller.selectedStudent.value != null)
                    _buildSummarySection(controller),
                  
                  SizedBox(height: 24.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
      width: double.infinity,
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColor.primaryColor,
            AppColor.primaryLight,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: AppPaddings.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: AppRadius.all(12),
                ),
                child: Icon(
                  Icons.school_rounded,
                  color: Colors.white,
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Student Report Card',
                      style: MyTextTheme.veryLarge20.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Enter and manage student exam results',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSelectionCards(ReportCardController controller) {
    return Column(
      children: [
        // Class and Section Selector
        ClassSectionSelector(
          classes: controller.classes,
          sections: controller.sections,
          selectedClass: controller.selectedClass.value,
          selectedSection: controller.selectedSection.value,
          onClassSelected: controller.onClassSelected,
          onSectionSelected: controller.onSectionSelected,
          isLoading: controller.isLoading.value,
        ),
        
        SizedBox(height: 16.h),
        
        // Exam and Date Selector
        ExamDateSelector(
          examTypes: controller.examTypes,
          selectedExam: controller.selectedExam.value,
          selectedDate: controller.selectedDate.value,
          onExamSelected: controller.onExamSelected,
          onDateSelected: controller.onDateSelected,
          isLoading: controller.isLoading.value,
        ),
        
        SizedBox(height: 16.h),
        
        // Student Selector
        if (controller.selectedSection.value != null)
          StudentSelector(
            students: controller.students,
            selectedStudent: controller.selectedStudent.value,
            onStudentSelected: controller.onStudentSelected,
            isLoading: controller.isLoading.value,
          ),
      ],
    );
  }

  Widget _buildSubjectMarksSection(ReportCardController controller) {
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
                  Icons.subject_rounded,
                  color: AppColor.primaryColor,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                'Subject Marks',
                style: MyTextTheme.largeBCB.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Text(
            'View marks and grades for each subject. Marks are loaded from the system.',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
            ),
          ),
          SizedBox(height: 20.h),
          
          // Subject Marks Table
          SubjectMarksTable(
            subjects: controller.subjectMarks,
          ),
        ],
      ),
    );
  }

  Widget _buildSummarySection(ReportCardController controller) {
    return Column(
      children: [
        SummaryCard(
          summaryData: controller.getSummaryData(),
          isFormReady: controller.isFormReady,
          isSubmitting: controller.isSubmitting.value,
          onSubmit: controller.submitReportCard, // Enable submit functionality
        ),
      ],
    );
  }

  Widget _buildErrorCard(String errorMessage) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 16.h),
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: AppRadius.all(12),
        border: Border.all(
          color: Colors.red.shade200,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.error_outline_rounded,
            color: Colors.red.shade600,
            size: 20.sp,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              errorMessage,
              style: MyTextTheme.mediumBCN.copyWith(
                color: Colors.red.shade700,
              ),
            ),
          ),
        ],
      ),
    );
  }

}
