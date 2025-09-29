import 'package:get/get.dart';
import '../../../../core/base/baseController.dart';
import '../../../../data_modal/student_record_models.dart';
import '../../../../data_modal/student_registration_models.dart';
import '../services/student_record_service.dart';

class StudentRecordController extends BaseController {
  final StudentRecordService _studentRecordService = StudentRecordService();

  // Observable variables
  final RxList<ClassModel> classes = <ClassModel>[].obs;
  final RxList<SectionModel> sections = <SectionModel>[].obs;
  final RxList<StudentRecordModel> students = <StudentRecordModel>[].obs;
  final RxList<StudentRecordModel> filteredStudents =
      <StudentRecordModel>[].obs;

  // Selection variables
  final Rx<ClassModel?> selectedClass = Rx<ClassModel?>(null);
  final Rx<SectionModel?> selectedSection = Rx<SectionModel?>(null);

  // Search and filter
  final RxString searchQuery = ''.obs;
  final RxString selectedFilter = 'All'.obs;

  // Loading states
  final RxBool isLoadingClasses = false.obs;
  final RxBool isLoadingSections = false.obs;
  final RxBool isLoadingStudents = false.obs;

  // Summary data
  final RxMap<String, dynamic> summaryData = <String, dynamic>{}.obs;

  // Filter options
  final List<String> filterOptions = [
    'All',
    'Active',
    'Inactive',
    'Male',
    'Female',
    'Transport Required',
    'Hostel Required',
  ];

  @override
  void onInit() {
    super.onInit();
    _loadClasses();
  }

  /// Load all classes
  Future<void> _loadClasses() async {
    try {
      isLoadingClasses.value = true;
      final classesList = await _studentRecordService.getAllClasses();
      classes.assignAll(classesList);
    } catch (e) {
      print('Error loading classes: $e');
    } finally {
      isLoadingClasses.value = false;
    }
  }

  /// Select class and load sections
  Future<void> selectClass(ClassModel? classModel) async {
    selectedClass.value = classModel;
    selectedSection.value = null;
    students.clear();
    filteredStudents.clear();
    summaryData.clear();

    if (classModel != null) {
      await _loadSections(classModel.classId);
    } else {
      sections.clear();
    }
  }

  /// Load sections by class ID
  Future<void> _loadSections(int classId) async {
    try {
      isLoadingSections.value = true;
      final sectionsList = await _studentRecordService.getSectionsByClassId(
        classId,
      );
      sections.assignAll(sectionsList);
    } catch (e) {
      print('Error loading sections: $e');
    } finally {
      isLoadingSections.value = false;
    }
  }

  /// Select section and load students
  Future<void> selectSection(SectionModel? sectionModel) async {
    selectedSection.value = sectionModel;
    students.clear();
    filteredStudents.clear();
    summaryData.clear();

    if (sectionModel != null && selectedClass.value != null) {
      await _loadStudents();
    }
  }

  /// Load students by class and section
  Future<void> _loadStudents() async {
    if (selectedClass.value == null || selectedSection.value == null) return;

    try {
      isLoadingStudents.value = true;
      final studentsList = await _studentRecordService
          .getStudentsByClassAndSection(
            classId: selectedClass.value!.classId,
            sectionId: selectedSection.value!.sectionId,
          );
      students.assignAll(studentsList);
      filteredStudents.assignAll(studentsList);
      await _loadSummaryData();
    } catch (e) {
      print('Error loading students: $e');
    } finally {
      isLoadingStudents.value = false;
    }
  }

  /// Load summary data
  Future<void> _loadSummaryData() async {
    if (selectedClass.value == null || selectedSection.value == null) return;

    try {
      final summary = await _studentRecordService.getStudentRecordSummary(
        classId: selectedClass.value!.classId,
        sectionId: selectedSection.value!.sectionId,
      );
      summaryData.assignAll(summary);
    } catch (e) {
      print('Error loading summary data: $e');
    }
  }

  /// Search students
  void searchStudents(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  /// Filter students
  void filterStudents(String filter) {
    selectedFilter.value = filter;
    _applyFilters();
  }

  /// Apply search and filter
  void _applyFilters() {
    List<StudentRecordModel> filtered = List.from(students);

    // Apply search filter
    if (searchQuery.value.isNotEmpty) {
      final query = searchQuery.value.toLowerCase();
      filtered = filtered.where((student) {
        return student.fullName.toLowerCase().contains(query) ||
            student.studentCode.toLowerCase().contains(query) ||
            student.admissionNumber.toLowerCase().contains(query) ||
            student.email.toLowerCase().contains(query);
      }).toList();
    }

    // Apply category filter
    switch (selectedFilter.value) {
      case 'Active':
        filtered = filtered.where((s) => s.isActive).toList();
        break;
      case 'Inactive':
        filtered = filtered.where((s) => !s.isActive).toList();
        break;
      case 'Male':
        filtered = filtered
            .where((s) => s.gender.toLowerCase() == 'male')
            .toList();
        break;
      case 'Female':
        filtered = filtered
            .where((s) => s.gender.toLowerCase() == 'female')
            .toList();
        break;
      case 'Transport Required':
        filtered = filtered.where((s) => s.transportRequired).toList();
        break;
      case 'Hostel Required':
        filtered = filtered.where((s) => s.hostelRequired).toList();
        break;
      default:
        // 'All' - no additional filtering
        break;
    }

    filteredStudents.assignAll(filtered);
  }

  /// Clear all filters
  void clearFilters() {
    searchQuery.value = '';
    selectedFilter.value = 'All';
    filteredStudents.assignAll(students);
  }

  /// Refresh data
  Future<void> refreshData() async {
    if (selectedClass.value != null) {
      await _loadSections(selectedClass.value!.classId);
      if (selectedSection.value != null) {
        await _loadStudents();
      }
    }
  }

  /// Get class display name
  String get classDisplayName =>
      selectedClass.value?.className ?? 'Select Class';

  /// Get section display name
  String get sectionDisplayName =>
      selectedSection.value?.sectionName ?? 'Select Section';

  /// Get total students count
  int get totalStudentsCount => students.length;

  /// Get filtered students count
  int get filteredStudentsCount => filteredStudents.length;

  /// Check if class and section are selected
  bool get isClassAndSectionSelected =>
      selectedClass.value != null && selectedSection.value != null;

  /// Get summary statistics
  int get totalStudents => summaryData['totalStudents'] ?? 0;
  int get activeStudents => summaryData['activeStudents'] ?? 0;
  int get maleStudents => summaryData['maleStudents'] ?? 0;
  int get femaleStudents => summaryData['femaleStudents'] ?? 0;
  int get transportStudents => summaryData['transportStudents'] ?? 0;
  int get hostelStudents => summaryData['hostelStudents'] ?? 0;
  double get averageAge => (summaryData['averageAge'] ?? 0.0).toDouble();
}
