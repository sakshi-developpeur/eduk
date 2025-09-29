import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import '../../../../../app_manager/my_text_field.dart';
import '../../../../../app_manager/myButton.dart';
import '../../../../../app_manager/utils/app_color.dart';
import '../../../../../app_manager/common/my_text_theme.dart';
import '../../../../../core/base/baseController.dart';
import '../../../../../core/value/dimension.dart';
import '../../../../../data_modal/student_registration_models.dart';
import '../../../../../data_modal/student_record_models.dart';
import '../controller/add_complain_controller.dart';

class AddComplainView extends BasePage<AddComplainController> {
  const AddComplainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: MyAppbar(title: 'File a Complaint'),
      body: Obx(
        () => controller.isLoadingClasses.value
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: AppPaddings.all(16),
                child: Form(
                  key: controller.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Class and Section Row
                      Row(
                        children: [
                          Expanded(child: _buildClassDropdown()),
                          Spacing.w(16),
                          Expanded(child: _buildSectionDropdown()),
                        ],
                      ),

                      Spacing.h(20),

                      // Student Name and Subject Row
                      _buildStudentDropdown(),
                      Spacing.h(20),
                      _buildSubjectField(),

                      Spacing.h(20),

                      // Category and Incident Date Row
                      Row(
                        children: [
                          Expanded(child: _buildCategoryField()),
                          Spacing.w(16),
                          Expanded(child: _buildIncidentDateField()),
                        ],
                      ),

                      Spacing.h(20),

                      // Description Field
                      _buildDescriptionField(),

                      Spacing.h(20),

                      // Action Taken Field
                      _buildActionTakenField(),

                      Spacing.h(30),

                      // Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: MyButton(
                              title: 'Clear',
                              onPress: () => controller.clearForm(),
                              color: AppColor.backgroundColor,
                              borderColor: AppColor.primaryColor,
                              textColor: AppColor.primaryColor,
                            ),
                          ),
                          Spacing.w(16),
                          Expanded(
                            flex: 2,
                            child: Obx(
                              () => MyElevatedButton(
                                text: controller.isSubmitting.value
                                    ? 'Submitting...'
                                    : 'File Feedback',
                                onPressed: controller.isSubmitting.value
                                    ? () {}
                                    : controller.submitComplaint,
                                icon: controller.isSubmitting.value
                                    ? const SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                Colors.white,
                                              ),
                                        ),
                                      )
                                    : const Icon(
                                        Icons.send,
                                        color: Colors.white,
                                      ),
                                backgroundColor: AppColor.primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildClassDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Class *',
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        Spacing.h(8),
        Obx(
          () => controller.isLoadingClasses.value
              ? Container(
                  height: 50.h,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColor.borderColor),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: const Center(child: CircularProgressIndicator()),
                )
              : DropdownButtonFormField<ClassModel>(
                  value: controller.selectedClass.value,
                  decoration: InputDecoration(
                    hintText: 'Select Class',
                    hintStyle: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textSecondary,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: BorderSide(color: AppColor.borderColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: BorderSide(color: AppColor.borderColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: BorderSide(color: AppColor.primaryColor),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 8.h,
                    ),
                  ),
                  items: controller.classes.map((classModel) {
                    return DropdownMenuItem<ClassModel>(
                      value: classModel,
                      child: Text(
                        classModel.className,
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.textPrimary,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (ClassModel? value) {
                    controller.selectClass(value);
                  },
                  validator: (value) {
                    if (value == null) {
                      return 'Please select a class';
                    }
                    return null;
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildSectionDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Section *',
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        Spacing.h(8),
        Obx(
          () => controller.isLoadingSections.value
              ? Container(
                  height: 50.h,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColor.borderColor),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: const Center(child: CircularProgressIndicator()),
                )
              : DropdownButtonFormField<SectionModel>(
                  value: controller.selectedSection.value,
                  decoration: InputDecoration(
                    hintText: controller.selectedClass.value == null
                        ? 'Select class'
                        : 'Select Section',

                    hintStyle: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textSecondary,
                    ),
                    isDense: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: BorderSide(color: AppColor.borderColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: BorderSide(color: AppColor.borderColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: BorderSide(color: AppColor.primaryColor),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 8.h,
                    ),
                  ),
                  items: controller.sections.map((sectionModel) {
                    return DropdownMenuItem<SectionModel>(
                      value: sectionModel,
                      child: Text(
                        sectionModel.sectionName,
                        overflow: TextOverflow.ellipsis,
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.textPrimary,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: controller.selectedClass.value == null
                      ? null
                      : (SectionModel? value) {
                          controller.selectSection(value);
                        },
                  validator: (value) {
                    if (value == null) {
                      return 'Please select a section';
                    }
                    return null;
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildStudentDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Student Name *',
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        Spacing.h(8),
        Obx(
          () => controller.isLoadingStudents.value
              ? Container(
                  height: 50.h,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColor.borderColor),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: const Center(child: CircularProgressIndicator()),
                )
              : DropdownButtonFormField<StudentRecordModel>(
                  value: controller.selectedStudent.value,
                  decoration: InputDecoration(
                    hintText: controller.selectedSection.value == null
                        ? 'Select section first'
                        : 'Select Student',
                    hintStyle: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textSecondary,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: BorderSide(color: AppColor.borderColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: BorderSide(color: AppColor.borderColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: BorderSide(color: AppColor.primaryColor),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 8.h,
                    ),
                  ),
                  items: controller.students.map((student) {
                    return DropdownMenuItem<StudentRecordModel>(
                      value: student,
                      child: Text(
                        controller.getStudentDisplayName(student),
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.textPrimary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                  onChanged: controller.selectedSection.value == null
                      ? null
                      : (StudentRecordModel? value) {
                          controller.selectStudent(value);
                        },
                  validator: (value) {
                    if (value == null) {
                      return 'Please select a student';
                    }
                    return null;
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildSubjectField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Subject *',
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        Spacing.h(8),
        MyTextField(
          controller: controller.subjectController,
          hintText: 'Enter subject',
          maxLine: 1,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter subject';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildCategoryField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Category *',
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        Spacing.h(8),
        MyTextField(
          controller: controller.categoryController,
          hintText: 'Enter category',
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter category';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildIncidentDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Incident Date *',
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        Spacing.h(8),
        MyTextField(
          controller: controller.incidentDateController,
          hintText: 'mm/dd/yyyy',
          readOnly: true,
          suffixIcon: Icon(Icons.calendar_today, color: AppColor.primaryColor),
          onTap: () => controller.pickIncidentDate(Get.context!),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please select incident date';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Description *',
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        Spacing.h(8),
        MyTextField(
          controller: controller.descriptionController,
          hintText: 'Enter Feedback description',
          maxLine: 4,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter description';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildActionTakenField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Action Taken',
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        Spacing.h(8),
        MyTextField(
          controller: controller.actionTakenController,
          hintText: 'Enter action taken (optional)',
          maxLine: 3,
        ),
      ],
    );
  }
}
