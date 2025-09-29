import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/data_modal/teacher_models.dart';
import '../../controllers/teacher_registration_controller.dart';
import '../widgets/teacher_registration_form.dart';

class TeacherRegistrationView extends BasePage<TeacherRegistrationController> {
  const TeacherRegistrationView({super.key});

  @override
  Widget build(BuildContext context) {
    // Get teacher from arguments if not provided directly
    // final teacher = teacherToEdit ?? Get.arguments;

    // // Set form data for editing if teacher is provided
    // if (teacher != null) {
    //   WidgetsBinding.instance.addPostFrameCallback((_) {
    //     controller.setFormDataForEdit(teacher);
    //   });
    // }

    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: MyAppbar(
        title: controller.teacherToEdit != null
            ? 'Edit Teacher'
            : 'Teacher Registration',
      ),
      bottomSheet: submitButton(controller.teacherToEdit),
      body: Obx(() {
        return SingleChildScrollView(
          padding: AppPaddings.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: AppPaddings.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColor.primaryColor,
                      AppColor.primaryColor.withOpacity(0.8),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: AppRadius.all(16),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.person_add_rounded,
                      color: AppColor.surfaceColor,
                      size: 32.w,
                    ),
                    Spacing.h(8),
                    Text(
                      controller.teacherToEdit != null
                          ? 'Edit Teacher'
                          : 'Add New Teacher',
                      style: MyTextTheme.largeBCB.copyWith(
                        color: AppColor.surfaceColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Spacing.h(4),
                    Text(
                      controller.teacherToEdit != null
                          ? 'Update the teacher information below'
                          : 'Fill in the details to register a new teacher',
                      style: MyTextTheme.mediumBCN.copyWith(
                        color: AppColor.surfaceColor.withOpacity(0.9),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              Spacing.h(20),

              // Registration form
              TeacherRegistrationForm(
                formData: controller.formData.value,
                titleOptions: controller.titleOptions,
                genderOptions: controller.genderOptions,
                bloodGroupOptions: controller.bloodGroupOptions,
                maritalStatusOptions: controller.maritalStatusOptions,
                nationalityOptions: controller.nationalityOptions,
                degreeOptions: controller.degreeOptions,
                yesNoOptions: controller.yesNoOptions,
                roleOptions: controller.roleOptions,
                onFieldChanged: controller.updateFormField,
                onSubmit: controller.teacherToEdit != null
                    ? controller.updateTeacher
                    : controller.submitTeacherRegistration,
                controller: controller,
                isEditMode: controller.teacherToEdit != null,
              ),

              Spacing.h(20),
            ],
          ),
        );
      }),
    );
  }

  Widget submitButton(TeacherModel? teacher) {
    print('isFormValid: ${controller.isFormValid.value}');
    return // Submit Button
    Obx(
      () => Padding(
        padding: AppPaddings.all(16),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: controller.isFormValid.value
                ? teacher != null
                      ? controller.updateTeacher
                      : controller.submitTeacherRegistration
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: controller.isFormValid.value
                  ? AppColor.primaryColor
                  : AppColor.primaryColor.withOpacity(0.5),
              foregroundColor: AppColor.surfaceColor,
              padding: EdgeInsets.symmetric(vertical: 16.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            child: controller.isLoading
                ? SizedBox(
                    height: 20.h,
                    width: 20.w,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColor.surfaceColor,
                      ),
                    ),
                  )
                : Text(
                    teacher != null ? 'Update Teacher' : 'Register Teacher',
                    style: MyTextTheme.bold(16, AppColor.surfaceColor),
                  ),
          ),
        ),
      ),
    );
  }
}
