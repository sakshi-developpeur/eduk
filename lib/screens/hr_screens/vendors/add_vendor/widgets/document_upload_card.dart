import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import '../controllers/vendor_document_controller.dart';

class DocumentUploadCard extends StatelessWidget {
  final String documentType;
  final VendorDocumentController controller;

  const DocumentUploadCard({
    super.key,
    required this.documentType,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final isRequired = controller.isDocumentRequired(documentType);
    final displayName = controller.getDocumentDisplayName(documentType);
    final description = controller.getDocumentDescription(documentType);

    return Obx(() {
      final file = controller.getFile(documentType);
      final hasError = controller.fileErrors.containsKey(documentType);
      final errorMessage = controller.fileErrors[documentType];

      return Container(
        margin: AppPaddings.only(bottom: 16),
        padding: AppPaddings.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: AppRadius.all(12),
          border: Border.all(
            color: hasError ? Colors.red : Colors.grey[300]!,
            width: hasError ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Icon(
                  _getDocumentIcon(documentType),
                  color: hasError ? Colors.red : AppColor.primaryColor,
                  size: 20,
                ),
                Spacing.w(8),
                Expanded(
                  child: Text(
                    displayName,
                    style: MyTextTheme.bold(16, Colors.black87),
                  ),
                ),
                if (isRequired)
                  Container(
                    padding: AppPaddings.symmetric(h: 8, v: 4),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      borderRadius: AppRadius.all(4),
                    ),
                    child: Text('Required', style: MyTextTheme.smallBCB),
                  ),
              ],
            ),

            Spacing.h(8),

            // Description
            Text(description, style: MyTextTheme.smallBCB),

            Spacing.h(12),

            // File display or upload button
            if (file != null) ...[
              _buildFileDisplay(file, context),
            ] else ...[
              _buildUploadButton(context),
            ],

            // Error message
            if (hasError) ...[
              Spacing.h(8),
              Row(
                children: [
                  Icon(Icons.error_outline, color: Colors.red, size: 16),
                  Spacing.w(4),
                  Expanded(
                    child: Text(errorMessage!, style: MyTextTheme.smallBCB),
                  ),
                ],
              ),
            ],
          ],
        ),
      );
    });
  }

  Widget _buildFileDisplay(File file, BuildContext context) {
    final fileName = controller.getFileName(file);
    final fileSize = controller.getFileSizeInMB(file);
    final isImage = _isImageFile(file);

    return Container(
      padding: AppPaddings.all(12),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        borderRadius: AppRadius.all(8),
        border: Border.all(color: Colors.green.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(
            isImage ? Icons.image : Icons.description,
            color: Colors.green,
            size: 24,
          ),
          Spacing.w(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fileName,
                  style: MyTextTheme.mediumBCB,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Spacing.h(2),
                Text(
                  '${fileSize.toStringAsFixed(1)} MB',
                  style: MyTextTheme.smallBCB,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => controller.removeFile(documentType),
            icon: const Icon(Icons.close, color: Colors.red),
            tooltip: 'Remove file',
          ),
        ],
      ),
    );
  }

  Widget _buildUploadButton(BuildContext context) {
    return GestureDetector(
      onTap: () => controller.pickFile(documentType, context),
      child: Container(
        width: double.infinity,
        padding: AppPaddings.symmetric(v: 16, h: 12),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: AppRadius.all(8),
          border: Border.all(
            color: Colors.grey[300]!,
            style: BorderStyle.solid,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            Icon(
              Icons.cloud_upload_outlined,
              color: Colors.grey[400],
              size: 32,
            ),
            Spacing.h(8),
            Text(
              'Tap to upload ${controller.getDocumentDisplayName(documentType)}',
              style: MyTextTheme.mediumBCB,
              textAlign: TextAlign.center,
            ),
            Spacing.h(4),
            Text(
              'Supported: ${_getSupportedFormats(documentType)}',
              style: MyTextTheme.smallBCB,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  IconData _getDocumentIcon(String documentType) {
    switch (documentType) {
      case 'gstRegistration':
        return Icons.business_center;
      case 'apeda':
        return Icons.agriculture;
      case 'aadharCard':
        return Icons.credit_card;
      case 'vendorImg':
        return Icons.person;
      case 'drivingLicense':
        return Icons.drive_eta;
      case 'pancard':
        return Icons.account_balance;
      case 'fssai':
        return Icons.restaurant;
      default:
        return Icons.description;
    }
  }

  bool _isImageFile(File file) {
    final extension = file.path.split('.').last.toLowerCase();
    return ['jpg', 'jpeg', 'png', 'gif'].contains(extension);
  }

  String _getSupportedFormats(String documentType) {
    switch (documentType) {
      case 'vendorImg':
        return 'JPG, PNG, GIF';
      default:
        return 'PDF, JPG, PNG';
    }
  }
}
