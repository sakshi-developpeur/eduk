import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/teacher_feedback_models.dart';
import 'package:venture_edu_pro/data_modal/teacher_models.dart';
import '../services/teacher_feedback_service.dart';

class TeacherFeedbackController extends BaseController {
  final TeacherFeedbackService _feedbackService = TeacherFeedbackService();

  // Form data
  final Rx<TeacherFeedbackFormData> formData = TeacherFeedbackFormData().obs;
  final RxBool isFormValid = false.obs;

  // TextEditingControllers
  late TextEditingController teacherNameController;
  late TextEditingController emailController;
  late TextEditingController contactController;
  late TextEditingController positionController;
  late TextEditingController descriptionController;
  late TextEditingController departmentNameController;
  late TextEditingController interviewDateController;
  late TextEditingController interviewTimeController;
  late TextEditingController interviewDurationController;
  late TextEditingController interviewrNameController;
  late TextEditingController designationNameController;
  late TextEditingController hrNameController;

  // Teachers list for dropdown
  final RxList<TeacherModel> allTeachers = <TeacherModel>[].obs;
  final Rx<TeacherModel?> selectedTeacher = Rx<TeacherModel?>(null);

  // Dropdown options
  final List<String> interviewModeOptions = InterviewMode.allModes;
  final List<String> departmentOptions = DepartmentOptions.departments;

  @override
  void onInit() {
    super.onInit();
    _initializeControllers();
    _setupControllerListeners();
    _loadTeachers();
  }

  @override
  void onClose() {
    teacherNameController.dispose();
    emailController.dispose();
    contactController.dispose();
    positionController.dispose();
    descriptionController.dispose();
    departmentNameController.dispose();
    interviewDateController.dispose();
    interviewTimeController.dispose();
    interviewDurationController.dispose();
    interviewrNameController.dispose();
    designationNameController.dispose();
    hrNameController.dispose();
    super.onClose();
  }

  /// Initialize text controllers
  void _initializeControllers() {
    teacherNameController = TextEditingController();
    emailController = TextEditingController();
    contactController = TextEditingController();
    positionController = TextEditingController();
    descriptionController = TextEditingController();
    departmentNameController = TextEditingController();
    interviewDateController = TextEditingController();
    interviewTimeController = TextEditingController();
    interviewDurationController = TextEditingController();
    interviewrNameController = TextEditingController();
    designationNameController = TextEditingController();
    hrNameController = TextEditingController();
  }

  /// Setup listeners for text controllers
  void _setupControllerListeners() {
    teacherNameController.addListener(() {
      formData.value.teacherName = teacherNameController.text;
      _validateForm();
    });
    emailController.addListener(() {
      formData.value.email = emailController.text;
      _validateForm();
    });
    contactController.addListener(() {
      formData.value.contact = contactController.text;
      _validateForm();
    });
    positionController.addListener(() {
      formData.value.position = positionController.text;
      _validateForm();
    });
    descriptionController.addListener(() {
      formData.value.description = descriptionController.text;
      _validateForm();
    });
    departmentNameController.addListener(() {
      formData.value.departmentName = departmentNameController.text;
      _validateForm();
    });
    interviewDateController.addListener(() {
      formData.value.interviewDate = interviewDateController.text;
      _validateForm();
    });
    interviewTimeController.addListener(() {
      // Don't update formData from controller text for time field
      // as it contains display format, not ISO format
      _validateForm();
    });
    interviewDurationController.addListener(() {
      formData.value.interviewDuration = interviewDurationController.text;
      _validateForm();
    });
    interviewrNameController.addListener(() {
      formData.value.interviewrName = interviewrNameController.text;
      _validateForm();
    });
    designationNameController.addListener(() {
      formData.value.designationName = designationNameController.text;
      _validateForm();
    });
    hrNameController.addListener(() {
      formData.value.hrName = hrNameController.text;
      _validateForm();
    });
  }

  /// Load all teachers
  Future<void> _loadTeachers() async {
    try {
      setLoadingState(true);
      final teachersList = await _feedbackService.getAllTeachers();
      allTeachers.assignAll(teachersList);
    } catch (e) {
      print('Error loading teachers: $e');
      showErrorMessage(message: 'Failed to load teachers');
    } finally {
      setLoadingState(false);
    }
  }

