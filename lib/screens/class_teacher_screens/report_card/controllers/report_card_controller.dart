import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data_modal/report_card_models.dart';
import '../../../../data_modal/student_registration_models.dart';
import '../services/report_card_service.dart';

class ReportCardController extends GetxController {
  late ReportCardService _reportCardService;

  // Observable variables
  final RxBool isLoading = false.obs;
  final RxBool isSubmitting = false.obs;
  final RxString errorMessage = ''.obs;

  // Data lists
  final RxList<ClassModel> classes = <ClassModel>[].obs;
  final RxList<SectionModel> sections = <SectionModel>[].obs;
  final RxList<SubjectModel> subjects = <SubjectModel>[].obs;
  final RxList<ExamTypeModel> examTypes = <ExamTypeModel>[].obs;
  final RxList<StudentModel> students = <StudentModel>[].obs;

  // Selected values
  final Rx<ClassModel?> selectedClass = Rx<ClassModel?>(null);
  final Rx<SectionModel?> selectedSection = Rx<SectionModel?>(null);
  final Rx<ExamTypeModel?> selectedExam = Rx<ExamTypeModel?>(null);
  final Rx<StudentModel?> selectedStudent = Rx<StudentModel?>(null);
  final Rx<DateTime> selectedDate = DateTime.now().obs;

  // Report card data
  final Rx<ReportCardData?> reportCardData = Rx<ReportCardData?>(null);
  final RxList<SubjectModel> subjectMarks = <SubjectModel>[].obs;

  // Form controllers
  final Map<int, TextEditingController> marksControllers = {};

  @override
  void onInit() {
    super.onInit();
    try {
      _reportCardService = Get.find<ReportCardService>();
      print('ReportCardController initialized successfully');
      loadInitialData();
    } catch (e) {
      print('Error initializing ReportCardController: $e');
      // Try to get the service again after a short delay
      Future.delayed(Duration(milliseconds: 100), () {
        try {
          _reportCardService = Get.find<ReportCardService>();
          loadInitialData();
        } catch (e2) {
          print('Failed to initialize service after retry: $e2');
        }
      });
    }
  }

  @override
  void onClose() {
    // Dispose text controllers
    for (var controller in marksControllers.values) {
      controller.dispose();
    }
    super.onClose();
  }

  // Load initial data (classes and exam types)
  Future<void> loadInitialData() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('Loading initial data...');

      // Load classes and exam types in parallel
      final results = await Future.wait([
        _reportCardService.getAllClasses(),
        _reportCardService.getAllExamTypes(),
      ]);

      classes.value = results[0] as List<ClassModel>;
      examTypes.value = results[1] as List<ExamTypeModel>;

      print('Classes loaded: ${classes.length}');
      print('Exam types loaded: ${examTypes.length}');

