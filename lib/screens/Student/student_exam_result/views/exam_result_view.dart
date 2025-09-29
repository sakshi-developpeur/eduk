import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import 'package:venture_edu_pro/app_manager/no_data_found_widget.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../data_modal/exam_result_models.dart';
import '../controllers/exam_result_controller.dart';
import '../widgets/exam_result_header.dart';
import '../widgets/exam_type_filter.dart';
import '../widgets/exam_result_card.dart';
import '../widgets/exam_result_summary.dart' as widgets;

class ExamResultView extends BasePage<ExamResultController> {
  const ExamResultView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColor.primaryColor.withOpacity(0.1),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: AppColor.textPrimary,
            size: 20.sp,
          ),
        ),
        title: Text(
          'Exam Results',
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading) {
            return LoadingWidget();
          }

          if (controller.examResults.isEmpty) {
            return NoDataFoundWidget();
          }

          return RefreshIndicator(
            onRefresh: () => controller.refreshExamResults(),
            color: AppColor.primaryColor,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  // Exam Result Header
                  ExamResultHeader(
                    studentName: controller.getStudentName(),
                    classInfo: controller.getClassInfo(),
                    averagePercentage: controller.getAveragePercentage(),
                    overallGrade: controller.getOverallGrade(),
                  ),

                  SizedBox(height: 16.h),

                  // Exam Type Filter
                  ExamTypeFilter(
                    availableTypes: controller.getAvailableExamTypes(),
                    selectedType: controller.selectedExamType.value,
                    onTypeSelected: (type) => controller.selectExamType(type),
                  ),

                  SizedBox(height: 16.h),

                  // Exam Result Summary
                  widgets.ExamResultSummary(
                    totalExams: controller.getTotalExams(),
                    averagePercentage: controller.getAveragePercentage(),
                    overallGrade: controller.getOverallGrade(),
                    gradeDistribution: controller.getGradeDistribution(),
                  ),

                  SizedBox(height: 16.h),

                  // Exam Results List
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Exam Results',
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 12.h),
                        ...controller.getFilteredResults().map(
                          (result) => Padding(
                            padding: EdgeInsets.only(bottom: 12.h),
                            child: ExamResultCard(
                              examResult: result,
                              onTap: () => _showExamDetails(result),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 24.h),
                ],
              ),
            ),
          );
        }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.back(),
        backgroundColor: AppColor.primaryColor,
        child: Icon(
          Icons.arrow_back_rounded,
          color: AppColor.surfaceColor,
          size: 24.sp,
        ),
        mini: true,
      ),
    );
  }

  void _showExamDetails(ExamResultModel examResult) {
    Get.bottomSheet(
      Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(Get.context!).size.height * 0.8,
        ),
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
                            examResult.examType,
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

                    // Exam Info
                    Row(
                      children: [
                        Expanded(
                          child: _buildInfoItem('Date', examResult.resultDate),
                        ),
                        Expanded(
                          child: _buildInfoItem(
                            'Class',
                            '${examResult.className} - ${examResult.sectionName}',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),

                    // Overall Performance
                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Overall Performance',
                                  style: MyTextTheme.smallBCN.copyWith(
                                    color: AppColor.textSecondary,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  '${examResult.getOverallPercentage().toStringAsFixed(1)}%',
                                  style: MyTextTheme.largeBCB.copyWith(
                                    color: AppColor.primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 6.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColor.primaryColor,
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            child: Text(
                              examResult.getOverallGrade(),
                              style: MyTextTheme.smallBCB.copyWith(
                                color: AppColor.surfaceColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16.h),

                    // Subject Results
                    Text(
                      'Subject-wise Results',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    ...examResult.getSubjectResults().map(
                      (subject) => Padding(
                        padding: EdgeInsets.only(bottom: 8.h),
                        child: _buildSubjectResult(subject),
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

  Widget _buildInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: MyTextTheme.smallBCN.copyWith(color: AppColor.textSecondary),
        ),
        SizedBox(height: 4.h),
        Text(
          value,
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildSubjectResult(Map<String, dynamic> subject) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColor.backgroundColor,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColor.borderColor, width: 1.w),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              subject['subjectName'],
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            '${subject['marksObtained']}/${subject['totalMarks']}',
            style: MyTextTheme.smallBCB.copyWith(color: AppColor.textSecondary),
          ),
          SizedBox(width: 8.w),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: _getGradeColor(subject['grade']),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Text(
              subject['grade'],
              style: MyTextTheme.smallBCB.copyWith(
                color: AppColor.surfaceColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getGradeColor(String grade) {
    switch (grade) {
      case 'A+':
        return AppColor.successColor;
      case 'A':
        return AppColor.successColor.withOpacity(0.8);
      case 'B+':
        return AppColor.infoColor;
      case 'B':
        return AppColor.warningColor;
      case 'C':
        return AppColor.warningColor.withOpacity(0.8);
      case 'D':
        return AppColor.errorColor.withOpacity(0.8);
      case 'E':
        return AppColor.errorColor;
      default:
        return AppColor.textSecondary;
    }
  }
}
