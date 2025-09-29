import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/value/dimension.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../controllers/student_record_controller.dart';

class ClassSectionSelector extends StatelessWidget {
  final StudentRecordController controller;

  const ClassSectionSelector({Key? key, required this.controller})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppMargin.horizontal(16),
      child: Column(
        children: [
          // Class Selector
          Container(
            padding: AppPaddings.all(16),
            decoration: BoxDecoration(
              color: AppColor.surfaceColor,
              borderRadius: AppRadius.all(12),
              boxShadow: [
                BoxShadow(
                  color: AppColor.textPrimary.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Select Class',
                  style: MyTextTheme.mediumBCB.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColor.textPrimary,
                  ),
                ),
                Spacing.h(8),
                Obx(
                  () => DropdownButtonFormField<int>(
                    value: controller.selectedClass.value?.classId,
                    decoration: InputDecoration(
                      hintText: 'Choose a class',
                      hintStyle: MyTextTheme.mediumBCN.copyWith(
                        color: AppColor.textSecondary,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: AppRadius.all(8),
                        borderSide: BorderSide(
                          color: AppColor.textSecondary.withOpacity(0.3),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: AppRadius.all(8),
                        borderSide: BorderSide(
                          color: AppColor.textSecondary.withOpacity(0.3),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: AppRadius.all(8),
                        borderSide: BorderSide(color: AppColor.primaryColor),
                      ),
                      filled: true,
                      fillColor: AppColor.backgroundColor,
                      contentPadding: AppPaddings.symmetric(h: 12, v: 8),
                    ),
                    items: controller.classes.map((classModel) {
                      return DropdownMenuItem<int>(
                        value: classModel.classId,
                        child: Text(
                          classModel.className,
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.textPrimary,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (int? classId) {
                      if (classId != null) {
                        final selectedClass = controller.classes.firstWhere(
                          (c) => c.classId == classId,
                        );
                        controller.selectClass(selectedClass);
                      } else {
                        controller.selectClass(null);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),

          Spacing.h(12),

          // Section Selector
          Obx(
            () => controller.selectedClass.value != null
                ? Container(
                    padding: AppPaddings.all(16),
                    decoration: BoxDecoration(
                      color: AppColor.surfaceColor,
                      borderRadius: AppRadius.all(12),
                      boxShadow: [
                        BoxShadow(
                          color: AppColor.textPrimary.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Select Section',
                          style: MyTextTheme.mediumBCB.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColor.textPrimary,
                          ),
                        ),
                        Spacing.h(8),
                        controller.isLoadingSections.value
                            ? Container(
                                height: 48.h,
                                decoration: BoxDecoration(
                                  color: AppColor.backgroundColor,
                                  borderRadius: AppRadius.all(8),
                                  border: Border.all(
                                    color: AppColor.textSecondary.withOpacity(
                                      0.3,
                                    ),
                                  ),
                                ),
                                child: Center(
                                  child: SizedBox(
                                    width: 20.w,
                                    height: 20.h,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        AppColor.primaryColor,
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            : DropdownButtonFormField<int>(
                                value:
                                    controller.selectedSection.value?.sectionId,
                                decoration: InputDecoration(
                                  hintText: 'Choose a section',
                                  hintStyle: MyTextTheme.mediumBCN.copyWith(
                                    color: AppColor.textSecondary,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: AppRadius.all(8),
                                    borderSide: BorderSide(
                                      color: AppColor.textSecondary.withOpacity(
                                        0.3,
                                      ),
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: AppRadius.all(8),
                                    borderSide: BorderSide(
                                      color: AppColor.textSecondary.withOpacity(
                                        0.3,
                                      ),
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: AppRadius.all(8),
                                    borderSide: BorderSide(
                                      color: AppColor.primaryColor,
                                    ),
                                  ),
                                  filled: true,
                                  fillColor: AppColor.backgroundColor,
                                  contentPadding: AppPaddings.symmetric(
                                    h: 12,
                                    v: 8,
                                  ),
                                ),
                                items: controller.sections.map((sectionModel) {
                                  return DropdownMenuItem<int>(
                                    value: sectionModel.sectionId,
                                    child: Text(
                                      sectionModel.sectionName,
                                      style: MyTextTheme.mediumBCB.copyWith(
                                        color: AppColor.textPrimary,
                                      ),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (int? sectionId) {
                                  if (sectionId != null) {
                                    final selectedSection = controller.sections
                                        .firstWhere(
                                          (s) => s.sectionId == sectionId,
                                        );
                                    controller.selectSection(selectedSection);
                                  } else {
                                    controller.selectSection(null);
                                  }
                                },
                              ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
