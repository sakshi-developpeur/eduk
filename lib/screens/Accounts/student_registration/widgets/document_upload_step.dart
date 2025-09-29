import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/common/image_picker.dart';
import '../controllers/student_registration_controller.dart';

class DocumentUploadStep extends StatelessWidget {
  const DocumentUploadStep({super.key});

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

              // Document upload sections
              _buildDocumentSections(controller),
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
          'Document Upload',
          style: MyTextTheme.largeBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'Upload required documents for student registration',
          style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textSecondary),
        ),
      ],
    );
  }

  Widget _buildDocumentSections(StudentRegistrationController controller) {
    return Column(
      children: [
        // Student Image
        Obx(
          () => _buildDocumentCard(
            'Student Photo',
            'Upload student\'s recent photograph',
            controller.studentImg.value,
            () => _pickImage(controller, 'studentImg'),
            Icons.person_rounded,
            isRequired: true,
          ),
        ),

        SizedBox(height: 20.h),

        // Student Aadhar
        Obx(
          () => _buildDocumentCard(
            'Student Aadhar Card',
            'Upload student\'s Aadhar card',
            controller.studentAadhar.value,
            () => _pickImage(controller, 'studentAadhar'),
            Icons.credit_card_rounded,
            isRequired: true,
          ),
        ),

        SizedBox(height: 20.h),

        // Father Aadhar
        Obx(
          () => _buildDocumentCard(
            'Father\'s Aadhar Card',
            'Upload father\'s Aadhar card',
            controller.fatherAadhar.value,
            () => _pickImage(controller, 'fatherAadhar'),
            Icons.man_rounded,
            isRequired: true,
          ),
        ),

        SizedBox(height: 20.h),

        // Mother Aadhar
        Obx(
          () => _buildDocumentCard(
            'Mother\'s Aadhar Card',
            'Upload mother\'s Aadhar card',
            controller.motherAadhar.value,
            () => _pickImage(controller, 'motherAadhar'),
            Icons.woman_rounded,
            isRequired: true,
          ),
        ),

        SizedBox(height: 20.h),

        // Birth Certificate
        Obx(
          () => _buildDocumentCard(
            'Birth Certificate',
            'Upload student\'s birth certificate',
            controller.birthCertificate.value,
            () => _pickImage(controller, 'birthCertificate'),
            Icons.description_rounded,
            isRequired: true,
          ),
        ),

        SizedBox(height: 20.h),

        // Transfer Certificate
        Obx(
          () => _buildDocumentCard(
            'Transfer Certificate',
            'Upload transfer certificate from previous school',
            controller.transferCertificate.value,
            () => _pickImage(controller, 'transferCertificate'),
            Icons.school_rounded,
            isRequired: false,
          ),
        ),

        SizedBox(height: 32.h),

        // Upload Progress
        Obx(
          () => controller.isUploading.value
              ? Column(
                  children: [
                    LinearProgressIndicator(
                      backgroundColor: AppColor.borderColor,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColor.primaryColor,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'Uploading documents...',
                      style: MyTextTheme.mediumBCN.copyWith(
                        color: AppColor.textSecondary,
                      ),
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildDocumentCard(
    String title,
    String description,
    File? file,
    VoidCallback onTap,
    IconData icon, {
    bool isRequired = false,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: file != null ? AppColor.successColor : AppColor.borderColor,
          width: file != null ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: file != null
                    ? AppColor.successColor
                    : AppColor.textSecondary,
                size: 24.sp,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          title,
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (isRequired) ...[
                          SizedBox(width: 4.w),
                          Text(
                            '*',
                            style: MyTextTheme.mediumBCB.copyWith(
                              color: AppColor.errorColor,
                            ),
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      description,
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: onTap,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: file != null
                        ? AppColor.successColor
                        : AppColor.primaryColor,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    file != null ? 'Change' : 'Upload',
                    style: MyTextTheme.smallBCB.copyWith(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
          if (file != null) ...[
            SizedBox(height: 12.h),
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppColor.backgroundColor,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: AppColor.borderColor),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle_rounded,
                    color: AppColor.successColor,
                    size: 20.sp,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      file.path.split('/').last,
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.textPrimary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _removeFile(file.path),
                    child: Icon(
                      Icons.close_rounded,
                      color: AppColor.errorColor,
                      size: 20.sp,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _pickImage(
    StudentRegistrationController controller,
    String documentType,
  ) async {
    try {
      final File? imageFile = await ImagePickerHelper.pickImage(Get.context!);
      if (imageFile != null) {
        controller.setDocumentFile(documentType, imageFile);
      }
    } catch (e) {
      print('Error picking image: $e');
      Get.snackbar(
        'Error',
        'Failed to pick image. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColor.errorColor,
        colorText: Colors.white,
      );
    }
  }

  void _removeFile(String filePath) {
    // This will be handled by the controller
    Get.find<StudentRegistrationController>().removeDocumentFile(filePath);
  }
}
