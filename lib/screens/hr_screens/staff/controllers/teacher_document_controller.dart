import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/app_manager/common/image_picker.dart';
import '../services/teacher_document_service.dart';

class TeacherDocumentController extends BaseController {
  final TeacherDocumentService _documentService = TeacherDocumentService();

  // Teacher ID
  int? teacherId;

  // File states
  final Rx<File?> teacherImage = Rx<File?>(null);
  final Rx<File?> resume = Rx<File?>(null);
  final Rx<File?> leavingLetter = Rx<File?>(null);
  final Rx<File?> aadharImg = Rx<File?>(null);
  final Rx<File?> paySlip = Rx<File?>(null);
  final Rx<File?> teacherSign = Rx<File?>(null);

  // Upload state
  final RxBool isUploading = false.obs;
  final RxString uploadMessage = ''.obs;

  // File validation errors
  final RxMap<String, String> fileErrors = <String, String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    // Get teacher ID from arguments
    teacherId = Get.arguments?['teacherId'];
  }

  /// Pick file for specific document type
  Future<void> pickFile(String documentType, BuildContext context) async {
    try {
      final allowedExtensions = _getAllowedExtensions(documentType);
      final title = _getDocumentTitle(documentType);

      File? file;

      // Use different picker based on document type
      if (documentType == 'teacherImage') {
        // For teacher image, use the original image picker
        file = await ImagePickerHelper.pickImage(context);
      } else {
        // For other documents, use the enhanced document picker
        file = await ImagePickerHelper.pickDocument(
          context: context,
          title: title,
          allowedExtensions: allowedExtensions,
          maxSizeInMB: 10.0,
        );
      }

      if (file != null) {
        // Validate file
        if (!_validateFile(file, documentType)) {
          return;
        }

        // Set the file based on document type
        switch (documentType) {
          case 'teacherImage':
            teacherImage.value = file;
            break;
          case 'resume':
            resume.value = file;
            break;
          case 'leavingLetter':
            leavingLetter.value = file;
            break;
          case 'aadharImg':
            aadharImg.value = file;
            break;
          case 'paySlip':
            paySlip.value = file;
            break;
          case 'teacherSign':
            teacherSign.value = file;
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
      case 'teacherImage':
        teacherImage.value = null;
        break;
      case 'resume':
        resume.value = null;
        break;
      case 'leavingLetter':
        leavingLetter.value = null;
        break;
      case 'aadharImg':
        aadharImg.value = null;
        break;
      case 'paySlip':
        paySlip.value = null;
        break;
      case 'teacherSign':
        teacherSign.value = null;
        break;
    }
    fileErrors.remove(documentType);
  }

  /// Upload all documents
  Future<void> uploadDocuments() async {
    if (teacherId == null) {
      showErrorMessage(message: 'Teacher ID not found');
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
      final result = await _documentService.uploadTeacherDocuments(
        teacherId: teacherId!,
        teacherImage: teacherImage.value,
        resume: resume.value,
        leavingLetter: leavingLetter.value,
        aadharImg: aadharImg.value,
        paySlip: paySlip.value,
        teacherSign: teacherSign.value,
      );

      if (result['success']) {
        uploadMessage.value = result['message'];
        showSuccessMessage(message: result['message']);

        // Navigate back to all teachers or show success
        Get.back();
        Get.back(); // Go back to all teachers list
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
    Get.back(); // Go back to all teachers list
  }

  /// Get allowed file extensions for document type
  List<String> _getAllowedExtensions(String documentType) {
    switch (documentType) {
      case 'teacherImage':
        return ['jpg', 'jpeg', 'png', 'gif'];
      case 'resume':
      case 'leavingLetter':
      case 'aadharImg':
      case 'paySlip':
      case 'teacherSign':
        return ['pdf', 'jpg', 'jpeg', 'png'];
      default:
        return [];
    }
  }

  /// Get document title for picker
  String _getDocumentTitle(String documentType) {
    switch (documentType) {
      case 'teacherImage':
        return 'Select Teacher Image';
      case 'resume':
        return 'Select Resume';
      case 'leavingLetter':
        return 'Select Leaving Letter';
      case 'aadharImg':
        return 'Select Aadhar Card';
      case 'paySlip':
        return 'Select Pay Slip';
      case 'teacherSign':
        return 'Select Teacher Signature';
      default:
        return 'Select Document';
    }
  }

  /// Validate file
  bool _validateFile(File file, String documentType) {
    // Clear previous error
    fileErrors.remove(documentType);

    // Check file type
    if (!_documentService.isValidFileType(file, documentType)) {
      String allowedTypes = _getAllowedExtensions(documentType).join(', ');
      fileErrors[documentType] = 'Invalid file type. Allowed: $allowedTypes';
      showErrorMessage(message: fileErrors[documentType]!);
      return false;
    }

    // Check file size
    if (!_documentService.isValidFileSize(file)) {
      fileErrors[documentType] = 'File size too large. Maximum 10MB allowed';
      showErrorMessage(message: fileErrors[documentType]!);
      return false;
    }

    return true;
  }

  /// Check if any file is selected
  bool _hasAnyFile() {
    return teacherImage.value != null ||
        resume.value != null ||
        leavingLetter.value != null ||
        aadharImg.value != null ||
        paySlip.value != null ||
        teacherSign.value != null;
  }

  /// Get file name for display
  String getFileName(File? file) {
    if (file == null) return '';
    return _documentService.getFileName(file);
  }

  /// Get file size for display
  String getFileSize(File? file) {
    if (file == null) return '';
    return '${_documentService.getFileSizeInMB(file).toStringAsFixed(2)} MB';
  }

  /// Get file extension for display
  String getFileExtension(File? file) {
    if (file == null) return '';
    return _documentService.getFileExtension(file).toUpperCase();
  }

  /// Check if all required documents are uploaded
  bool get hasAllRequiredDocuments {
    return teacherImage.value != null &&
        resume.value != null &&
        aadharImg.value != null;
  }

  /// Get upload progress message
  String get uploadProgressMessage {
    if (isUploading.value) {
      return 'Uploading documents...';
    }
    return uploadMessage.value;
  }
}
