import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/notice_models.dart';
import '../../services/notice_service.dart';

class AddNoticeController extends BaseController {
  final NoticeService _noticeService = NoticeService();

  // Form data
  final Rx<NoticeFormData> formData = NoticeFormData().obs;
  final RxBool isFormValid = false.obs;
  final RxBool isEditMode = false.obs;

  // TextEditingControllers
  late TextEditingController titleController;
  late TextEditingController contentController;

  // Status options
  final List<String> statusOptions = ['pending', 'approved', 'rejected'];

  @override
  void onInit() {
    super.onInit();
    _initializeControllers();
    _setupControllerListeners();
    _checkEditMode();
  }

  @override
  void onClose() {
    titleController.dispose();
    contentController.dispose();
    super.onClose();
  }

  /// Initialize text controllers
  void _initializeControllers() {
    titleController = TextEditingController();
    contentController = TextEditingController();
  }

  /// Setup listeners for text controllers
  void _setupControllerListeners() {
    titleController.addListener(() {
      formData.value.title = titleController.text;
      _validateForm();
    });
    contentController.addListener(() {
      formData.value.content = contentController.text;
      _validateForm();
    });
  }

  /// Check if we're in edit mode
  void _checkEditMode() {
    final notice = Get.arguments as NoticeModel?;
    if (notice != null) {
      isEditMode.value = true;
      _setFormDataForEdit(notice);
    }
  }

  /// Set form data for editing
  void _setFormDataForEdit(NoticeModel notice) {
    formData.value.setDataFromNotice(notice);
    titleController.text = formData.value.title;
    contentController.text = formData.value.content;
    // Ensure status has a valid value
    if (formData.value.status.isEmpty) {
      formData.value.status = 'pending';
    }
    _validateForm();
  }

  /// Update form field
  void updateFormField(String field, dynamic value) {
    switch (field) {
      case 'title':
        formData.value.title = value.toString();
        break;
      case 'content':
        formData.value.content = value.toString();
        break;
      case 'status':
        formData.value.status = value.toString();
        break;
    }
    _validateForm();
  }

  /// Validate form
  void _validateForm() {
    final data = formData.value;
    bool isValid =
        data.title.trim().isNotEmpty && data.content.trim().isNotEmpty;
    isFormValid.value = isValid;
  }

  /// Submit notice (add or update)
  Future<void> submitNotice() async {
    if (!isFormValid.value) {
      showErrorMessage(message: 'Please fill all required fields');
      return;
    }

    try {
      setLoadingState(true);

      final notice = NoticeModel(
        noticeId: isEditMode.value ? formData.value.noticeId : null,
        title: formData.value.title,
        content: formData.value.content,
        status: formData.value.status.isNotEmpty
            ? formData.value.status
            : 'pending',
      );

      Map<String, dynamic> result;

      if (isEditMode.value) {
        result = await _noticeService.updateNotice(notice);
      } else {
        result = await _noticeService.addNotice(notice);
      }

      if (result['success']) {
        Get.back(result: true);
        showSuccessMessage(message: result['message']);
      } else {
        showErrorMessage(message: result['message']);
      }
    } catch (e) {
      print('Error submitting notice: $e');
      showErrorMessage(message: 'Failed to submit notice');
    } finally {
      setLoadingState(false);
    }
  }

  /// Clear form
  void clearForm() {
    formData.value.clear();
    titleController.clear();
    contentController.clear();
    isEditMode.value = false;
    _validateForm();
  }

  /// Get page title
  String get pageTitle => isEditMode.value ? 'Edit Notice' : 'Add Notice';

  /// Get submit button text
  String get submitButtonText =>
      isEditMode.value ? 'Update Notice' : 'Add Notice';
}
