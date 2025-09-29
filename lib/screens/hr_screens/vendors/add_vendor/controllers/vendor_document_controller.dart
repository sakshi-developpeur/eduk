import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/app_manager/common/image_picker.dart';
import 'package:venture_edu_pro/data_modal/vendor_document_models.dart';
import '../services/vendor_document_service.dart';

class VendorDocumentController extends BaseController {
  final VendorDocumentService _documentService = VendorDocumentService();

  // Vendor ID
  int? vendorId;

  // File states
  final Rx<File?> gstRegistration = Rx<File?>(null);
  final Rx<File?> apeda = Rx<File?>(null);
  final Rx<File?> aadharCard = Rx<File?>(null);
  final Rx<File?> vendorImg = Rx<File?>(null);
  final Rx<File?> drivingLicense = Rx<File?>(null);
  final Rx<File?> pancard = Rx<File?>(null);
  final Rx<File?> fssai = Rx<File?>(null);

  // Upload state
  final RxBool isUploading = false.obs;
  final RxString uploadMessage = ''.obs;

  // File validation errors
  final RxMap<String, String> fileErrors = <String, String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    // Get vendor ID from arguments
    vendorId = Get.arguments?['vendorId'];
  }

  /// Pick file for specific document type
  Future<void> pickFile(String documentType, BuildContext context) async {
    try {
      final allowedExtensions = _documentService.getAllowedExtensions(
        documentType,
      );
      final title = VendorDocumentType.getDisplayName(documentType);
      final maxSizeInMB = _documentService.getMaxFileSize(documentType);

      File? file;

      // Use different picker based on document type
      if (documentType == 'vendorImg') {
        // For vendor image, use the original image picker
        file = await ImagePickerHelper.pickImage(context);
      } else {
        // For other documents, use the enhanced document picker
        file = await ImagePickerHelper.pickDocument(
          context: context,
          title: title,
          allowedExtensions: allowedExtensions,
          maxSizeInMB: maxSizeInMB,
        );
      }

      if (file != null) {
        // Validate file
        if (!_validateFile(file, documentType)) {
          return;
        }

        // Set the file based on document type
        switch (documentType) {
          case 'gstRegistration':
            gstRegistration.value = file;
            break;
          case 'apeda':
            apeda.value = file;
            break;
          case 'aadharCard':
            aadharCard.value = file;
            break;
          case 'vendorImg':
            vendorImg.value = file;
            break;
          case 'drivingLicense':
            drivingLicense.value = file;
            break;
          case 'pancard':
            pancard.value = file;
            break;
          case 'fssai':
            fssai.value = file;
            break;
        }

        // Clear any previous error for this document type
        fileErrors.remove(documentType);
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to pick file: $e');
    }
  }

  /// Remove file for specific document type
  void removeFile(String documentType) {
    switch (documentType) {
      case 'gstRegistration':
        gstRegistration.value = null;
        break;
      case 'apeda':
        apeda.value = null;
        break;
      case 'aadharCard':
        aadharCard.value = null;
        break;
      case 'vendorImg':
        vendorImg.value = null;
        break;
      case 'drivingLicense':
        drivingLicense.value = null;
        break;
      case 'pancard':
        pancard.value = null;
        break;
      case 'fssai':
        fssai.value = null;
        break;
    }
    fileErrors.remove(documentType);
  }

  /// Upload all documents
  Future<void> uploadDocuments() async {
    if (vendorId == null) {
      showErrorMessage(message: 'Vendor ID not found');
      return;
    }

    // Check if at least one file is selected
    if (!_hasAnyFile()) {
      showErrorMessage(
        message: 'Please select at least one document to upload',
      );
      return;
    }

    isUploading.value = true;
    uploadMessage.value = '';

    try {
      final result = await _documentService.uploadVendorDocuments(
        vendorId: vendorId!,
        gstRegistration: gstRegistration.value,
        apeda: apeda.value,
        aadharCard: aadharCard.value,
        vendorImg: vendorImg.value,
        drivingLicense: drivingLicense.value,
        pancard: pancard.value,
        fssai: fssai.value,
      );

      if (result['success']) {
        uploadMessage.value = result['message'];
        showSuccessMessage(message: result['message']);

        // Navigate back to vendor list
        Get.back();
        Get.back(); // Go back to vendor list
      } else {
        uploadMessage.value = result['message'];
        showErrorMessage(message: result['message']);
      }
    } catch (e) {
      uploadMessage.value = 'Error: $e';
      showErrorMessage(message: 'Failed to upload documents: $e');
    } finally {
      isUploading.value = false;
    }
  }

  /// Skip document upload
  void skipUpload() {
    Get.back();
    Get.back();
  }

  /// Get file for specific document type
  File? getFile(String documentType) {
    switch (documentType) {
      case 'gstRegistration':
        return gstRegistration.value;
      case 'apeda':
        return apeda.value;
      case 'aadharCard':
        return aadharCard.value;
      case 'vendorImg':
        return vendorImg.value;
      case 'drivingLicense':
        return drivingLicense.value;
      case 'pancard':
        return pancard.value;
      case 'fssai':
        return fssai.value;
      default:
        return null;
    }
  }

  /// Check if any file is selected
  bool _hasAnyFile() {
    return gstRegistration.value != null ||
        apeda.value != null ||
        aadharCard.value != null ||
        vendorImg.value != null ||
        drivingLicense.value != null ||
        pancard.value != null ||
        fssai.value != null;
  }

  /// Validate file
  bool _validateFile(File file, String documentType) {
    // Check file type
    if (!_documentService.isValidFileType(file, documentType)) {
      final allowedExtensions = _documentService.getAllowedExtensions(
        documentType,
      );
      fileErrors[documentType] =
          'Invalid file type. Allowed: ${allowedExtensions.join(', ').toUpperCase()}';
      return false;
    }

    // Check file size
    final maxSizeInMB = _documentService.getMaxFileSize(documentType);
    final fileSizeInMB = file.lengthSync() / (1024 * 1024);

    if (fileSizeInMB > maxSizeInMB) {
      fileErrors[documentType] =
          'File size too large. Maximum allowed: ${maxSizeInMB.toInt()} MB';
      return false;
    }

    return true;
  }

  /// Get file size in MB
  double getFileSizeInMB(File file) {
    return file.lengthSync() / (1024 * 1024);
  }

  /// Get file name from path
  String getFileName(File file) {
    return file.path.split('/').last;
  }

  /// Check if document is required
  bool isDocumentRequired(String documentType) {
    return VendorDocumentType.isRequired(documentType);
  }

  /// Get document display name
  String getDocumentDisplayName(String documentType) {
    return VendorDocumentType.getDisplayName(documentType);
  }

  /// Get document description
  String getDocumentDescription(String documentType) {
    return VendorDocumentType.getDescription(documentType);
  }
}
