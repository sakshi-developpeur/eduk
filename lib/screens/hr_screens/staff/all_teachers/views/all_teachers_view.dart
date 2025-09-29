import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/core/routes/app_routes.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/screens/hr_screens/staff/controllers/all_teachers_controller.dart';
import '../widgets/all_teachers_header.dart';
import '../widgets/all_teachers_search_filter.dart';
import '../widgets/all_teachers_list.dart';

class AllTeachersView extends BasePage<AllTeachersController> {
  const AllTeachersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: MyAppbar(
        title: 'All Teachers',
        action: [
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor: AppColor.surfaceColor.withValues(alpha: 0.1),
              shape: CircleBorder(),
            ),
            onPressed: () => controller.refreshTeachers(),
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading) {
          return const LoadingWidget();
        }

        return SingleChildScrollView(
          padding: AppPaddings.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with statistics
              AllTeachersHeader(
                statistics: controller.statistics,
                totalCount: controller.totalCount,
                filteredCount: controller.filteredCount,
              ),

              Spacing.h(20),

              // Search and filter section
              AllTeachersSearchFilter(
                searchQuery: controller.searchQuery.value,
                selectedRole: controller.selectedRole.value,
                selectedGender: controller.selectedGender.value,
                selectedSortBy: controller.selectedSortBy.value,
                roleOptions: controller.roleOptions,
                genderOptions: controller.genderOptions,
                sortOptions: controller.sortOptions,
                onSearchChanged: controller.searchTeachers,
                onRoleChanged: controller.filterByRole,
                onGenderChanged: controller.filterByGender,
                onSortChanged: controller.sortTeachers,
                onClearFilters: controller.clearFilters,
              ),

              Spacing.h(20),

              // Teachers list
              AllTeachersList(
                teachers: controller.displayedTeachers,
                onTeacherTap: (teacher) => _showTeacherDetails(teacher),
                onEditTeacher: (teacher) => _editTeacher(teacher),
                onDeleteTeacher: (teacher) => () {},
              ),
            ],
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewTeacher,
        backgroundColor: AppColor.primaryColor,
        child: Icon(Icons.person_add_rounded, color: AppColor.surfaceColor),
      ),
    );
  }

  void _addNewTeacher() async {
    var res = await Get.toNamed(AppRoutes.teacherRegistration);
    if (res == true) {
      controller.refreshTeachers();
    }
  }

  void _showTeacherDetails(teacher) {
    Get.toNamed(AppRoutes.teacherDetails, arguments: teacher);
  }

  void _editTeacher(teacher) async {
    var res = await Get.toNamed(
      AppRoutes.teacherRegistration,
      arguments: teacher,
    );
    if (res == true) {
      controller.refreshTeachers();
    }
  }
}
