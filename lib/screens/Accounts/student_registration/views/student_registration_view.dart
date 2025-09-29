import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/base/baseController.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/loading_widget.dart';
import '../controllers/student_registration_controller.dart';
import '../widgets/personal_info_step.dart';
import '../widgets/academic_details_step.dart';
import '../widgets/contact_info_step.dart';
import '../widgets/additional_details_step.dart';
import '../widgets/review_step.dart';
import '../widgets/document_upload_step.dart';

class StudentRegistrationView extends BasePage<StudentRegistrationController> {
  const StudentRegistrationView({super.key});

  @override
  Widget build(BuildContext context) {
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
          'Student Registration',
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading) {
          return const LoadingWidget();
        }

        return Column(
          children: [
            // Progress indicator
            _buildProgressIndicator(),

            // Step content
            Expanded(child: _buildStepContent()),

            // Navigation buttons
            _buildNavigationButtons(),
          ],
        );
      }),
    );
  }

  Widget _buildProgressIndicator() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Step title
          Obx(
            () => Text(
              controller.currentStepTitle,
              style: MyTextTheme.largeBCB.copyWith(
                color: AppColor.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          SizedBox(height: 16.h),

          // Progress bar
          Obx(
            () => LinearProgressIndicator(
              value: controller.progressValue,
              backgroundColor: AppColor.borderColor,
              valueColor: AlwaysStoppedAnimation<Color>(AppColor.primaryColor),
              minHeight: 6.h,
            ),
          ),

          SizedBox(height: 12.h),

          // Step indicators
          Obx(
            () => SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(6, (index) {
                  final isActive = index <= controller.currentStep.value;
                  final isCompleted = index < controller.currentStep.value;

                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                    child: Container(
                      width: 32.w,
                      height: 32.w,
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? AppColor.successColor
                            : isActive
                            ? AppColor.primaryColor
                            : AppColor.borderColor,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isActive
                              ? AppColor.primaryColor
                              : AppColor.borderColor,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: isCompleted
                            ? Icon(
                                Icons.check_rounded,
                                color: Colors.white,
                                size: 16.sp,
                              )
                            : Text(
                                '${index + 1}',
                                style: MyTextTheme.smallBCB.copyWith(
                                  color: isActive
                                      ? Colors.white
                                      : AppColor.textSecondary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepContent() {
    return Container(
      margin: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: Obx(() {
          switch (controller.currentStep.value) {
            case 0:
              return const PersonalInfoStep();
            case 1:
              return const AcademicDetailsStep();
            case 2:
              return const ContactInfoStep();
            case 3:
              return const AdditionalDetailsStep();
            case 4:
              return const ReviewStep();
            case 5:
              return const DocumentUploadStep();
            default:
              return const PersonalInfoStep();
          }
        }),
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Obx(
        () => Row(
          children: [
            // Previous button
            if (controller.currentStep.value > 0)
              Expanded(
                child: ElevatedButton(
                  onPressed: controller.previousStep,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.borderColor,
                    foregroundColor: AppColor.textPrimary,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.arrow_back_rounded, size: 20.sp),
                      SizedBox(width: 8.w),
                      Text(
                        'Previous',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            if (controller.currentStep.value > 0) SizedBox(width: 16.w),

            // Next/Submit button
            Expanded(
              child: Builder(
                builder: (context) {
                  final isLastStep = controller.currentStep.value == 5;
                  final isFormValid = controller.isFormValid.value;
                  final isDocumentStep = controller.currentStep.value == 5;
                  print("isFormValid: " + isFormValid.toString());
                  return ElevatedButton(
                    onPressed: isFormValid || isDocumentStep
                        ? (isLastStep
                              ? controller.uploadDocuments
                              : controller.nextStep)
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: (isFormValid || isDocumentStep)
                          ? AppColor.primaryColor
                          : AppColor.borderColor,
                      foregroundColor: (isFormValid || isDocumentStep)
                          ? Colors.white
                          : AppColor.textSecondary,
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          isLastStep ? 'Upload Documents' : 'Next',
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: (isFormValid || isDocumentStep)
                                ? Colors.white
                                : AppColor.textSecondary,
                          ),
                        ),
                        if (!isLastStep) ...[
                          SizedBox(width: 8.w),
                          Icon(Icons.arrow_forward_rounded, size: 20.sp),
                        ],
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
