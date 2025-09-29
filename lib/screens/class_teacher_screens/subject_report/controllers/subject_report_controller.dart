import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data_modal/subject_report_models.dart';
import '../../../../data_modal/student_registration_models.dart';
import '../../../../data_modal/report_card_models.dart' hide GradeCalculator;
import '../services/subject_report_service.dart';

class SubjectReportController extends GetxController {
  late final SubjectReportService _subjectReportService;

  // Observable variables
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxBool isSubmitting = false.obs;

  // Data lists
  final RxList<ClassModel> classes = <ClassModel>[].obs;
  final RxList<SectionModel> sections = <SectionModel>[].obs;
  final RxList<SubjectModel> subjects = <SubjectModel>[].obs;
  final RxList<ExamTypeModel> examTypes = <ExamTypeModel>[].obs;
  final RxList<StudentModel> students = <StudentModel>[].obs;

  // Selected values
  final Rx<ClassModel?> selectedClass = Rx<ClassModel?>(null);
  final Rx<SectionModel?> selectedSection = Rx<SectionModel?>(null);
  final Rx<SubjectModel?> selectedSubject = Rx<SubjectModel?>(null);
  final Rx<ExamTypeModel?> selectedExam = Rx<ExamTypeModel?>(null);
  final Rx<DateTime> selectedDate = DateTime.now().obs;

