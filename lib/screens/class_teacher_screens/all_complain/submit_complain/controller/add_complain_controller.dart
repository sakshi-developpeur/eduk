import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/user_data.dart';
import '../../../../../core/base/baseController.dart';
import '../../../../../data_modal/student_registration_models.dart';
import '../../../../../data_modal/student_record_models.dart';
import '../../../../../app_manager/date_picker.dart';
import '../service/add_complain_service.dart';

class AddComplainController extends BaseController {
  final AddComplainService _service = AddComplainService();
  final formKey = GlobalKey<FormState>();

  // Form controllers
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController incidentDateController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController actionTakenController = TextEditingController();

  // Dropdown data
  final RxList<ClassModel> classes = <ClassModel>[].obs;
  final RxList<SectionModel> sections = <SectionModel>[].obs;
  final RxList<StudentRecordModel> students = <StudentRecordModel>[].obs;

  // Selected values
  final Rx<ClassModel?> selectedClass = Rx<ClassModel?>(null);
  final Rx<SectionModel?> selectedSection = Rx<SectionModel?>(null);
  final Rx<StudentRecordModel?> selectedStudent = Rx<StudentRecordModel?>(null);

  // Loading states
  final RxBool isLoadingClasses = false.obs;
  final RxBool isLoadingSections = false.obs;
  final RxBool isLoadingStudents = false.obs;
  final RxBool isSubmitting = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadClasses();
  }

  @override
  void onClose() {
    subjectController.dispose();
    categoryController.dispose();
    incidentDateController.dispose();
    descriptionController.dispose();
    actionTakenController.dispose();
    super.onClose();
  }

  /// Load all classes
  Future<void> loadClasses() async {
    try {
      isLoadingClasses.value = true;
      final classesList = await _service.getAllClasses();
      classes.assignAll(classesList);
    } catch (e) {
      print('Error loading classes: $e');
      showErrorMessage(message: 'Failed to load classes');
    } finally {
      isLoadingClasses.value = false;
    }
  }

  /// Select class and load sections
  Future<void> selectClass(ClassModel? classModel) async {
    selectedClass.value = classModel;
    selectedSection.value = null;
    selectedStudent.value = null;
    sections.clear();
    students.clear();

    if (classModel != null) {
      await loadSections(classModel.classId);
    }
  }

  /// Load sections by class ID
  Future<void> loadSections(int classId) async {
    try {
      isLoadingSections.value = true;
      final sectionsList = await _service.getSectionsByClassId(classId);
      sections.assignAll(sectionsList);
    } catch (e) {
      print('Error loading sections: $e');
      showErrorMessage(message: 'Failed to load sections');
    } finally {
      isLoadingSections.value = false;
    }
  }

  /// Select section and load students
  Future<void> selectSection(SectionModel? sectionModel) async {
    selectedSection.value = sectionModel;
    selectedStudent.value = null;
    students.clear();

    if (sectionModel != null && selectedClass.value != null) {
      await loadStudents(selectedClass.value!.classId, sectionModel.sectionId);
    }
  }

  /// Load students by class and section
  Future<void> loadStudents(int classId, int sectionId) async {
    try {
      isLoadingStudents.value = true;
      final studentsList = await _service.getStudentsByClassAndSection(
        classId: classId,
        sectionId: sectionId,
      );
      students.assignAll(studentsList);
    } catch (e) {
      print('Error loading students: $e');
      showErrorMessage(message: 'Failed to load students');
    } finally {
      isLoadingStudents.value = false;
    }
  }

  /// Select student
  void selectStudent(StudentRecordModel? student) {
    selectedStudent.value = student;
  }

  /// Pick incident date
  Future<void> pickIncidentDate(BuildContext context) async {
    final selectedDate = await datePicker(context);
    if (selectedDate.isNotEmpty) {
      incidentDateController.text = selectedDate;
    }
  }

  /// Validate form
  bool validateForm() {
    if (!formKey.currentState!.validate()) {
      return false;
    }

    if (selectedClass.value == null) {
      showErrorMessage(message: 'Please select a class');
      return false;
    }

    if (selectedSection.value == null) {
      showErrorMessage(message: 'Please select a section');
      return false;
    }

    if (selectedStudent.value == null) {
      showErrorMessage(message: 'Please select a student');
      return false;
    }

    if (incidentDateController.text.isEmpty) {
      showErrorMessage(message: 'Please select incident date');
      return false;
    }

    return true;
  }

  /// Submit complaint
  Future<void> submitComplaint() async {
    if (!validateForm()) return;

    try {
      isSubmitting.value = true;

      final complainData = {
        "complaintId": 0,
        'classId': selectedClass.value!.classId,
        'sectionId': selectedSection.value!.sectionId,
        'studentId': selectedStudent.value!.studentId,
        'subject': subjectController.text.trim(),
        'category': categoryController.text.trim(),
        'incidentDate': incidentDateController.text.trim(),
        'description': descriptionController.text.trim(),
        'actionTaken': actionTakenController.text.trim(),
        'submittedAt': DateTime.now().toIso8601String(),
        "teacherId": UserData().getTeacherProfileData.teacherId,
        "className": selectedClass.value!.className,
        "sectionName": selectedSection.value!.sectionName,
        "studentName":
            "${selectedStudent.value!.firstName} ${selectedStudent.value!.lastName}",
      };

      final success = await _service.submitComplain(complainData);

      if (success) {
        Get.back(result: true);
        showSuccessMessage(message: 'Complaint submitted successfully');
        clearForm();
      } else {
        showErrorMessage(message: 'Failed to submit complaint');
      }
    } catch (e) {
      print('Error submitting complaint: $e');
      showErrorMessage(message: 'Error occurred while submitting complaint');
    } finally {
      isSubmitting.value = false;
    }
  }

  /// Clear form
  void clearForm() {
    subjectController.clear();
    categoryController.clear();
    incidentDateController.clear();
    descriptionController.clear();
    actionTakenController.clear();

    selectedClass.value = null;
    selectedSection.value = null;
    selectedStudent.value = null;

    sections.clear();
    students.clear();
  }

  /// Get display name for student
  String getStudentDisplayName(StudentRecordModel student) {
    return '${student.firstName} ${student.lastName}';
  }
}
