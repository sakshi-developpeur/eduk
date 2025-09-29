import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../data_modal/student_registration_models.dart';
import '../controllers/student_registration_controller.dart';

class AcademicDetailsStep extends StatelessWidget {
  const AcademicDetailsStep({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StudentRegistrationController>(
      builder: (controller) {
        return SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              _buildHeader(),

              SizedBox(height: 24.h),

              // Form fields
              _buildFormFields(controller),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Academic Details',
          style: MyTextTheme.largeBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'Select the class, section, and stream for the student',
          style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textSecondary),
        ),
      ],
    );
  }

  Widget _buildFormFields(StudentRegistrationController controller) {
    return Column(
      children: [
        // Academic Year (Read-only)
        _buildReadOnlyField(
          'Academic Year',
          controller.studentData.value.academicYear,
          Icons.school_rounded,
        ),

        SizedBox(height: 20.h),

        // Class and Section
        LayoutBuilder(
          builder: (context, constraints) {
            return constraints.maxWidth > 600
                ? Row(
                    children: [
                      Expanded(child: _buildClassDropdown(controller)),
                      SizedBox(width: 16.w),
                      Expanded(child: _buildSectionDropdown(controller)),
                    ],
                  )
                : Column(
                    children: [
                      _buildClassDropdown(controller),
                      SizedBox(height: 16.h),
                      _buildSectionDropdown(controller),
                    ],
                  );
          },
        ),

        SizedBox(height: 20.h),

        // Stream and Roll Number
        LayoutBuilder(
          builder: (context, constraints) {
            return constraints.maxWidth > 600
                ? Row(
                    children: [
                      Expanded(child: _buildStreamDropdown(controller)),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: _buildTextField(
                          'Roll Number',
                          'Enter roll number',
                          controller.studentData.value.rollNo.toString(),
                          (value) => controller.studentData.value.rollNo =
                              int.tryParse(value) ?? 0,
                          Icons.numbers_rounded,
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _buildStreamDropdown(controller),
                      SizedBox(height: 16.h),
                      _buildTextField(
                        'Roll Number',
                        'Enter roll number',
                        controller.studentData.value.rollNo.toString(),
                        (value) => controller.studentData.value.rollNo =
                            int.tryParse(value) ?? 0,
                        Icons.numbers_rounded,
                      ),
                    ],
                  );
          },
        ),

        SizedBox(height: 20.h),

        // Previous School Information
        _buildTextField(
          'Previous School',
          'Enter previous school name',
          controller.studentData.value.previousSchool,
          (value) => controller.studentData.value.previousSchool = value,
          Icons.school_rounded,
        ),

        SizedBox(height: 20.h),

        // Previous Grade
        _buildTextField(
          'Previous Grade',
          'Enter previous grade/class',
          controller.studentData.value.previousGrade,
          (value) => controller.studentData.value.previousGrade = value,
          Icons.grade_rounded,
        ),
      ],
    );
  }

  Widget _buildReadOnlyField(String label, String value, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: MyTextTheme.smallBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: AppColor.backgroundColor,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColor.borderColor),
          ),
          child: Row(
            children: [
              Icon(icon, color: AppColor.textSecondary, size: 20.sp),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  value,
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildClassDropdown(StudentRegistrationController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Class *',
          style: MyTextTheme.smallBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        Obx(
          () => DropdownButtonFormField<ClassModel>(
            value: controller.selectedClass.value,
            decoration: InputDecoration(
              hintText: 'Select class',
              prefixIcon: Icon(
                Icons.class_rounded,
                color: AppColor.textSecondary,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: AppColor.borderColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: AppColor.borderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: AppColor.primaryColor),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 12.h,
              ),
            ),
            items: controller.classes.map((ClassModel classModel) {
              return DropdownMenuItem<ClassModel>(
                value: classModel,
                child: Text(
                  classModel.className,
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            onChanged: (ClassModel? newValue) {
              controller.selectClass(newValue);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSectionDropdown(StudentRegistrationController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Section *',
          style: MyTextTheme.smallBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        Obx(
          () => DropdownButtonFormField<SectionModel>(
            value: controller.selectedSection.value,
            decoration: InputDecoration(
              hintText: controller.selectedClass.value == null
                  ? 'Select class first'
                  : 'Select section',
              prefixIcon: Icon(
                Icons.category_rounded,
                color: AppColor.textSecondary,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: AppColor.borderColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: AppColor.borderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: AppColor.primaryColor),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 12.h,
              ),
            ),
            items: controller.sections.map((SectionModel sectionModel) {
              return DropdownMenuItem<SectionModel>(
                value: sectionModel,
                child: Text(
                  sectionModel.sectionName,
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            onChanged: controller.selectedClass.value == null
                ? null
                : (SectionModel? newValue) {
                    controller.selectSection(newValue);
                  },
          ),
        ),
      ],
    );
  }

  Widget _buildStreamDropdown(StudentRegistrationController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Stream',
          style: MyTextTheme.smallBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        Obx(
          () => DropdownButtonFormField<StreamModel>(
            value: controller.selectedStream.value,
            decoration: InputDecoration(
              hintText: 'Select stream (Optional)',
              prefixIcon: Icon(
                Icons.stream_rounded,
                color: AppColor.textSecondary,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: AppColor.borderColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: AppColor.borderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: AppColor.primaryColor),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 12.h,
              ),
            ),
            items: controller.streams.map((StreamModel streamModel) {
              return DropdownMenuItem<StreamModel>(
                value: streamModel,
                child: Text(
                  streamModel.streamName,
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            onChanged: (StreamModel? newValue) {
              controller.selectStream(newValue);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(
    String label,
    String hint,
    String value,
    Function(String) onChanged,
    IconData icon,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: MyTextTheme.smallBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        TextField(
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: AppColor.textSecondary),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColor.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColor.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColor.primaryColor),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 12.h,
            ),
          ),
        ),
      ],
    );
  }
}
