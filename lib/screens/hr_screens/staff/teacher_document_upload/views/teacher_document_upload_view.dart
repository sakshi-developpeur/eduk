import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import 'package:venture_edu_pro/screens/hr_screens/staff/controllers/teacher_document_controller.dart';
import '../widgets/document_upload_card.dart';
import '../widgets/upload_progress_widget.dart';

class TeacherDocumentUploadView extends BasePage<TeacherDocumentController> {
  const TeacherDocumentUploadView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(title: 'Upload Teacher Documents'),
      body: Obx(() {
        if (controller.isLoading) {
          return const LoadingWidget();
        }

        return SingleChildScrollView(
          padding: AppPaddings.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              _buildHeader(),
              Spacing.h(16),

              // Upload Progress
              if (controller.isUploading.value)
                UploadProgressWidget(controller: controller),

              Spacing.h(16),

              // Document Upload Cards
              _buildDocumentCards(controller),

              Spacing.h(24),

              // Action Buttons
              _buildActionButtons(controller),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(8),
        border: Border.all(color: AppColor.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.upload_file,
                color: AppColor.primaryColor,
                size: 24.sp,
              ),
              Spacing.w(8),
              Text(
                'Teacher Document Upload',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.surfaceColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Spacing.h(8),
          Text(
            'Please upload the required documents for the teacher. You can upload images (JPG, PNG) or PDF files. Maximum file size is 10MB.',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentCards(TeacherDocumentController controller) {
    return Column(
      children: [
        // Teacher Image
        DocumentUploadCard(
          title: 'Teacher Image',
          subtitle: 'Upload teacher\'s profile photo',
          icon: Icons.person,
          isRequired: true,
          file: controller.teacherImage.value,
          error: controller.fileErrors['teacherImage'],
          onPickFile: (context) => controller.pickFile('teacherImage', context),
          onRemoveFile: () => controller.removeFile('teacherImage'),
          allowedTypes: 'JPG, PNG, GIF',
        ),

        Spacing.h(12),

        // Resume
        DocumentUploadCard(
          title: 'Resume',
          subtitle: 'Upload teacher\'s resume/CV',
          icon: Icons.description,
          isRequired: true,
          file: controller.resume.value,
          error: controller.fileErrors['resume'],
          onPickFile: (context) => controller.pickFile('resume', context),
          onRemoveFile: () => controller.removeFile('resume'),
          allowedTypes: 'PDF, JPG, PNG',
        ),

        Spacing.h(12),

        // Leaving Letter
        DocumentUploadCard(
          title: 'Leaving Letter',
          subtitle: 'Upload leaving letter from previous institution',
          icon: Icons.assignment,
          isRequired: false,
          file: controller.leavingLetter.value,
          error: controller.fileErrors['leavingLetter'],
          onPickFile: (context) =>
              controller.pickFile('leavingLetter', context),
          onRemoveFile: () => controller.removeFile('leavingLetter'),
          allowedTypes: 'PDF, JPG, PNG',
        ),

        Spacing.h(12),

        // Aadhar Image
        DocumentUploadCard(
          title: 'Aadhar Card',
          subtitle: 'Upload Aadhar card copy',
          icon: Icons.credit_card,
          isRequired: true,
          file: controller.aadharImg.value,
          error: controller.fileErrors['aadharImg'],
          onPickFile: (context) => controller.pickFile('aadharImg', context),
          onRemoveFile: () => controller.removeFile('aadharImg'),
          allowedTypes: 'PDF, JPG, PNG',
        ),

        Spacing.h(12),

        // Pay Slip
        DocumentUploadCard(
          title: 'Pay Slip',
          subtitle: 'Upload latest pay slip',
          icon: Icons.receipt,
          isRequired: false,
          file: controller.paySlip.value,
          error: controller.fileErrors['paySlip'],
          onPickFile: (context) => controller.pickFile('paySlip', context),
          onRemoveFile: () => controller.removeFile('paySlip'),
          allowedTypes: 'PDF, JPG, PNG',
        ),

        Spacing.h(12),

        // Teacher Signature
        DocumentUploadCard(
          title: 'Teacher Signature',
          subtitle: 'Upload teacher\'s signature',
          icon: Icons.edit,
          isRequired: false,
          file: controller.teacherSign.value,
          error: controller.fileErrors['teacherSign'],
          onPickFile: (context) => controller.pickFile('teacherSign', context),
          onRemoveFile: () => controller.removeFile('teacherSign'),
          allowedTypes: 'PDF, JPG, PNG',
        ),
      ],
    );
  }

  Widget _buildActionButtons(TeacherDocumentController controller) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: controller.isUploading.value
                ? null
                : controller.skipUpload,
            style: OutlinedButton.styleFrom(
              padding: AppPaddings.vertical(16),
              side: BorderSide(color: AppColor.borderColor),
              shape: RoundedRectangleBorder(borderRadius: AppRadius.all(8)),
            ),
            child: Text(
              'Skip for Now',
              style: MyTextTheme.mediumBCB.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColor.textSecondary,
              ),
            ),
          ),
        ),

        Spacing.w(12),

        Expanded(
          flex: 2,
          child: Obx(
            () => ElevatedButton(
              onPressed: controller.isUploading.value
                  ? null
                  : controller.uploadDocuments,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.primaryColor,
                padding: AppPaddings.vertical(16),
                shape: RoundedRectangleBorder(borderRadius: AppRadius.all(8)),
              ),
              child: controller.isUploading.value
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
                      'Upload Documents',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.surfaceColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