      // Update UI
      update();
    } catch (e) {
      errorMessage.value = e.toString();
      print('Error loading initial data: $e');
      Get.snackbar('Error', 'Failed to load initial data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // Handle class selection
  Future<void> onClassSelected(ClassModel? classModel) async {
    print('Class selected: ${classModel?.className} (ID: ${classModel?.classId})');
    selectedClass.value = classModel;
    selectedSection.value = null;
    selectedStudent.value = null;
    sections.clear();
    students.clear();
    subjectMarks.clear();
    reportCardData.value = null;

    if (classModel != null) {
      try {
        isLoading.value = true;
        errorMessage.value = '';

        // Service should be available

        print('Loading sections and subjects for class ID: ${classModel.classId}');

        // Load sections and subjects sequentially for better performance
        print('Loading sections for class ${classModel.classId}...');
        final sectionsList = await _reportCardService.getSectionsByClassId(classModel.classId);
        sections.value = sectionsList;
        print('Sections loaded: ${sections.length}');
        
        print('Loading subjects for class ${classModel.classId}...');
        final subjectsList = await _reportCardService.getAllSubjects(classModel.classId);
        subjects.value = subjectsList;
        print('Subjects loaded: ${subjects.length}');

        // Initialize subject marks with default values
        _initializeSubjectMarks();
        
        // Update UI
        update();
      } catch (e) {
        errorMessage.value = e.toString();
        print('Error in onClassSelected: $e');
        Get.snackbar('Error', 'Failed to load class data: $e');
      } finally {
        isLoading.value = false;
      }
    }
  }

  // Handle section selection
  Future<void> onSectionSelected(SectionModel? sectionModel) async {
    selectedSection.value = sectionModel;
    selectedStudent.value = null;
    selectedExam.value = null;
    students.clear();
    examTypes.clear();
    reportCardData.value = null;

    if (sectionModel != null && selectedClass.value != null) {
      try {
        isLoading.value = true;
        errorMessage.value = '';

        print('Loading exam types and students for section ${sectionModel.sectionId}...');

        // Load exam types and students in parallel
        final results = await Future.wait([
          _reportCardService.getAllExamTypes(),
          _reportCardService.getStudentsByClassAndSection(
            selectedClass.value!.classId,
            sectionModel.sectionId,
          ),
        ]);

        examTypes.value = results[0] as List<ExamTypeModel>;
        students.value = results[1] as List<StudentModel>;

        print('Exam types loaded: ${examTypes.length}');
        print('Students loaded: ${students.length}');
        
        // Update UI
        update();
      } catch (e) {
        errorMessage.value = e.toString();
        Get.snackbar('Error', 'Failed to load section data: $e');
      } finally {
        isLoading.value = false;
      }
    }
  }

  // Handle exam selection
  void onExamSelected(ExamTypeModel? examModel) {
    print('Exam selected: ${examModel?.examType} (ID: ${examModel?.examMasterId})');
    selectedExam.value = examModel;
    reportCardData.value = null;
    
    // If student is already selected, load existing marks
    if (examModel != null && selectedStudent.value != null) {
      print('Loading existing marks for selected student and exam...');
      _loadStudentMarks();
    } else if (examModel == null) {
      // Only clear the form when no exam is selected
      print('Clearing form - no exam selected');
      _clearForm();
    }
    
    update();
  }

  // Handle student selection
  Future<void> onStudentSelected(StudentModel? studentModel) async {
    print('Student selected: ${studentModel?.fullName} (ID: ${studentModel?.studentId})');
    selectedStudent.value = studentModel;
    reportCardData.value = null;

    if (studentModel != null && selectedExam.value != null) {
      print('Loading existing marks for selected student and exam...');
      await _loadStudentMarks();
    } else if (studentModel == null) {
      print('Clearing form - no student selected');
      _clearForm(); // Clear the form when no student is selected
      update();
    } else {
      print('Student selected but no exam selected yet');
      update();
    }
  }

  // Load student marks (existing or initialize new)
  Future<void> _loadStudentMarks() async {
    if (selectedStudent.value == null || selectedExam.value == null) return;

    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('Loading existing marks for student ${selectedStudent.value!.studentId} and exam ${selectedExam.value!.examMasterId}...');

      final existingMarks = await _reportCardService.getExistingMarks(
        selectedExam.value!.examMasterId,
        selectedStudent.value!.studentId,
      );

      if (existingMarks != null && existingMarks.isNotEmpty) {
        print('Found ${existingMarks.length} existing marks');
        _applyExistingMarks(existingMarks);
        print('Existing marks applied successfully');
      } else {
        // Clear the form and initialize with default values
        _clearForm();
        _initializeSubjectMarks();
        print('No existing marks found, initialized with default values');
      }
      
      // Update UI
      update();
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar('Error', 'Failed to load student data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // Handle date selection
  void onDateSelected(DateTime date) {
    selectedDate.value = date;
    update();
  }

  // Update marks for a subject
  void updateSubjectMarks(int subjectId, String marksText) {
    final subjectIndex = subjectMarks.indexWhere((s) => s.subjectId == subjectId);
    if (subjectIndex != -1) {
      final marks = int.tryParse(marksText) ?? 0;
      final subject = subjectMarks[subjectIndex];
      final totalMarks = subject.totalMarks;
      
      // Calculate grade
      final grade = GradeCalculator.calculateGrade(marks, totalMarks);
      
      // Update the subject marks
      subjectMarks[subjectIndex] = subject.copyWith(
        marksObtained: marks,
        grade: grade,
      );
      
      // Update UI
      update();
    }
  }

  // Submit report card
  Future<void> submitReportCard() async {
    print('=== SUBMIT REPORT CARD CALLED ===');
    
    if (!_validateForm()) {
      print('Form validation failed');
      return;
    }

    try {
      isSubmitting.value = true;
      errorMessage.value = '';

      print('Starting submit process...');

      // Check if all required fields are selected
      if (selectedClass.value == null) {
        throw Exception('Please select a class');
      }
      if (selectedSection.value == null) {
        throw Exception('Please select a section');
      }
      if (selectedExam.value == null) {
        throw Exception('Please select an exam type');
      }
      if (selectedStudent.value == null) {
        throw Exception('Please select a student');
      }

      print('Creating submit request with:');
      print('Class: ${selectedClass.value!.className} (ID: ${selectedClass.value!.classId})');
      print('Section: ${selectedSection.value!.sectionName} (ID: ${selectedSection.value!.sectionId})');
      print('Exam: ${selectedExam.value!.examType} (ID: ${selectedExam.value!.examMasterId})');
      print('Student: ${selectedStudent.value!.fullName} (ID: ${selectedStudent.value!.studentId})');
      print('Subject marks: ${subjectMarks.length}');

      // Include all subjects, with 0 marks for subjects without marks
      final subjectsToSubmit = subjectMarks.map((s) => s.copyWith(
        marksObtained: s.marksObtained ?? 0,
        grade: s.grade ?? '',
      )).toList();
      
      print('Subjects to submit: ${subjectsToSubmit.length}');
      for (var subject in subjectsToSubmit) {
        print('  ${subject.subjectName}: ${subject.marksObtained} marks (Grade: ${subject.grade})');
      }

      final request = ReportCardSubmitRequest(
        teacherId: 3, // TODO: Get from user session
        examMasterId: selectedExam.value!.examMasterId,
        examType: selectedExam.value!.examType,
        studentId: selectedStudent.value!.studentId,
        classId: selectedClass.value!.classId,
        sectionId: selectedSection.value!.sectionId,
        resultDate: _formatDate(selectedDate.value),
        subjectIds: subjectsToSubmit.map((s) => s.subjectId).toList(),
        marksObtained: subjectsToSubmit.map((s) => s.marksObtained!.toDouble()).toList(),
        totalMarks: subjectsToSubmit.map((s) => s.totalMarks.toDouble()).toList(),
        grades: subjectsToSubmit.map((s) => s.grade ?? '').toList(),
        className: selectedClass.value!.className,
        sectionName: selectedSection.value!.sectionName,
        studentName: selectedStudent.value!.fullName,
        subjectNames: subjectsToSubmit.map((s) => s.subjectName).toList(),
      );

      print('Calling API to submit report card...');
      final success = await _reportCardService.submitReportCard(request);
      print('API call completed. Success: $success');

      if (success) {
        print('Report card submitted successfully!');
        Get.snackbar(
          'Success',
          'Student marks have been saved successfully!',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );
        
        // Refresh the complete form after successful submission
        print('Refreshing complete form after successful submission...');
        await _refreshCompleteForm();
      } else {
        print('Report card submission failed');
        Get.snackbar('Error', 'Failed to save student marks');
      }
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar('Error', 'Failed to submit report card: $e');
    } finally {
      isSubmitting.value = false;
    }
  }

  // Handle marks change and auto-calculate grade
  void onMarksChanged(int subjectId, String value) {
    final marks = int.tryParse(value);
    
    // Find the subject index
    final subjectIndex = subjectMarks.indexWhere((s) => s.subjectId == subjectId);
    if (subjectIndex == -1) return;
    
    // Update the subject marks
    final updatedSubject = subjectMarks[subjectIndex].copyWith(
      marksObtained: marks,
      grade: marks != null ? GradeCalculator.calculateGrade(marks, subjectMarks[subjectIndex].totalMarks) : null,
    );
    
    subjectMarks[subjectIndex] = updatedSubject;
    update(); // Update UI
  }

  // Initialize subject marks with default values
  void _initializeSubjectMarks() {
    subjectMarks.value = subjects.map((subject) => SubjectModel(
      subjectId: subject.subjectId,
      subjectName: subject.subjectName,
      totalMarks: subject.totalMarks,
      marksObtained: null,
      grade: null,
    )).toList();

    // Initialize text controllers
    for (var subject in subjectMarks) {
      marksControllers[subject.subjectId] = TextEditingController();
    }
  }

  // Load existing marks into the form
  void _applyExistingMarks(List<Map<String, dynamic>> existingMarks) {
    print('Applying existing marks: $existingMarks');
    
    // Since the API doesn't provide subject mapping, we'll apply marks sequentially
    // to the subjects in the order they appear
    for (int i = 0; i < subjectMarks.length && i < existingMarks.length; i++) {
      final subject = subjectMarks[i];
      final existingMark = existingMarks[i];
      final obtainedMarks = existingMark['obtainedMarks'] as double?;
      
      if (obtainedMarks != null) {
        final grade = GradeCalculator.calculateGrade(obtainedMarks.toInt(), subject.totalMarks);
        
        subjectMarks[i] = subject.copyWith(
          marksObtained: obtainedMarks.toInt(),
          grade: grade,
        );
        
        // Update text controller
        marksControllers[subject.subjectId]?.text = obtainedMarks.toInt().toString();
        
        print('Applied marks for ${subject.subjectName}: $obtainedMarks (Grade: $grade)');
      }
    }
    
    update();
  }

  // Clear the form
  void _clearForm() {
    print('Clearing form...');
    
    // Reset all subject marks to default
    for (int i = 0; i < subjectMarks.length; i++) {
      subjectMarks[i] = subjectMarks[i].copyWith(
        marksObtained: null,
        grade: null,
      );
      
      // Clear text controllers
      marksControllers[subjectMarks[i].subjectId]?.text = '';
    }
    
    update();
  }

  // Refresh complete form after successful submission
  Future<void> _refreshCompleteForm() async {
    print('Refreshing complete form...');
    
    try {
      // Store current selections
      final currentClass = selectedClass.value;
      final currentSection = selectedSection.value;
      final currentExam = selectedExam.value;
      final currentStudent = selectedStudent.value;
      
      print('Current selections:');
      print('  Class: ${currentClass?.className} (ID: ${currentClass?.classId})');
      print('  Section: ${currentSection?.sectionName} (ID: ${currentSection?.sectionId})');
      print('  Exam: ${currentExam?.examType} (ID: ${currentExam?.examMasterId})');
      print('  Student: ${currentStudent?.fullName} (ID: ${currentStudent?.studentId})');
      
      // Just reload the student marks to show updated data
      // Don't reload everything as it causes too much UI refresh
      print('Reloading student marks to show updated data...');
      await _loadStudentMarks();
      
      print('Form refresh completed - showing updated marks');
    } catch (e) {
      print('Error refreshing form: $e');
      // Fallback: just reload student marks
      await _loadStudentMarks();
    }
  }

  // Validate form before submission
  bool _validateForm() {
    print('=== VALIDATING FORM ===');
    print('Selected class: ${selectedClass.value?.className}');
    print('Selected section: ${selectedSection.value?.sectionName}');
    print('Selected exam: ${selectedExam.value?.examType}');
    print('Selected student: ${selectedStudent.value?.fullName}');
    print('Subject marks count: ${subjectMarks.length}');
    
    if (selectedClass.value == null) {
      print('Validation failed: No class selected');
      Get.snackbar('Error', 'Please select a class');
      return false;
    }
    if (selectedSection.value == null) {
      print('Validation failed: No section selected');
      Get.snackbar('Error', 'Please select a section');
      return false;
    }
    if (selectedExam.value == null) {
      print('Validation failed: No exam selected');
      Get.snackbar('Error', 'Please select an exam');
      return false;
    }
    if (selectedStudent.value == null) {
      print('Validation failed: No student selected');
      Get.snackbar('Error', 'Please select a student');
      return false;
    }

    // Always allow submission - no need to check for marks
    print('Form validation passed - allowing submission');
    return true;
  }

  // Format date for API
  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  // Get summary data
  Map<String, dynamic> getSummaryData() {
    if (selectedClass.value == null || 
        selectedSection.value == null || 
        selectedExam.value == null || 
        selectedStudent.value == null) {
      return {
        'class': '-',
        'section': '-',
        'exam': '-',
        'student': '-',
        'resultDate': _formatDate(selectedDate.value),
        'teacherId': '3', // This should come from user data
      };
    }

    return {
      'class': selectedClass.value!.className,
      'section': selectedSection.value!.sectionName,
      'exam': selectedExam.value!.examType,
      'student': selectedStudent.value!.fullName,
      'resultDate': _formatDate(selectedDate.value),
      'teacherId': '3', // This should come from user data
    };
  }

  // Check if form is ready for submission
  bool get isFormReady {
    return selectedClass.value != null &&
           selectedSection.value != null &&
           selectedExam.value != null &&
           selectedStudent.value != null &&
           subjectMarks.isNotEmpty &&
           subjectMarks.every((s) => s.marksObtained != null);
  }
}