  // Student marks data
  final RxList<StudentMarksData> studentMarks = <StudentMarksData>[].obs;
  final RxMap<int, TextEditingController> marksControllers = <int, TextEditingController>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _subjectReportService = Get.find<SubjectReportService>();
    loadInitialData();
  }

  // Load initial data
  Future<void> loadInitialData() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('Loading initial data for Subject Report...');
      
      // Load classes and exam types in parallel
      final results = await Future.wait([
        _subjectReportService.getAllClasses(),
        _subjectReportService.getAllExamTypes(),
      ]);

      classes.value = results[0] as List<ClassModel>;
      examTypes.value = results[1] as List<ExamTypeModel>;

      print('Classes loaded: ${classes.length}');
      print('Exam types loaded: ${examTypes.length}');
      
      update();
    } catch (e) {
      errorMessage.value = e.toString();
      print('Error loading initial data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // Handle class selection
  Future<void> onClassSelected(ClassModel? classModel) async {
    print('Class selected: ${classModel?.className} (ID: ${classModel?.classId})');
    selectedClass.value = classModel;
    selectedSection.value = null;
    selectedSubject.value = null;
    selectedExam.value = null;
    students.clear();
    studentMarks.clear();
    _clearMarksControllers();

    if (classModel != null) {
      await _loadSectionsAndSubjects(classModel.classId);
    }
    
    update();
  }

  // Load sections and subjects for a class
  Future<void> _loadSectionsAndSubjects(int classId) async {
    try {
      print('Loading sections and subjects for class ID: $classId');
      
      // Load sections and subjects in parallel
      final results = await Future.wait([
        _subjectReportService.getSectionsByClassId(classId),
        _subjectReportService.getAllSubjects(classId),
      ]);

      sections.value = results[0] as List<SectionModel>;
      subjects.value = results[1] as List<SubjectModel>;

      print('Sections loaded: ${sections.length}');
      print('Subjects loaded: ${subjects.length}');
      
      update();
    } catch (e) {
      errorMessage.value = e.toString();
      print('Error loading class data: $e');
    }
  }

  // Handle section selection
  Future<void> onSectionSelected(SectionModel? sectionModel) async {
    print('Section selected: ${sectionModel?.sectionName} (ID: ${sectionModel?.sectionId})');
    selectedSection.value = sectionModel;
    selectedExam.value = null;
    students.clear();
    studentMarks.clear();
    _clearMarksControllers();

    if (sectionModel != null && selectedClass.value != null) {
      await _loadStudentsAndExamTypes();
    }
    
    update();
  }

  // Load students and exam types
  Future<void> _loadStudentsAndExamTypes() async {
    if (selectedClass.value == null || selectedSection.value == null) return;

    try {
      print('Loading students and exam types for class ${selectedClass.value!.classId} and section ${selectedSection.value!.sectionId}');
      
      // Load students and exam types in parallel
      final results = await Future.wait([
        _subjectReportService.getStudentsByClassAndSection(
          selectedClass.value!.classId, 
          selectedSection.value!.sectionId
        ),
        _subjectReportService.getAllExamTypes(),
      ]);

      students.value = results[0] as List<StudentModel>;
      examTypes.value = results[1] as List<ExamTypeModel>;

      print('Students loaded: ${students.length}');
      print('Exam types loaded: ${examTypes.length}');
      
      update();
    } catch (e) {
      errorMessage.value = e.toString();
      print('Error loading students and exam types: $e');
    }
  }

  // Handle subject selection
  void onSubjectSelected(SubjectModel? subjectModel) {
    print('Subject selected: ${subjectModel?.subjectName} (ID: ${subjectModel?.subjectId})');
    selectedSubject.value = subjectModel;
    
    if (subjectModel != null && students.isNotEmpty) {
      _initializeStudentMarks();
    }
    
    update();
  }

  // Handle exam selection
  void onExamSelected(ExamTypeModel? examModel) {
    print('Exam selected: ${examModel?.examType} (ID: ${examModel?.examMasterId})');
    selectedExam.value = examModel;
    update();
  }

  // Handle date selection
  void onDateSelected(DateTime date) {
    selectedDate.value = date;
    update();
  }

  // Initialize student marks
  void _initializeStudentMarks() {
    print('Initializing student marks for ${students.length} students');
    
    studentMarks.clear();
    _clearMarksControllers();
    
    for (var student in students) {
      final studentMark = StudentMarksData(
        studentId: student.studentId,
        studentName: student.fullName,
        studentCode: student.studentCode,
        marksObtained: null,
        grade: null,
      );
      
      studentMarks.add(studentMark);
      
      // Create text controller for marks input
      marksControllers[student.studentId] = TextEditingController();
    }
    
    print('Initialized ${studentMarks.length} student marks');
    update();
  }

  // Handle marks change
  void onMarksChanged(int studentId, String value) {
    print('Marks changed for student $studentId: $value');
    
    final studentIndex = studentMarks.indexWhere((s) => s.studentId == studentId);
    if (studentIndex == -1) return;
    
    final marks = int.tryParse(value);
    final grade = marks != null && selectedSubject.value != null 
        ? GradeCalculator.calculateGrade(marks, selectedSubject.value!.totalMarks)
        : null;
    
    // Update the student marks
    studentMarks[studentIndex] = studentMarks[studentIndex].copyWith(
      marksObtained: marks,
      grade: grade,
    );
    
    // Update UI
    update();
  }

  // Clear marks controllers
  void _clearMarksControllers() {
    for (var controller in marksControllers.values) {
      controller.dispose();
    }
    marksControllers.clear();
  }

  // Submit subject marks
  Future<void> submitSubjectMarks() async {
    print('=== SUBMIT SUBJECT MARKS CALLED ===');
    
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
      if (selectedSubject.value == null) {
        throw Exception('Please select a subject');
      }
      if (selectedExam.value == null) {
        throw Exception('Please select an exam type');
      }

      print('Creating submit request with:');
      print('Class: ${selectedClass.value!.className} (ID: ${selectedClass.value!.classId})');
      print('Section: ${selectedSection.value!.sectionName} (ID: ${selectedSection.value!.sectionId})');
      print('Subject: ${selectedSubject.value!.subjectName} (ID: ${selectedSubject.value!.subjectId})');
      print('Exam: ${selectedExam.value!.examType} (ID: ${selectedExam.value!.examMasterId})');
      print('Student marks: ${studentMarks.length}');

      // Prepare data for submission
      final studentIds = <int>[];
      final studentNames = <String>[];
      final marksObtained = <int>[];
      final grades = <String>[];
      
      for (var studentMark in studentMarks) {
        studentIds.add(studentMark.studentId);
        studentNames.add(studentMark.studentName);
        marksObtained.add(studentMark.marksObtained ?? 0);
        grades.add(studentMark.grade ?? '');
      }
      
      print('Prepared data:');
      print('  Student IDs: $studentIds');
      print('  Marks Obtained: $marksObtained');
      print('  Grades: $grades');

      final request = SubjectReportSubmitRequest(
        teacherId: 3, // TODO: Get from user session
        examMasterId: selectedExam.value!.examMasterId,
        examType: selectedExam.value!.examType,
        classId: selectedClass.value!.classId,
        sectionId: selectedSection.value!.sectionId,
        subjectId: selectedSubject.value!.subjectId,
        subjectName: selectedSubject.value!.subjectName,
        resultDate: _formatDate(selectedDate.value),
        studentIds: studentIds,
        studentNames: studentNames,
        marksObtained: marksObtained,
        grades: grades,
        className: selectedClass.value!.className,
        sectionName: selectedSection.value!.sectionName,
      );

      print('Calling API to save subject marks...');
      final success = await _subjectReportService.saveSubjectMarks(request);
      print('API call completed. Success: $success');

      if (success) {
        print('Subject marks saved successfully!');
        Get.snackbar(
          'Success',
          'Subject marks have been saved successfully!',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );
        
        // Clear the form after successful submission
        _clearForm();
      } else {
        print('Subject marks submission failed');
        Get.snackbar('Error', 'Failed to save subject marks');
      }
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar('Error', 'Failed to save subject marks: $e');
    } finally {
      isSubmitting.value = false;
      update();
    }
  }

  // Clear form
  void _clearForm() {
    print('Clearing form...');
    
    // Clear all marks
    for (int i = 0; i < studentMarks.length; i++) {
      studentMarks[i] = studentMarks[i].copyWith(
        marksObtained: null,
        grade: null,
      );
      
      // Clear text controllers
      marksControllers[studentMarks[i].studentId]?.text = '';
    }
    
    update();
  }

  // Set same marks for all students
  void setSameMarksForAll(int marks) {
    print('Setting same marks for all students: $marks');
    
    for (int i = 0; i < studentMarks.length; i++) {
      final grade = selectedSubject.value != null 
          ? GradeCalculator.calculateGrade(marks, selectedSubject.value!.totalMarks)
          : null;
      
      studentMarks[i] = studentMarks[i].copyWith(
        marksObtained: marks,
        grade: grade,
      );
      
      // Update text controllers
      marksControllers[studentMarks[i].studentId]?.text = marks.toString();
    }
    
    update();
  }

  // Clear all marks
  void clearAllMarks() {
    print('Clearing all marks...');
    _clearForm();
  }

  // Validate form before submission
  bool _validateForm() {
    print('=== VALIDATING FORM ===');
    print('Selected class: ${selectedClass.value?.className}');
    print('Selected section: ${selectedSection.value?.sectionName}');
    print('Selected subject: ${selectedSubject.value?.subjectName}');
    print('Selected exam: ${selectedExam.value?.examType}');
    print('Student marks count: ${studentMarks.length}');
    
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
    if (selectedSubject.value == null) {
      print('Validation failed: No subject selected');
      Get.snackbar('Error', 'Please select a subject');
      return false;
    }
    if (selectedExam.value == null) {
      print('Validation failed: No exam selected');
      Get.snackbar('Error', 'Please select an exam');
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
    return {
      'class': selectedClass.value?.className ?? '-',
      'section': selectedSection.value?.sectionName ?? '-',
      'subject': selectedSubject.value?.subjectName ?? '-',
      'exam': selectedExam.value?.examType ?? '-',
      'students': students.length,
      'marksEntered': studentMarks.where((s) => s.marksObtained != null).length,
      'resultDate': _formatDate(selectedDate.value),
      'teacherId': 3, // TODO: Get from user session
    };
  }

  // Check if form is ready
  bool get isFormReady {
    return selectedClass.value != null &&
           selectedSection.value != null &&
           selectedSubject.value != null &&
           selectedExam.value != null;
  }

  @override
  void onClose() {
    _clearMarksControllers();
    super.onClose();
  }
}
