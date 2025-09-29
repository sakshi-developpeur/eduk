import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../../core/base/baseController.dart';
import '../../../../data_modal/teacher_salary_models.dart';
import '../services/teacher_salary_service.dart';

class TeacherSalaryController extends BaseController {
  final TeacherSalaryService _service = TeacherSalaryService();

  // Observable data
  final RxList<TeacherSalaryModel> teachers = <TeacherSalaryModel>[].obs;
  final RxList<TeacherSalaryModel> filteredTeachers =
      <TeacherSalaryModel>[].obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedFilter = 'All'.obs;

  // Filter options
  final List<String> filterOptions = [
    'All',
    'Class Teachers',
    'Regular Teachers',
    'Active',
    'Inactive',
  ];

  @override
  void onInit() {
    super.onInit();
    _loadTeachers();
  }

  Future<void> _loadTeachers() async {
    try {
      setLoadingState(true);
      final response = await _service.getAllTeachers();

      if (response != null && response.data.isNotEmpty) {
        teachers.value = response.data;
        _applyFilters();
      } else {
        teachers.value = [];
        filteredTeachers.value = [];
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error loading teachers: $e');
      }
      showErrorMessage(message: 'Failed to load teachers');
    } finally {
      setLoadingState(false);
    }
  }

  void searchTeachers(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  void filterTeachers(String filter) {
    selectedFilter.value = filter;
    _applyFilters();
  }

  void _applyFilters() {
    List<TeacherSalaryModel> filtered = List.from(teachers);

    // Apply search filter
    if (searchQuery.value.isNotEmpty) {
      filtered = filtered.where((teacher) {
        final query = searchQuery.value.toLowerCase();
        return teacher.firstName.toLowerCase().contains(query) ||
            teacher.lastName.toLowerCase().contains(query) ||
            teacher.teacherCode.toLowerCase().contains(query) ||
            teacher.email.toLowerCase().contains(query) ||
            teacher.majorSubject.toLowerCase().contains(query);
      }).toList();
    }

    // Apply category filter
    switch (selectedFilter.value) {
      case 'Class Teachers':
        filtered = filtered.where((teacher) => teacher.isClassTeacher).toList();
        break;
      case 'Regular Teachers':
        filtered = filtered
            .where((teacher) => !teacher.isClassTeacher)
            .toList();
        break;
      case 'Active':
        filtered = filtered.where((teacher) => teacher.isActive).toList();
        break;
      case 'Inactive':
        filtered = filtered.where((teacher) => !teacher.isActive).toList();
        break;
      case 'All':
      default:
        // No additional filtering
        break;
    }

    filteredTeachers.value = filtered;
  }

  void refreshTeachers() {
    _loadTeachers();
  }

  // Getters for statistics
  double get totalBasicSalary {
    return teachers.fold(0.0, (sum, teacher) => sum + teacher.basicSalary);
  }

  double get totalAllowance {
    return teachers.fold(0.0, (sum, teacher) => sum + teacher.allowance);
  }

  double get totalSalary {
    return totalBasicSalary + totalAllowance;
  }

  int get activeTeachersCount {
    return teachers.where((teacher) => teacher.isActive).length;
  }

  int get classTeachersCount {
    return teachers.where((teacher) => teacher.isClassTeacher).length;
  }

  int get regularTeachersCount {
    return teachers.where((teacher) => !teacher.isClassTeacher).length;
  }

  // Get teachers by role
  List<TeacherSalaryModel> getTeachersByRole(String role) {
    return teachers.where((teacher) => teacher.roles.contains(role)).toList();
  }

  // Get highest paid teacher
  TeacherSalaryModel? get highestPaidTeacher {
    if (teachers.isEmpty) return null;
    return teachers.reduce((a, b) => a.totalSalary > b.totalSalary ? a : b);
  }

  // Get average salary
  double get averageSalary {
    if (teachers.isEmpty) return 0.0;
    return totalSalary / teachers.length;
  }
}
