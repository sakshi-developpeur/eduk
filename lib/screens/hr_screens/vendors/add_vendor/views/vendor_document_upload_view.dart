import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/data_modal/vendor_document_models.dart';
import '../controllers/vendor_document_controller.dart';
import '../widgets/document_upload_card.dart';

class VendorDocumentUploadView extends BasePage<VendorDocumentController> {
  const VendorDocumentUploadView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(title: 'Vendor Document Upload'),
      body: _buildBody(controller),
    );
  }
}

Widget _buildBody(VendorDocumentController controller) {
  return SingleChildScrollView(
    padding: AppPaddings.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header section
        _buildHeaderSection(controller),

        Spacing.h(24),

        // Document upload cards
        _buildDocumentCards(controller),

        Spacing.h(32),

        // Action buttons
        _buildActionButtons(controller),

        Spacing.h(100), // Extra space for bottom
      ],
    ),
  );
}

Widget _buildHeaderSection(VendorDocumentController controller) {
  return Container(
    padding: AppPaddings.all(20),
    decoration: BoxDecoration(
      color: AppColor.primaryColor.withOpacity(0.1),
      borderRadius: AppRadius.all(12),
      border: Border.all(color: AppColor.primaryColor.withOpacity(0.3)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.upload_file, color: AppColor.primaryColor, size: 24),
            Spacing.w(8),
            Text(
              'Vendor Document Upload',
              style: MyTextTheme.bold(18, AppColor.primaryColor),
            ),
          ],
        ),
        Spacing.h(12),
        Text(
          'Upload the required documents for vendor verification. You can skip this step and upload documents later.',
          style: MyTextTheme.mediumBCB,
        ),
        Spacing.h(8),
        Container(
          padding: AppPaddings.symmetric(h: 8, v: 4),
          decoration: BoxDecoration(
            color: Colors.orange.withOpacity(0.1),
            borderRadius: AppRadius.all(4),
          ),
          child: Text(
            'Required documents are marked with red "Required" badge',
            style: MyTextTheme.smallBCB,
          ),
        ),
      ],
    ),
  );
}

Widget _buildDocumentCards(VendorDocumentController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('Documents', style: MyTextTheme.bold(16, Colors.black87)),
      Spacing.h(16),
      ...VendorDocumentType.allTypes.map(
        (documentType) => DocumentUploadCard(
          documentType: documentType,
          controller: controller,
        ),
      ),
    ],
  );
}

Widget _buildActionButtons(VendorDocumentController controller) {
  return Obx(() {
    return Column(
      children: [
        // Upload button
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: controller.isUploading.value
                ? null
                : () => controller.uploadDocuments(),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: AppRadius.all(8)),
              elevation: 2,
            ),
            child: controller.isUploading.value
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      ),
                      Spacing.w(8),
                      Text(
                        'Uploading...',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.upload, size: 20),
                      Spacing.w(8),
                      Text(
                        'Upload Documents',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
          ),
        ),

        Spacing.h(12),

        // Skip button
        SizedBox(
          width: double.infinity,
          height: 50,
          child: OutlinedButton(
            onPressed: controller.isUploading.value
                ? null
                : () => _showSkipDialog(controller),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.grey[600],
              side: BorderSide(color: Colors.grey[300]!),
              shape: RoundedRectangleBorder(borderRadius: AppRadius.all(8)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.skip_next, size: 20),
                Spacing.w(8),
                Text('Skip for Now', style: MyTextTheme.mediumBCB),
              ],
            ),
          ),
        ),

        // Upload message
        if (controller.uploadMessage.value.isNotEmpty) ...[
          Spacing.h(16),
          Container(
            padding: AppPaddings.all(12),
            decoration: BoxDecoration(
              color: controller.uploadMessage.value.contains('success')
                  ? Colors.green.withOpacity(0.1)
                  : Colors.red.withOpacity(0.1),
              borderRadius: AppRadius.all(8),
              border: Border.all(
                color: controller.uploadMessage.value.contains('success')
                    ? Colors.green
                    : Colors.red,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  controller.uploadMessage.value.contains('success')
                      ? Icons.check_circle
                      : Icons.error,
                  color: controller.uploadMessage.value.contains('success')
                      ? Colors.green
                      : Colors.red,
                  size: 20,
                ),
                Spacing.w(8),
                Expanded(
                  child: Text(
                    controller.uploadMessage.value,
                    style: MyTextTheme.mediumBCB,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  });
}

void _showSkipDialog(VendorDocumentController controller) {
  Get.dialog(
    AlertDialog(
      title: Text(
        'Skip Document Upload',
        style: MyTextTheme.bold(16, Colors.black87),
      ),
      content: Text(
        'Are you sure you want to skip document upload? You can upload documents later from the vendor list.',
        style: MyTextTheme.mediumBCB,
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: Text('Cancel', style: MyTextTheme.mediumBCB),
        ),
        ElevatedButton(
          onPressed: () {
            Get.back();
            controller.skipUpload();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
          ),
          child: Text('Skip', style: MyTextTheme.mediumBCB),
        ),
      ],
    ),
  );
}
