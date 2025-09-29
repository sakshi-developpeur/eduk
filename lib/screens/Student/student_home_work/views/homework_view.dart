import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/loading_widget.dart';
import '../../../../app_manager/no_data_found_widget.dart';
import '../controllers/homework_controller.dart';
import '../widgets/homework_header.dart';
import '../widgets/homework_filter.dart';
import '../widgets/homework_card.dart';

class HomeworkView extends BasePage<HomeworkController> {
  const HomeworkView({super.key});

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
            'Homework',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: RefreshIndicator(
          onRefresh: controller.refreshHomework,
          color: AppColor.primaryColor,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                // Header
                HomeworkHeader(
                  summary: controller.homeworkSummary.value,
                  onRefresh: controller.refreshHomework,
                ),

                // Content
                Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    children: [
                      // Filter
                      HomeworkFilter(
                        subjectOptions: controller.subjectFilterOptions,
                        statusOptions: controller.statusFilterOptions,
                        selectedSubject: controller.selectedSubject.value,
                        selectedStatus: controller.selectedFilter.value,
                        onSubjectChanged: controller.filterBySubject,
                        onStatusChanged: controller.filterByStatus,
                        onClearFilters: controller.clearFilters,
                      ),

                      SizedBox(height: 20.h),

                      // Homework list
                      if (controller.isLoading)
                        const LoadingWidget()
                      else if (controller.homeworkList.isEmpty)
                        const NoDataFoundWidget()
                      else
                        _buildHomeworkList(controller),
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

  Widget _buildHomeworkList(HomeworkController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Results header
        Row(
          children: [
            Text(
              'Assignments',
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
                '${controller.filteredHomeworkCount}',
                style: MyTextTheme.smallBCB.copyWith(
                  color: AppColor.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 16.h),

        // Homework cards
        ...controller.homeworkList.map(
          (homework) => HomeworkCard(
            homework: homework,
            onTap: () => _showHomeworkDetails(homework),
          ),
        ),

        SizedBox(height: 80.h), // Space for FAB
      ],
    );
  }

  void _showHomeworkDetails(dynamic homework) {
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
                          Icons.assignment_rounded,
                          color: AppColor.primaryColor,
                          size: 24.sp,
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Text(
                            homework.subjectName,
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
                    _buildDetailItem('Date', homework.getFormattedDate()),
                    _buildDetailItem(
                      'Class',
                      '${homework.className} - ${homework.sectionName}',
                    ),
                    _buildDetailItem('Priority', homework.priority),

                    if (homework.getDisplayTitle().isNotEmpty) ...[
                      SizedBox(height: 16.h),
                      Text(
                        'Title',
                        style: MyTextTheme.smallBCB.copyWith(
                          color: AppColor.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        homework.getDisplayTitle(),
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.textPrimary,
                        ),
                      ),
                    ],

                    if (homework.getDisplayDescription().isNotEmpty) ...[
                      SizedBox(height: 16.h),
                      Text(
                        'Description',
                        style: MyTextTheme.smallBCB.copyWith(
                          color: AppColor.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        homework.getDisplayDescription(),
                        style: MyTextTheme.smallBCN.copyWith(
                          color: AppColor.textPrimary,
                        ),
                      ),
                    ],

                    if (homework.instructions.isNotEmpty) ...[
                      SizedBox(height: 16.h),
                      Text(
                        'Instructions',
                        style: MyTextTheme.smallBCB.copyWith(
                          color: AppColor.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        homework.instructions,
                        style: MyTextTheme.smallBCN.copyWith(
                          color: AppColor.textPrimary,
                        ),
                      ),
                    ],

                    if (homework.resources.isNotEmpty) ...[
                      SizedBox(height: 16.h),
                      Text(
                        'Resources',
                        style: MyTextTheme.smallBCB.copyWith(
                          color: AppColor.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Container(
                        padding: EdgeInsets.all(12.w),
                        decoration: BoxDecoration(
                          color: AppColor.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Text(
                          homework.resources,
                          style: MyTextTheme.smallBCN.copyWith(
                            color: AppColor.primaryColor,
                          ),
                        ),
                      ),
                    ],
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
