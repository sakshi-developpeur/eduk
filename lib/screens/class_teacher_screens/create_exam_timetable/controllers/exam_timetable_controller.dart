import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../../data_modal/exam_timetable_models.dart';
import '../services/exam_timetable_service.dart';
import '../../../../core/base/baseController.dart';

class ExamTimetableController extends BaseController {
  final ExamTimetableService _examTimetableService = ExamTimetableService();

  // Form controllers
  final examNameController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  // Observable data
  final RxList<ClassSubjectModel> classSubjects = <ClassSubjectModel>[].obs;
  final RxList<ExamTypeModel> examTypes = <ExamTypeModel>[].obs;
  final RxList<ExamSubjectRow> examSubjects = <ExamSubjectRow>[].obs;

  // Selected values
  final Rx<ExamTypeModel?> selectedExamType = Rx<ExamTypeModel?>(null);
  final RxInt selectedClassId = 0.obs;

  // Teacher information
  final RxMap<String, dynamic> teacherInfo = <String, dynamic>{}.obs;

  // Loading states
  final RxBool isLoadingSubjects = false.obs;
  final RxBool isLoadingExamTypes = false.obs;
  final RxBool isSubmitting = false.obs;

  // Validation
  final RxList<String> validationErrors = <String>[].obs;
  final RxList<String> timeConflicts = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    _initializeData();
  }

  void _initializeData() {
    _loadTeacherInfo();
    _loadExamTypes();
    _loadClassSubjects();
  }

  /// Load teacher information
  void _loadTeacherInfo() {
    try {
      teacherInfo.value = _examTimetableService.getTeacherInfo();
      selectedClassId.value = teacherInfo['classId'] ?? 0;

      // Auto-populate exam name suggestion
      if (teacherInfo['className'] != null &&
          teacherInfo['className'].isNotEmpty) {
        _updateExamNameSuggestion();
      }

      print('Teacher info loaded: ${teacherInfo.value}');
    } catch (e) {
      showErrorMessage(message: 'Error loading teacher information: $e');
    }
  }

  /// Load exam types
  Future<void> _loadExamTypes() async {
    try {
      isLoadingExamTypes.value = true;
      final types = await _examTimetableService.getAllExamTypes();
      examTypes.value = types;
      print('Loaded ${types.length} exam types');
    } catch (e) {
      showErrorMessage(message: 'Error loading exam types: $e');
    } finally {
      isLoadingExamTypes.value = false;
    }
  }

  /// Load class subjects
  Future<void> _loadClassSubjects() async {
    if (selectedClassId.value == 0) {
      showErrorMessage(message: 'Class ID not available');
      return;
    }

    try {
      isLoadingSubjects.value = true;
      final subjects = await _examTimetableService.getClassSubjects(
        selectedClassId.value,
      );
      classSubjects.value = subjects;

      if (subjects.isNotEmpty) {
        _initializeExamSubjects(subjects.first);
      }

      print('Loaded ${subjects.length} class subjects');
    } catch (e) {
      showErrorMessage(message: 'Error loading class subjects: $e');
    } finally {
      isLoadingSubjects.value = false;
    }
  }

  /// Initialize exam subjects from class subjects
  void _initializeExamSubjects(ClassSubjectModel classSubject) {
    final subjectRows = classSubject.getSubjectsAsExamRows();
    examSubjects.value = subjectRows;
    print('Initialized ${subjectRows.length} exam subjects');
  }

  /// Handle exam type selection
  void onExamTypeSelected(ExamTypeModel? examType) {
    selectedExamType.value = examType;
    _updateExamNameSuggestion();
  }

  /// Update exam name suggestion
  void _updateExamNameSuggestion() {
    if (selectedExamType.value != null && teacherInfo['className'] != null) {
      final suggestion = _examTimetableService.getExamNameSuggestion(
        selectedExamType.value!.examType,
        teacherInfo['className'],
      );
      if (examNameController.text.isEmpty) {
        examNameController.text = suggestion;
      }
    }
  }

  /// Update subject exam date
  void updateSubjectExamDate(int index, String date) {
    if (index < examSubjects.length) {
      examSubjects[index] = examSubjects[index].copyWith(examDate: date);
      _validateTimeConflicts();
    }
  }

  /// Update subject start time
  void updateSubjectStartTime(int index, String time) {
    if (index < examSubjects.length) {
      examSubjects[index] = examSubjects[index].copyWith(startTime: time);
      _validateTimeConflicts();
    }
  }

  /// Update subject end time
  void updateSubjectEndTime(int index, String time) {
    if (index < examSubjects.length) {
      examSubjects[index] = examSubjects[index].copyWith(endTime: time);
      _validateTimeConflicts();
    }
  }

  /// Update subject duration
  void updateSubjectDuration(int index, String duration) {
    if (index < examSubjects.length) {
      examSubjects[index] = examSubjects[index].copyWith(duration: duration);
    }
  }

  /// Get suggested duration for subject
  String getSuggestedDuration(String subjectName) {
    return _examTimetableService.getSuggestedDuration(subjectName);
  }

  /// Validate form and check for conflicts
  bool _validateForm() {
    validationErrors.clear();

    // Validate form fields
    if (!formKey.currentState!.validate()) {
      validationErrors.add('Please fill all required fields');
      return false;
    }

    if (selectedExamType.value == null) {
      validationErrors.add('Please select an exam type');
      return false;
    }

    // Create request and validate
    final request = _createExamTimetableRequest();
    final validation = _examTimetableService.validateExamTimetable(request);

    if (!validation['isValid']) {
      validationErrors.addAll(List<String>.from(validation['errors']));
      return false;
    }

    return true;
  }

  /// Validate time conflicts
  void _validateTimeConflicts() {
    final conflicts = _examTimetableService.checkTimeConflicts(examSubjects);
    timeConflicts.value = conflicts;
  }

  /// Create exam timetable request
  CreateExamTimetableRequest _createExamTimetableRequest() {
    return CreateExamTimetableRequest(
      examId: 0, // Will be generated by backend
      examName: examNameController.text.trim(),
      examType: selectedExamType.value!.examType,
      examMasterId: selectedExamType.value!.examMasterId,
      classId: teacherInfo['classId'] ?? 0,
      sectionId: teacherInfo['sectionId'] ?? 0,
      streamId: classSubjects.isNotEmpty ? classSubjects.first.streamId : 0,
      teacherId: teacherInfo['teacherId'] ?? 0,
      firstName: teacherInfo['firstName'] ?? '',
      className: teacherInfo['className'] ?? '',
      sectionName: teacherInfo['sectionName'] ?? '',
      streamName: classSubjects.isNotEmpty
          ? classSubjects.first.streamName
          : '',
      data: examSubjects.toList(),
    );
  }

  /// Submit exam timetable
  Future<void> submitExamTimetable() async {
    // if (!_validateForm()) {
    //   showErrorMessage(message: 'Please fix the validation errors');
    //   return;
    // }

    if (timeConflicts.isNotEmpty) {
      showErrorMessage(
        message: 'Please resolve time conflicts before submitting',
      );
      return;
    }

    try {
      isSubmitting.value = true;

      final request = _createExamTimetableRequest();
      final success = await _examTimetableService.createExamTimetable(request);

      if (success) {
        showSuccessMessage(message: 'Exam timetable created successfully!');
        _resetForm();
      }
    } catch (e) {
      showErrorMessage(message: 'Error creating exam timetable: $e');
    } finally {
      isSubmitting.value = false;
    }
  }

  /// Reset form
  void _resetForm() {
    examNameController.clear();
    selectedExamType.value = null;
    examSubjects.clear();
    validationErrors.clear();
    timeConflicts.clear();

    // Reload subjects
    _loadClassSubjects();
  }

  /// Refresh data
  Future<void> refreshData() async {
    await Future.wait([_loadExamTypes(), _loadClassSubjects()]);
  }

  // Getters for UI
  bool get hasSubjects => examSubjects.isNotEmpty;
  bool get hasValidationErrors => validationErrors.isNotEmpty;
  bool get hasTimeConflicts => timeConflicts.isNotEmpty;
  bool get canSubmit => hasSubjects && !isSubmitting.value;

  String get classInfo {
    final className = teacherInfo['className'] ?? '';
    final sectionName = teacherInfo['sectionName'] ?? '';
    if (className.isNotEmpty && sectionName.isNotEmpty) {
      return '$className - $sectionName';
    }
    return 'Class information not available';
  }

  @override
  void onClose() {
    examNameController.dispose();
    super.onClose();
  }
}
