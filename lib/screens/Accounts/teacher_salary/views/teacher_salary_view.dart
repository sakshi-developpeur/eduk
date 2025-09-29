import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/base/baseController.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/loading_widget.dart';
import '../../../../app_manager/no_data_found_widget.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../controllers/teacher_salary_controller.dart';
import '../widgets/teacher_salary_header.dart';
import '../widgets/teacher_salary_search_filter.dart';
import '../widgets/teacher_salary_list.dart';

class TeacherSalaryView extends BasePage<TeacherSalaryController> {
  const TeacherSalaryView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: AppBar(
        title: Text(
          'Teacher Salary Management',
          style: MyTextTheme.largeBCB.copyWith(
            color: AppColor.surfaceColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: AppColor.primaryColor,
        elevation: 0,
        centerTitle: true,
        actions: [
          Obx(
            () => IconButton(
              onPressed: controller.isLoading
                  ? null
                  : controller.refreshTeachers,
              icon: controller.isLoading
                  ? SizedBox(
                      width: 20.w,
                      height: 20.h,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColor.surfaceColor,
                        ),
                      ),
                    )
                  : const Icon(Icons.refresh, color: AppColor.surfaceColor),
            ),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading) {
          return const LoadingWidget();
        }

        if (controller.teachers.isEmpty) {
          return const NoDataFoundWidget();
        }

        return Column(
          children: [
            // Header with statistics
            TeacherSalaryHeader(controller: controller),

            // Search and filter
            TeacherSalarySearchFilter(controller: controller),

            // Teachers list
            Expanded(child: TeacherSalaryList(controller: controller)),
          ],
        );
      }),
    );
  }
}