  /// Update form field
  void updateFormField(String field, dynamic value) {
    switch (field) {
      case 'teacherName':
        formData.value.teacherName = value.toString();
        break;
      case 'email':
        formData.value.email = value.toString();
        break;
      case 'contact':
        formData.value.contact = value.toString();
        break;
      case 'position':
        formData.value.position = value.toString();
        break;
      case 'description':
        formData.value.description = value.toString();
        break;
      case 'departmentName':
        formData.value.departmentName = value.toString();
        break;
      case 'interviewDate':
        formData.value.interviewDate = value.toString();
        break;
      case 'interviewTime':
        formData.value.interviewTime = value.toString();
        break;
      case 'interviewMode':
        formData.value.interviewMode = value.toString();
        break;
      case 'interviewDuration':
        formData.value.interviewDuration = value.toString();
        break;
      case 'interviewrName':
        formData.value.interviewrName = value.toString();
        break;
      case 'designationName':
        formData.value.designationName = value.toString();
        break;
      case 'hrName':
        formData.value.hrName = value.toString();
        break;
    }
    _validateForm();
  }

  /// Select teacher from dropdown
  void selectTeacher(TeacherModel? teacher) {
    selectedTeacher.value = teacher;
    if (teacher != null) {
      formData.value.setDataFromTeacher(teacher);
      _updateControllersFromFormData();
    }
    _validateForm();
  }

  /// Update controllers from form data
  void _updateControllersFromFormData() {
    teacherNameController.text = formData.value.teacherName;
    emailController.text = formData.value.email;
    contactController.text = formData.value.contact;
    // Leave other fields empty for user to fill
  }

  /// Validate form
  void _validateForm() {
    final data = formData.value;
    bool isValid = data.isValid;
    isFormValid.value = isValid;
  }

  /// Public method to validate form (for external calls)
  void validateForm() {
    _validateForm();
  }

  /// Submit teacher feedback
  Future<void> submitFeedback() async {
    if (!isFormValid.value) {
      showErrorMessage(message: 'Please fill all required fields');
      return;
    }

    try {
      setLoadingState(true);

      final feedback = TeacherFeedbackModel(
        feedbackId: 0,
        teacherName: formData.value.teacherName,
        email: formData.value.email,
        contact: formData.value.contact,
        position: formData.value.position,
        description: formData.value.description,
        departmentName: formData.value.departmentName,
        interviewDate: formData.value.interviewDate,
        interviewTime: formData.value.interviewTime,
        interviewMode: formData.value.interviewMode,
        interviewDuration: formData.value.interviewDuration,
        interviewrName: formData.value.interviewrName,
        designationName: formData.value.designationName,
        hrName: formData.value.hrName,
        teacherId: formData.value.teacherId,
      );

      // Debug: Print the time being sent to backend

      final result = await _feedbackService.createTeacherFeedback(feedback);

      if (result['success']) {
        showSuccessMessage(message: result['message']);
        clearForm();
      } else {
        showErrorMessage(message: result['message']);
      }
    } catch (e) {
      print('Error submitting feedback: $e');
      showErrorMessage(message: 'Failed to submit feedback');
    } finally {
      setLoadingState(false);
    }
  }

  /// Clear form
  void clearForm() {
    formData.value.clear();
    teacherNameController.clear();
    emailController.clear();
    contactController.clear();
    positionController.clear();
    descriptionController.clear();
    departmentNameController.clear();
    interviewDateController.clear();
    interviewTimeController.clear();
    interviewDurationController.clear();
    interviewrNameController.clear();
    designationNameController.clear();
    hrNameController.clear();
    selectedTeacher.value = null;
    _validateForm();
  }

  /// Get teacher display name for dropdown
  String getTeacherDisplayName(TeacherModel teacher) {
    return teacher.fullName;
  }

  /// Get teacher email for dropdown
  String getTeacherEmail(TeacherModel teacher) {
    return teacher.email ?? 'No email';
  }

  /// Convert ISO time string to 12-hour format for display
  String convertToDisplayTime(String isoTimeString) {
    try {
      final DateTime dateTime = DateTime.parse(isoTimeString);
      final TimeOfDay timeOfDay = TimeOfDay.fromDateTime(dateTime);

      final int hour = timeOfDay.hour;
      final int minute = timeOfDay.minute;

      final String period = hour >= 12 ? 'PM' : 'AM';
      final int displayHour = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);

      return '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
    } catch (e) {
      print('Error parsing time: $e');
      return '';
    }
  }
}
