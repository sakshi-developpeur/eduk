import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/base/baseController.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/loading_widget.dart';
import '../../../../app_manager/no_data_found_widget.dart';
import '../../../../data_modal/exam_date_sheet_models.dart';
import '../controllers/exam_date_sheet_controller.dart';
import '../widgets/exam_date_sheet_header.dart';
import '../widgets/exam_date_sheet_filter.dart';
import '../widgets/exam_card.dart';
import '../widgets/subject_schedule_card.dart';

class ExamDateSheetView extends BasePage<ExamDateSheetController> {
  const ExamDateSheetView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        backgroundColor: AppColor.backgroundColor,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            onPressed: () => Get.back(),
            icon: Icon(
              Icons.arrow_back_rounded,
              color: AppColor.textPrimary,
              size: 24.sp,
            ),
          ),
          title: Text(
            'Exam Date Sheet',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: RefreshIndicator(
          onRefresh: controller.refreshExamDateSheet,
          color: AppColor.primaryColor,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                // Header
                ExamDateSheetHeader(
                  summary: controller.examSummary.value,
                  onRefresh: controller.refreshExamDateSheet,
                ),

                // Content
                Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    children: [
                      // Filter
                      ExamDateSheetFilter(
                        examTypeOptions: controller.examTypeFilterOptions,
                        subjectOptions: controller.subjectFilterOptions,
                        selectedExamType: controller.selectedExamType.value,
                        selectedSubject: controller.selectedSubject.value,
                        showScheduledOnly: controller.showScheduledOnly.value,
                        onExamTypeChanged: controller.filterByExamType,
                        onSubjectChanged: controller.filterBySubject,
                        onToggleScheduledOnly: controller.toggleScheduledOnly,
                        onClearFilters: controller.clearFilters,
                      ),

                      SizedBox(height: 20.h),

                      // Content based on filter
                      if (controller.isLoading)
                        const LoadingWidget()
                      else if (controller.examList.isEmpty)
                        const NoDataFoundWidget()
                      else if (controller.showScheduledOnly.value)
                        _buildScheduledSubjectsView(controller)
                      else
                        _buildExamListView(controller),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => Get.back(),
          backgroundColor: AppColor.primaryColor,
          child: Icon(
            Icons.home_rounded,
            color: AppColor.surfaceColor,
            size: 24.sp,
          ),
        ),
      );
    });
  }

  Widget _buildExamListView(ExamDateSheetController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Results header
        Row(
          children: [
            Text(
              'Exams',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 8.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: AppColor.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                '${controller.filteredExamsCount}',
                style: MyTextTheme.smallBCB.copyWith(
                  color: AppColor.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 16.h),

        // Exam cards
        ...controller.examList.map(
          (exam) => ExamCard(exam: exam, onTap: () => _showExamDetails(exam)),
        ),

        SizedBox(height: 80.h), // Space for FAB
      ],
    );
  }

  Widget _buildScheduledSubjectsView(ExamDateSheetController controller) {
    final scheduledSubjects = controller.getScheduledSubjects();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Results header
        Row(
          children: [
            Text(
              'Scheduled Subjects',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 8.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: AppColor.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                '${scheduledSubjects.length}',
                style: MyTextTheme.smallBCB.copyWith(
                  color: AppColor.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 16.h),

        // Subject schedule cards
        ...scheduledSubjects.map(
          (subject) => _buildSubjectScheduleCard(subject, controller),
        ),

        SizedBox(height: 80.h), // Space for FAB
      ],
    );
  }

  Widget _buildSubjectScheduleCard(
    dynamic subject,
    ExamDateSheetController controller,
  ) {
    // Find the exam for this subject
    ExamDateSheetModel? exam;
    for (var e in controller.examList) {
      if (e.data.any((s) => s.subjectId == subject.subjectId)) {
        exam = e;
        break;
      }
    }

    return SubjectScheduleCard(
      subject: subject,
      examName: exam?.examName ?? 'Unknown',
      examType: exam?.examType ?? 'Unknown',
    );
  }

  void _showExamDetails(dynamic exam) {
    Get.bottomSheet(
      Container(
        constraints: BoxConstraints(maxHeight: Get.height * 0.8),
        decoration: BoxDecoration(
          color: AppColor.surfaceColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20.r),
            topRight: Radius.circular(20.r),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              width: 40.w,
              height: 4.h,
              margin: EdgeInsets.symmetric(vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColor.textSecondary.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),

            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Icon(
                          Icons.quiz_rounded,
                          color: AppColor.primaryColor,
                          size: 24.sp,
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Text(
                            exam.examName,
                            style: MyTextTheme.mediumBCB.copyWith(
                              color: AppColor.textPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => Get.back(),
                          icon: Icon(
                            Icons.close_rounded,
                            color: AppColor.textSecondary,
                            size: 20.sp,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 16.h),

                    // Details
                    _buildDetailItem('Type', exam.examType),
                    _buildDetailItem('Class', exam.getClassSectionInfo()),
                    _buildDetailItem('Teacher', exam.firstName),
                    if (exam.getExamDateRange() != null)
                      _buildDetailItem('Date Range', exam.getExamDateRange()!),

                    SizedBox(height: 16.h),

                    // Subjects
                    Text(
                      'Subjects (${exam.data.length})',
                      style: MyTextTheme.smallBCB.copyWith(
                        color: AppColor.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 8.h),

                    ...exam.data.map(
                      (subject) => Container(
                        margin: EdgeInsets.only(bottom: 8.h),
                        padding: EdgeInsets.all(12.w),
                        decoration: BoxDecoration(
                          color: AppColor.backgroundColor,
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(
                            color: AppColor.borderColor,
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 4.w,
                                  height: 20.h,
                                  decoration: BoxDecoration(
                                    color: Color(
                                      int.parse(
                                        subject.getSubjectColor().replaceAll(
                                          '#',
                                          '0xFF',
                                        ),
                                      ),
                                    ),
                                    borderRadius: BorderRadius.circular(2.r),
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Expanded(
                                  child: Text(
                                    subject.subjectName,
                                    style: MyTextTheme.smallBCB.copyWith(
                                      color: AppColor.textPrimary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                if (subject.isScheduled)
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 6.w,
                                      vertical: 2.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.green.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8.r),
                                    ),
                                    child: Text(
                                      'Scheduled',
                                      style: MyTextTheme.smallBCB.copyWith(
                                        color: Colors.green,
                                        fontSize: 10.sp,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            if (subject.isScheduled) ...[
                              SizedBox(height: 8.h),
                              Row(
                                children: [
                                  Icon(
                                    Icons.calendar_today_rounded,
                                    color: AppColor.textSecondary,
                                    size: 14.sp,
                                  ),
                                  SizedBox(width: 6.w),
                                  Text(
                                    subject.getFormattedExamDate() ?? '',
                                    style: MyTextTheme.smallBCN.copyWith(
                                      color: AppColor.textSecondary,
                                    ),
                                  ),
                                  SizedBox(width: 16.w),
                                  Icon(
                                    Icons.access_time_rounded,
                                    color: AppColor.textSecondary,
                                    size: 14.sp,
                                  ),
                                  SizedBox(width: 6.w),
                                  Text(
                                    subject.getFormattedTimeRange(),
                                    style: MyTextTheme.smallBCN.copyWith(
                                      color: AppColor.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80.w,
            child: Text(
              '$label:',
              style: MyTextTheme.smallBCB.copyWith(
                color: AppColor.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: MyTextTheme.smallBCN.copyWith(color: AppColor.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
