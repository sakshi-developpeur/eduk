import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/my_text_field.dart';
import 'package:venture_edu_pro/app_manager/myButton.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import '../controllers/assignment_controller.dart';

class AssignmentView extends BasePage<AssignmentController> {
  const AssignmentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(title: 'Assign Homework'),
      body: Obx(() {
        if (controller.isLoading) return const LoadingWidget();
        return ListView(
          padding: AppPaddings.all(16),
          children: [_FormCard(controller: controller)],
        );
      }),
      backgroundColor: Colors.grey[50],
    );
  }
}

class _FormCard extends StatelessWidget {
  final AssignmentController controller;
  const _FormCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.all(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x11000000),
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: _ClassDropdown(controller: controller)),
              Spacing.w(12),
              Expanded(child: _SectionDropdown(controller: controller)),
            ],
          ),
          Spacing.h(12),
          _SubjectDropdown(controller: controller),
          Spacing.h(12),
          Row(
            children: [
              Expanded(
                child: MyTextField(
                  controller: controller.homeworkTitleCtrl,
                  headerText: 'Homework Title',
                  hintText: 'Enter homework title',
                ),
              ),
              Spacing.w(12),
              Expanded(
                child: MyTextField(
                  controller: controller.classworkTitleCtrl,
                  headerText: 'Classwork Title',
                  hintText: 'Enter classwork title',
                ),
              ),
            ],
          ),
          Spacing.h(12),
          MyTextField(
            controller: controller.homeworkDescCtrl,
            maxLine: 3,
            headerText: 'Homework Description',
            hintText: 'Describe the homework',
          ),
          Spacing.h(12),
          MyTextField(
            controller: controller.classworkDescCtrl,
            maxLine: 3,
            headerText: 'Classwork Description',
            hintText: 'Describe the classwork',
          ),
          Spacing.h(12),
          Row(
            children: [
              Expanded(
                child: Obx(
                  () => InkWell(
                    onTap: () => controller.pickDate(context),
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: 'Homework Date',
                        labelStyle: MyTextTheme.smallBCN,
                        border: const OutlineInputBorder(),
                        contentPadding: AppPaddings.symmetric(h: 12, v: 14),
                      ),
                      child: Text(
                        controller.homeworkDate.value.isEmpty
                            ? 'Select date'
                            : controller.homeworkDate.value,
                        style: MyTextTheme.mediumBCN.copyWith(
                          color: AppColor.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Spacing.w(12),
              SizedBox(
                width: 160,
                child: MyElevatedButton(
                  text: 'Assign',
                  icon: const Icon(Icons.send, color: Colors.white),
                  backgroundColor: AppColor.primaryColor,

                  onPressed: controller.submitHomework,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ClassDropdown extends StatelessWidget {
  final AssignmentController controller;
  const _ClassDropdown({required this.controller});
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => DropdownButtonFormField<int>(
        isExpanded: true,
        decoration: const InputDecoration(
          labelText: 'Class',
          border: OutlineInputBorder(),
        ),
        value: controller.selectedClass.value?.classId,
        items: controller.classes
            .map(
              (c) => DropdownMenuItem<int>(
                value: c.classId,
                child: Text(c.className),
              ),
            )
            .toList(),
        onChanged: (val) {
          final c = controller.classes.firstWhereOrNull(
            (e) => e.classId == val,
          );
          controller.onSelectClass(c);
        },
      ),
    );
  }
}

class _SectionDropdown extends StatelessWidget {
  final AssignmentController controller;
  const _SectionDropdown({required this.controller});
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => DropdownButtonFormField<int>(
        isExpanded: true,
        decoration: const InputDecoration(
          labelText: 'Section',
          border: OutlineInputBorder(),
        ),
        value: controller.selectedSection.value?.sectionId,
        items: controller.sections
            .map(
              (s) => DropdownMenuItem<int>(
                value: s.sectionId,
                child: Text(s.sectionName),
              ),
            )
            .toList(),
        onChanged: (val) {
          final s = controller.sections.firstWhereOrNull(
            (e) => e.sectionId == val,
          );
          controller.onSelectSection(s);
        },
      ),
    );
  }
}

class _SubjectDropdown extends StatelessWidget {
  final AssignmentController controller;
  const _SubjectDropdown({required this.controller});
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => DropdownButtonFormField<int>(
        isExpanded: true,
        decoration: const InputDecoration(
          labelText: 'Subject',
          border: OutlineInputBorder(),
        ),
        value: controller.selectedSubject.value?.id,
        items: controller.subjects
            .map((s) => DropdownMenuItem<int>(value: s.id, child: Text(s.name)))
            .toList(),
        onChanged: (val) {
          final s = controller.subjects.firstWhereOrNull((e) => e.id == val);
          controller.onSelectSubject(s);
        },
      ),
    );
  }
}
