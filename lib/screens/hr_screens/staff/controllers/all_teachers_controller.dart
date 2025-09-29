import 'package:get/get.dart';
import '../../../../core/base/baseController.dart';
import '../../../../data_modal/teacher_models.dart';
import '../services/staff_service.dart';

class AllTeachersController extends BaseController {
  final StaffService _staffService = StaffService();

  // Observable variables
  final RxList<TeacherModel> allTeachers = <TeacherModel>[].obs;
  final RxList<TeacherModel> filteredTeachers = <TeacherModel>[].obs;
  final RxList<TeacherModel> displayedTeachers = <TeacherModel>[].obs;

  // Search and filter
  final RxString searchQuery = ''.obs;
  final RxString selectedRole = 'All'.obs;
  final RxString selectedGender = 'All'.obs;
  final RxString selectedSortBy = 'Name'.obs;

  // Loading states
  final RxBool isDeletingTeacher = false.obs;

  // Statistics
  final RxMap<String, dynamic> statistics = <String, dynamic>{}.obs;

  // Filter options
  final List<String> roleOptions = ['All', 'Teacher', 'CLASSTEACHER'];
  final List<String> genderOptions = ['All', 'Male', 'Female'];
  final List<String> sortOptions = [
    'Name',
    'Experience',
    'Salary',
    'Join Date',
  ];

  @override
  void onInit() {
    super.onInit();
    _loadTeachers();
  }

  /// Load all teachers
  Future<void> _loadTeachers() async {
    try {
      setLoadingState(true);
      final teachersList = await _staffService.getAllTeachers();
      allTeachers.assignAll(teachersList);
      _applyFilters();
      _updateStatistics();
    } catch (e) {
      print('Error loading teachers: $e');
      showErrorMessage(message: 'Failed to load teachers');
    } finally {
      setLoadingState(false);
    }
  }

  /// Refresh teacher data
  Future<void> refreshTeachers() async {
    await _loadTeachers();
  }

  /// Search teachers
  void searchTeachers(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  /// Filter by role
  void filterByRole(String role) {
    selectedRole.value = role;
    _applyFilters();
  }

  /// Filter by gender
  void filterByGender(String gender) {
    selectedGender.value = gender;
    _applyFilters();
  }

  /// Sort teachers
  void sortTeachers(String sortBy) {
    selectedSortBy.value = sortBy;
    _applyFilters();
  }

  /// Apply all filters and sorting
  void _applyFilters() {
    // Start with all teachers
    List<TeacherModel> result = List.from(allTeachers);

    // Apply search filter
    if (searchQuery.value.isNotEmpty) {
      result = _staffService.searchTeachers(result, searchQuery.value);
    }

    // Apply role filter
    if (selectedRole.value != 'All') {
      result = _staffService.filterTeachersByRole(result, selectedRole.value);
    }

    // Apply gender filter
    if (selectedGender.value != 'All') {
      result = _staffService.filterTeachersByGender(
        result,
        selectedGender.value,
      );
    }

    // Apply sorting
    result = _staffService.sortTeachers(result, selectedSortBy.value);

    filteredTeachers.assignAll(result);
    displayedTeachers.assignAll(result);
  }

  /// Update teacher statistics
  void _updateStatistics() {
    final stats = _staffService.getTeacherStatistics(allTeachers);
    statistics.assignAll(stats);
  }

  /// Clear all filters
  void clearFilters() {
    searchQuery.value = '';
    selectedRole.value = 'All';
    selectedGender.value = 'All';
    selectedSortBy.value = 'Name';
    _applyFilters();
  }

  /// Get filtered count
  int get filteredCount => filteredTeachers.length;

  /// Get total count
  int get totalCount => allTeachers.length;

  /// Get role color
  String getRoleColor(String? role) {
    switch (role?.toLowerCase()) {
      case 'classteacher':
        return 'primary';
      case 'teacher':
        return 'success';
      default:
        return 'secondary';
    }
  }

  /// Get gender color
  String getGenderColor(String? gender) {
    switch (gender?.toLowerCase()) {
      case 'male':
        return 'info';
      case 'female':
        return 'warning';
      default:
        return 'secondary';
    }
  }
}
