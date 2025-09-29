import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/base/baseController.dart';
import '../../../../core/value/dimension.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/loading_widget.dart';
import '../../../../app_manager/no_data_found_widget.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../controllers/student_record_controller.dart';
import '../widgets/student_record_header.dart';
import '../widgets/class_section_selector.dart';
import '../widgets/student_record_search_filter.dart';
import '../widgets/student_record_list.dart';

class StudentRecordView extends BasePage<StudentRecordController> {
  const StudentRecordView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: AppBar(
        title: Text(
          'Student Records',
          style: MyTextTheme.largeBCB.copyWith(
            color: AppColor.surfaceColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: AppColor.primaryColor,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColor.surfaceColor),
        actions: [
          Obx(
            () => controller.isClassAndSectionSelected
                ? IconButton(
                    onPressed: controller.refreshData,
                    icon: Icon(Icons.refresh, color: AppColor.surfaceColor),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoadingClasses.value) {
          return const Center(child: LoadingWidget());
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              // Header with summary
              if (controller.isClassAndSectionSelected)
                StudentRecordHeader(controller: controller),

              // Class and Section Selector
              ClassSectionSelector(controller: controller),

              // Search and Filter
              if (controller.isClassAndSectionSelected)
                StudentRecordSearchFilter(controller: controller),

              // Student List
              Obx(() {
                if (controller.isLoadingStudents.value) {
                  return Container(
                    height: Get.height * 0.5,
                    child: const Center(child: LoadingWidget()),
                  );
                }

                if (!controller.isClassAndSectionSelected) {
                  return Container(
                    height: Get.height * 0.5,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.school,
                            size: 64.sp,
                            color: AppColor.textSecondary.withOpacity(0.5),
                          ),
                          Spacing.h(16),
                          Text(
                            'Select Class & Section',
                            style: MyTextTheme.largeBCB.copyWith(
                              color: AppColor.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Spacing.h(8),
                          Padding(
                            padding: AppPaddings.horizontal(32),
                            child: Text(
                              'Choose a class and section to view student records',
                              style: MyTextTheme.mediumBCN.copyWith(
                                color: AppColor.textSecondary,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                if (controller.filteredStudents.isEmpty) {
                  return Container(
                    height: Get.height * 0.5,
                    child: const NoDataFoundWidget(),
                  );
                }

                return StudentRecordList(controller: controller);
              }),
            ],
          ),
        );
      }),
    );
  }
}
