import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/teacher_models.dart';
import '../../../../data_modal/teacher_attendance_models.dart';
import '../services/teacher_attendance_service.dart';
import '../../staff/services/staff_service.dart';
import '../../../../core/role/role_manager.dart';

class MarkTeacherAttendanceController extends BaseController {
  final TeacherAttendanceService _attendanceService =
      TeacherAttendanceService();
  final StaffService _staffService = StaffService();

  // Role based properties
  final Rx<bool> isAdminRole = false.obs;
  final Rx<String> pageTitle = 'Mark Teacher Attendance'.obs;

  // Teachers list
  final RxList<TeacherModel> teachers = <TeacherModel>[].obs;
  final RxList<TeacherWithAttendance> teachersWithAttendance =
      <TeacherWithAttendance>[].obs;

  // Attendance data
  final RxList<TeacherAttendanceModel> attendanceRecords =
      <TeacherAttendanceModel>[].obs;

  // Selected date
  final RxString selectedDate = ''.obs;

  // Form data
  final Rx<AttendanceFormData> formData = AttendanceFormData().obs;

  // UI state
  final RxBool isMarkingAttendance = false.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedStatusFilter = 'all'.obs;

  // Controllers
  final TextEditingController remarksController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    _checkRole();
    _initializeData();
  }

  @override
  void onClose() {
    remarksController.dispose();
    searchController.dispose();
    super.onClose();
  }

  void _checkRole() {
    final currentRole = RoleManager.getCurrentRole();
    isAdminRole.value = currentRole == UserRole.ADMIN;
    
    // Debug print
    print('Teacher Attendance Controller - currentRole: $currentRole, isAdminRole: ${isAdminRole.value}');
    
    if (isAdminRole.value) {
      pageTitle.value = 'Teacher Attendance Management';
    }
  }

  void _initializeData() {
    selectedDate.value = _getCurrentDate();
    
    // Debug print
    print('Teacher Attendance Controller - selectedDate: ${selectedDate.value}');
    
    loadTeachers();
    loadAttendanceData();
    // Reset any invalid statuses after loading data
    resetInvalidStatuses();
  }

  String _getCurrentDate() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  /// Check if a date is valid (not in the future)
  bool _isValidDate(String date) {
    try {
      final selectedDateTime = DateTime.parse(date);
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final selectedDateOnly = DateTime(
        selectedDateTime.year,
        selectedDateTime.month,
        selectedDateTime.day,
      );

      return !selectedDateOnly.isAfter(today);
    } catch (e) {
      return false;
    }
  }

  /// Load all teachers
  Future<void> loadTeachers() async {
    try {
      setLoadingState(true);

      // Get teachers from existing staff service
      final teachersList = await _staffService.getAllTeachers();

      if (teachersList.isNotEmpty) {
        teachers.assignAll(teachersList);
        _initializeTeachersWithAttendance();
      } else {
        showErrorMessage(message: 'No teachers found');
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to load teachers: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Load attendance data for selected date
  Future<void> loadAttendanceData() async {
    try {
      print('Loading attendance data for date: ${selectedDate.value}');

      // Try to get attendance data filtered by date first
      final response = await _attendanceService.getAttendanceByDate(
        selectedDate.value,
      );

      if (response != null && response.data.isNotEmpty) {
        print(
          'Received ${response.data.length} attendance records for date ${selectedDate.value}',
        );
        attendanceRecords.assignAll(response.data);
      } else {
        // If no data for specific date, try to get all attendance data and filter client-side
        print(
          'No data for specific date, trying to load all attendance data...',
        );
        final allResponse = await _attendanceService.getAllTeacherAttendance();

        if (allResponse != null && allResponse.data.isNotEmpty) {
          print('Received ${allResponse.data.length} total attendance records');

          // Filter records by selected date (client-side filtering)
          final filteredRecords = allResponse.data.where((record) {
            return record.attendanceDate == selectedDate.value;
          }).toList();

          print(
            'Filtered to ${filteredRecords.length} records for date ${selectedDate.value}',
          );
          attendanceRecords.assignAll(filteredRecords);
        } else {
          print('No attendance data available');
          attendanceRecords.clear();
        }
      }

      // Update teachers with the filtered attendance data
      _updateTeachersWithAttendance();
      // Reset any invalid statuses after updating
      resetInvalidStatuses();
    } catch (e) {
      print('Error loading attendance data: $e');
      // Clear existing records and reinitialize with default status
      attendanceRecords.clear();
      _initializeTeachersWithAttendance();
    }
  }

  /// Initialize teachers with attendance data
  void _initializeTeachersWithAttendance() {
    teachersWithAttendance.clear();
    print(
      'Initializing teachers with attendance for date: ${selectedDate.value}',
    );
    print('Available attendance records: ${attendanceRecords.length}');

    for (final teacher in teachers) {
      // Filter attendance by both teacherId and selected date
      final existingAttendance = attendanceRecords.firstWhereOrNull(
        (attendance) =>
            attendance.teacherId == teacher.teacherId &&
            attendance.attendanceDate == selectedDate.value,
      );

      // Set initial status: if no existing attendance for this date, default to "not_marked"
      // If existing attendance found for this date, use that status
      String initialStatus =
          AttendanceStatus.notMarked; // Default to not_marked
      if (existingAttendance?.status != null &&
          AttendanceStatus.allStatuses.contains(existingAttendance!.status)) {
        initialStatus = existingAttendance.status!;
        print(
          'Found attendance for teacher ${teacher.teacherId}: ${existingAttendance.status}',
        );
      } else {
        print(
          'No attendance found for teacher ${teacher.teacherId}, defaulting to not_marked',
        );
      }

      teachersWithAttendance.add(
        TeacherWithAttendance(
          teacher: teacher,
          attendance: existingAttendance,
          selectedStatus: initialStatus,
          remarks: existingAttendance?.remarks ?? '',
        ),
      );
    }
  }

  /// Update teachers with attendance data
  void _updateTeachersWithAttendance() {
    print('Updating teachers with attendance for date: ${selectedDate.value}');
    for (int i = 0; i < teachersWithAttendance.length; i++) {
      final teacherWithAttendance = teachersWithAttendance[i];
      // Filter attendance by both teacherId and selected date
      final existingAttendance = attendanceRecords.firstWhereOrNull(
        (attendance) =>
            attendance.teacherId == teacherWithAttendance.teacher.teacherId &&
            attendance.attendanceDate == selectedDate.value,
      );

      // Set initial status: if no existing attendance for this date, default to "not_marked"
      // If existing attendance found for this date, use that status
      String updateStatus = AttendanceStatus.notMarked; // Default to not_marked
      if (existingAttendance?.status != null &&
          AttendanceStatus.allStatuses.contains(existingAttendance!.status)) {
        updateStatus = existingAttendance.status!;
        print(
          'Updated teacher ${teacherWithAttendance.teacher.teacherId} status to: $updateStatus for date ${selectedDate.value}',
        );
      } else {
        print(
          'No attendance found for teacher ${teacherWithAttendance.teacher.teacherId} on date ${selectedDate.value}, defaulting to not_marked',
        );
      }

      teachersWithAttendance[i] = teacherWithAttendance.copyWith(
        attendance: existingAttendance,
        selectedStatus: updateStatus,
        remarks: existingAttendance?.remarks ?? '',
      );
    }

    // Force UI refresh
    teachersWithAttendance.refresh();
    print(
      'Updated ${teachersWithAttendance.length} teachers with attendance data',
    );
  }

  /// Update selected date
  void updateSelectedDate(String date) {
    // Validate that the date is not in the future
    if (_isValidDate(date)) {
      selectedDate.value = date;
      print('Date changed to: $date');
      // Reload attendance data for the new date
      loadAttendanceData();
    } else {
      // If future date is selected, default to today
      selectedDate.value = _getCurrentDate();
      showErrorMessage(
        message: 'Cannot select future dates. Defaulted to today.',
      );
      print('Invalid date, defaulted to: ${selectedDate.value}');
      // Reload attendance data for the default date
      loadAttendanceData();
    }
  }

  /// Refresh attendance data for current selected date
  Future<void> refreshAttendanceData() async {
    print('Refreshing attendance data for date: ${selectedDate.value}');
    await loadAttendanceData();
  }

  /// Get attendance status for a specific teacher and date
  String getAttendanceStatusForTeacher(int teacherId) {
    final teacherWithAttendance = teachersWithAttendance.firstWhereOrNull(
      (teacher) => teacher.teacher.teacherId == teacherId,
    );
    return teacherWithAttendance?.selectedStatus ?? AttendanceStatus.notMarked;
  }

  /// Get attendance record for a specific teacher and date
  TeacherAttendanceModel? getAttendanceRecordForTeacher(int teacherId) {
    return attendanceRecords.firstWhereOrNull(
      (attendance) =>
          attendance.teacherId == teacherId &&
          attendance.attendanceDate == selectedDate.value,
    );
  }

  /// Get formatted selected date for display
  String get formattedSelectedDate {
    if (selectedDate.value.isEmpty) return 'No date selected';

    try {
      final date = DateTime.parse(selectedDate.value);
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final selectedDateOnly = DateTime(date.year, date.month, date.day);

      if (selectedDateOnly.isAtSameMomentAs(today)) {
        return 'Today (${selectedDate.value})';
      } else if (selectedDateOnly.isBefore(today)) {
        return '${selectedDate.value} (Past)';
      } else {
        return '${selectedDate.value} (Future)';
      }
    } catch (e) {
      return selectedDate.value;
    }
  }

  /// Update teacher attendance status
  void updateTeacherAttendanceStatus(int teacherId, String status) {
    // Validate status before updating
    if (!AttendanceStatus.allStatuses.contains(status)) {
      print('Invalid status: $status');
      return;
    }

    final index = teachersWithAttendance.indexWhere(
      (teacher) => teacher.teacher.teacherId == teacherId,
    );

    if (index != -1) {
      teachersWithAttendance[index] = teachersWithAttendance[index].copyWith(
        selectedStatus: status,
      );
    }
  }

  /// Update teacher attendance remarks
  void updateTeacherAttendanceRemarks(int teacherId, String remarks) {
    final index = teachersWithAttendance.indexWhere(
      (teacher) => teacher.teacher.teacherId == teacherId,
    );

    if (index != -1) {
      teachersWithAttendance[index] = teachersWithAttendance[index].copyWith(
        remarks: remarks,
      );
    }
  }

  /// Mark attendance for a single teacher
  Future<void> markSingleTeacherAttendance(int teacherId) async {
    // Validate that we're not marking attendance for future dates
    if (!_isValidDate(selectedDate.value)) {
      showErrorMessage(message: 'Cannot mark attendance for future dates');
      return;
    }

    final teacherWithAttendance = teachersWithAttendance.firstWhereOrNull(
      (teacher) => teacher.teacher.teacherId == teacherId,
    );

    if (teacherWithAttendance == null) return;

    // Don't call API for "not_marked" status
    if (teacherWithAttendance.selectedStatus == AttendanceStatus.notMarked) {
      showErrorMessage(message: 'Please select a valid attendance status');
      return;
    }

    try {
      isMarkingAttendance.value = true;

      final attendance = TeacherAttendanceModel(
        teacherAttendanceId:
            teacherWithAttendance.attendance?.teacherAttendanceId ?? 0,
        attendanceDate: selectedDate.value,
        teacherId: teacherId,
        status: teacherWithAttendance.selectedStatus,
        remarks: teacherWithAttendance.remarks,
        isActive: true,
      );

      final result = await _attendanceService.markTeacherAttendance(attendance);

      if (result != null && result['success'] == true) {
        showSuccessMessage(message: result['message']);
        loadAttendanceData(); // Refresh data
      } else {
        showErrorMessage(
          message: result?['message'] ?? 'Failed to mark attendance',
        );
      }
    } catch (e) {
      showErrorMessage(message: 'Error marking attendance: $e');
    } finally {
      isMarkingAttendance.value = false;
    }
  }

  /// Mark attendance for all teachers
  Future<void> markAllTeachersAttendance() async {
    // Validate that we're not marking attendance for future dates
    if (!_isValidDate(selectedDate.value)) {
      showErrorMessage(message: 'Cannot mark attendance for future dates');
      return;
    }

    // Only mark teachers with valid statuses (not "not_marked")
    final teachersToMark = teachersWithAttendance
        .where(
          (teacher) => teacher.selectedStatus != AttendanceStatus.notMarked,
        )
        .toList();

    if (teachersToMark.isEmpty) {
      showErrorMessage(message: 'No teachers available for attendance marking');
      return;
    }

    try {
      isMarkingAttendance.value = true;

      final attendanceList = teachersToMark.map((teacherWithAttendance) {
        return TeacherAttendanceModel(
          teacherAttendanceId:
              teacherWithAttendance.attendance?.teacherAttendanceId ?? 0,
          attendanceDate: selectedDate.value,
          teacherId: teacherWithAttendance.teacher.teacherId!,
          status: teacherWithAttendance.selectedStatus,
          remarks: teacherWithAttendance.remarks,
          isActive: true,
        );
      }).toList();

      final result = await _attendanceService.markMultipleTeacherAttendance(
        attendanceList,
      );

      if (result != null && result['success'] == true) {
        showSuccessMessage(message: result['message']);
        loadAttendanceData(); // Refresh data
      } else {
        showErrorMessage(
          message: result?['message'] ?? 'Failed to mark attendance',
        );
      }
    } catch (e) {
      showErrorMessage(message: 'Error marking attendance: $e');
    } finally {
      isMarkingAttendance.value = false;
    }
  }

  /// Filter teachers based on search query and status
  List<TeacherWithAttendance> get filteredTeachers {
    var filtered = teachersWithAttendance.toList();

    // Filter by search query
    if (searchQuery.value.isNotEmpty) {
      filtered = filtered.where((teacher) {
        final teacherName = teacher.teacher.displayName.toLowerCase();
        final searchLower = searchQuery.value.toLowerCase();
        return teacherName.contains(searchLower);
      }).toList();
    }

    // Filter by status
    if (selectedStatusFilter.value != 'all') {
      filtered = filtered.where((teacher) {
        return teacher.selectedStatus == selectedStatusFilter.value;
      }).toList();
    }

    return filtered;
  }

  /// Get attendance statistics
  Map<String, int> get attendanceStats {
    final stats = <String, int>{
      'total': teachersWithAttendance.length,
      'present': 0,
      'absent': 0,
      'half_day': 0,
      'not_marked': 0,
    };

    for (final teacher in teachersWithAttendance) {
      if (stats.containsKey(teacher.selectedStatus)) {
        stats[teacher.selectedStatus] =
            (stats[teacher.selectedStatus] ?? 0) + 1;
      }
    }

    return stats;
  }

  /// Clear all attendance selections
  void clearAllSelections() {
    for (int i = 0; i < teachersWithAttendance.length; i++) {
      teachersWithAttendance[i] = teachersWithAttendance[i].copyWith(
        selectedStatus: AttendanceStatus.notMarked, // Default to not_marked
        remarks: '',
      );
    }
  }

  /// Reset any invalid statuses to prevent dropdown errors
  void resetInvalidStatuses() {
    for (int i = 0; i < teachersWithAttendance.length; i++) {
      final currentStatus = teachersWithAttendance[i].selectedStatus;
      if (!AttendanceStatus.allStatuses.contains(currentStatus)) {
        teachersWithAttendance[i] = teachersWithAttendance[i].copyWith(
          selectedStatus: AttendanceStatus.notMarked, // Default to not_marked
        );
      }
    }
  }

  /// Select all teachers as present
  void selectAllAsPresent() {
    for (int i = 0; i < teachersWithAttendance.length; i++) {
      teachersWithAttendance[i] = teachersWithAttendance[i].copyWith(
        selectedStatus: AttendanceStatus.present,
      );
    }
  }

  /// Select all teachers as absent
  void selectAllAsAbsent() {
    for (int i = 0; i < teachersWithAttendance.length; i++) {
      teachersWithAttendance[i] = teachersWithAttendance[i].copyWith(
        selectedStatus: AttendanceStatus.absent,
      );
    }
  }

  /// Get teacher display name
  String getTeacherDisplayName(TeacherModel teacher) {
    return teacher.displayName;
  }

  /// Get teacher initials
  String getTeacherInitials(TeacherModel teacher) {
    return teacher.initials;
  }

  /// Check if attendance is marked for teacher
  bool isAttendanceMarked(int teacherId) {
    final teacher = teachersWithAttendance.firstWhereOrNull(
      (teacher) => teacher.teacher.teacherId == teacherId,
    );
    return teacher?.selectedStatus != AttendanceStatus.notMarked;
  }

  /// Get attendance status color
  Color getAttendanceStatusColor(String status) {
    switch (status) {
      case AttendanceStatus.present:
        return Colors.green;
      case AttendanceStatus.absent:
        return Colors.red;
      case AttendanceStatus.halfDay:
        return Colors.orange;
      case AttendanceStatus.notMarked:
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }
}
