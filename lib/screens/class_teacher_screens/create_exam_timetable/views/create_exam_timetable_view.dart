import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/myButton.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../app_manager/my_appbar.dart';
import '../../../../app_manager/loading_widget.dart';
import '../controllers/exam_timetable_controller.dart';
import '../widgets/exam_settings_header.dart';
import '../widgets/exam_type_dropdown.dart';
import '../widgets/subject_table_header.dart';
import '../widgets/subject_exam_row.dart';

class CreateExamTimetableView extends StatelessWidget {
  const CreateExamTimetableView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ExamTimetableController>();

    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: MyAppbar(
        title: 'Create Exam Timetable',
        backgroundColor: AppColor.primaryColor,
        action: [
          IconButton(
            onPressed: () => controller.refreshData(),
            icon: const Icon(Icons.refresh_rounded, color: Colors.white),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoadingSubjects.value &&
            controller.isLoadingExamTypes.value) {
          return const Center(child: LoadingWidget());
        }

        return Form(
          key: controller.formKey,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 16.h,
                  ),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Exam Settings Header
                      ExamSettingsHeader(
                        examNameController: controller.examNameController,
                        examTypeDropdown: ExamTypeDropdown(
                          examTypes: controller.examTypes,
                          selectedExamType: controller.selectedExamType.value,
                          onChanged: controller.onExamTypeSelected,
                          isLoading: controller.isLoadingExamTypes.value,
                        ),
                        classInfo: controller.classInfo,
                      ),

                      Spacing.h(24),

                      // Subject Timetable Section
                      _buildSubjectTimetableSection(controller),

                      // Space for floating button
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
      floatingActionButton: Obx(() => _buildCreateButton(controller)),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildSubjectTimetableSection(ExamTimetableController controller) {
    return Obx(() {
      if (controller.isLoadingSubjects.value) {
        return Container(
          padding: AppPaddings.all(40),
          decoration: BoxDecoration(
            color: AppColor.surfaceColor,
            borderRadius: AppRadius.all(16),
          ),
          child: Center(
            child: Column(
              children: [
                const LoadingWidget(),
                Spacing.h(16),
                Text(
                  'Loading subjects...',
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        );
      }

      if (!controller.hasSubjects) {
        return Container(
          padding: AppPaddings.all(40),
          decoration: BoxDecoration(
            color: AppColor.surfaceColor,
            borderRadius: AppRadius.all(16),
          ),
          child: Center(
            child: Column(
              children: [
                Icon(
                  Icons.subject_rounded,
                  color: AppColor.textSecondary,
                  size: 48.w,
                ),
                Spacing.h(16),
                Text(
                  'No Subjects Available',
                  style: MyTextTheme.largeBCB.copyWith(
                    color: AppColor.textPrimary,
                  ),
                ),
                Spacing.h(8),
                Text(
                  'No subjects found for your class. Please contact administration.',
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      }

      return Container(
        decoration: BoxDecoration(
          color: AppColor.surfaceColor,
          borderRadius: AppRadius.all(16),
          boxShadow: [
            BoxShadow(
              color: AppColor.shadowColor,
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            // Table Header
            const SubjectTableHeader(),

            // Subject Rows
            Padding(
              padding: AppPaddings.all(16),
              child: Column(
                children: controller.examSubjects.asMap().entries.map((entry) {
                  final index = entry.key;
                  final subject = entry.value;

                  return SubjectExamRow(
                    subject: subject,
                    index: index,
                    onDateChanged: controller.updateSubjectExamDate,
                    onStartTimeChanged: controller.updateSubjectStartTime,
                    onEndTimeChanged: controller.updateSubjectEndTime,
                    onDurationChanged: controller.updateSubjectDuration,
                    suggestedDuration: controller.getSuggestedDuration(
                      subject.subjectName,
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildCreateButton(ExamTimetableController controller) {
    return SafeArea(
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: MyButton(
          title: controller.isSubmitting.value
              ? 'Creating Exam Timetable...'
              : 'Create Exam Timetable',
          onPress: controller.canSubmit
              ? () => controller.submitExamTimetable()
              : null,
          color: controller.canSubmit
              ? AppColor.primaryColor
              : AppColor.textSecondary,
          suffixIcon: controller.isSubmitting.value
              ? SizedBox(
                  width: 16.w,
                  height: 16.w,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : Icon(
                  Icons.calendar_month_rounded,
                  color: Colors.white,
                  size: 20.w,
                ),
        ),
      ),
    );
  }
}
