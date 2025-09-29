import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/my_appbar.dart';
import '../../../../core/value/dimension.dart';
import 'controllers/subject_report_controller.dart';
import 'widgets/class_section_selector.dart';
import 'widgets/subject_exam_selector.dart';
import 'widgets/student_marks_table.dart';
import 'widgets/summary_actions_card.dart';

class SubjectReportPage extends StatelessWidget {
  const SubjectReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: MyAppbar(
        title: 'Subject Report',
        action: [
          IconButton(
            icon: Icon(Icons.refresh_rounded),
            onPressed: () {
              final controller = Get.find<SubjectReportController>();
              controller.loadInitialData();
            },
          ),
        ],
      ),
      body: GetBuilder<SubjectReportController>(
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
                  
                  // Student Marks Section
                  if (controller.selectedClass.value != null && 
                      controller.selectedSection.value != null &&
                      controller.selectedSubject.value != null &&
                      controller.students.isNotEmpty)
                    _buildStudentMarksSection(controller),
                  
                  SizedBox(height: 16.h),
                  
                  // Summary and Actions Section
                  if (controller.selectedSubject.value != null && controller.students.isNotEmpty)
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
            AppColor.secondaryColor,
            AppColor.secondaryLight,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.secondaryColor.withOpacity(0.3),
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
                  Icons.assignment_rounded,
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
                      'Subject Marks Entry',
                      style: MyTextTheme.veryLarge20.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Enter marks for a specific subject across all students',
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

  Widget _buildSelectionCards(SubjectReportController controller) {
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
        
        // Subject and Exam Selector
        SubjectExamSelector(
          subjects: controller.subjects,
          examTypes: controller.examTypes,
          selectedSubject: controller.selectedSubject.value,
          selectedExam: controller.selectedExam.value,
          onSubjectSelected: controller.onSubjectSelected,
          onExamSelected: controller.onExamSelected,
          isLoading: controller.isLoading.value,
        ),
      ],
    );
  }

  Widget _buildStudentMarksSection(SubjectReportController controller) {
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
                  Icons.people_rounded,
                  color: AppColor.primaryColor,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                'Student Marks Entry',
                style: MyTextTheme.largeBCB.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (controller.selectedSubject.value != null)
                Container(
                  margin: EdgeInsets.only(left: 8.w),
                  padding: AppPaddings.symmetric(h: 8, v: 4),
                  decoration: BoxDecoration(
                    color: AppColor.secondaryContainer,
                    borderRadius: AppRadius.all(6),
                  ),
                  child: Text(
                    controller.selectedSubject.value!.subjectName,
                    style: MyTextTheme.smallBCB.copyWith(
                      color: AppColor.secondaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 16.h),
          Text(
            'Enter marks for each student. Grades will be calculated automatically.',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
            ),
          ),
          SizedBox(height: 20.h),
          
          // Student Marks Table
          StudentMarksTable(
            studentMarks: controller.studentMarks,
            marksControllers: controller.marksControllers,
            onMarksChanged: controller.onMarksChanged,
            totalMarks: controller.selectedSubject.value?.totalMarks ?? 100,
          ),
        ],
      ),
    );
  }

  Widget _buildSummarySection(SubjectReportController controller) {
    return SummaryActionsCard(
      summaryData: controller.getSummaryData(),
      isFormReady: controller.isFormReady,
      isSubmitting: controller.isSubmitting.value,
      onSubmit: controller.submitSubjectMarks,
      onClearAll: controller.clearAllMarks,
      onSetSameMarks: () => _showSetSameMarksDialog(controller),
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

  void _showSetSameMarksDialog(SubjectReportController controller) {
    final TextEditingController marksController = TextEditingController();
    
    Get.dialog(
      AlertDialog(
        title: Text(
          'Set Same Marks for All',
          style: MyTextTheme.largeBCB.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Enter marks to set for all students:',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textSecondary,
              ),
            ),
            SizedBox(height: 16.h),
            TextFormField(
              controller: marksController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Marks',
                hintText: 'Enter marks (0-${controller.selectedSubject.value?.totalMarks ?? 100})',
                border: OutlineInputBorder(
                  borderRadius: AppRadius.all(8),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final marks = int.tryParse(marksController.text);
              if (marks != null && 
                  marks >= 0 && 
                  marks <= (controller.selectedSubject.value?.totalMarks ?? 100)) {
                controller.setSameMarksForAll(marks);
                Get.back();
                Get.snackbar(
                  'Success',
                  'Same marks set for all students',
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                );
              } else {
                Get.snackbar(
                  'Error',
                  'Please enter valid marks',
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
              }
            },
            child: Text('Set Marks'),
          ),
        ],
      ),
    );
  }
}
