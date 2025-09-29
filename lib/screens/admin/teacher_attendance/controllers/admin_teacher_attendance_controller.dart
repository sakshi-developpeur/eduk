import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/teacher_models.dart';
import '../../../../data_modal/teacher_attendance_models.dart';
import '../../../hr_screens/mark_teacher_attendence/services/teacher_attendance_service.dart';
import '../../../hr_screens/staff/services/staff_service.dart';

class AdminTeacherAttendanceController extends BaseController {
  final TeacherAttendanceService _attendanceService = TeacherAttendanceService();
  final StaffService _staffService = StaffService();

  // Teachers list
  final RxList<TeacherModel> teachers = <TeacherModel>[].obs;
  final RxList<TeacherWithAttendance> teachersWithAttendance = <TeacherWithAttendance>[].obs;

  // Attendance data
  final RxList<TeacherAttendanceModel> attendanceRecords = <TeacherAttendanceModel>[].obs;

  // Selected date
  final RxString selectedDate = ''.obs;

  // UI state
  final RxString searchQuery = ''.obs;
  final RxString selectedStatusFilter = 'all'.obs;

  // Controllers
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    _initializeData();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  void _initializeData() {
    selectedDate.value = _getCurrentDate();
    loadTeachers();
    loadAttendanceData();
  }

  String _getCurrentDate() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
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
        teachers.clear();
        teachersWithAttendance.clear();
        showErrorMessage(message: 'No teachers found');
      }
    } catch (e) {
      print('Error loading teachers: $e');
      teachers.clear();
      teachersWithAttendance.clear();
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
      final response = await _attendanceService.getAttendanceByDate(selectedDate.value);

      if (response != null && response.data.isNotEmpty) {
        print('Received ${response.data.length} attendance records for date ${selectedDate.value}');
        attendanceRecords.assignAll(response.data);
      } else {
        // If no data for specific date, try to get all attendance data and filter client-side
        print('No data for specific date, trying to load all attendance data...');
        final allResponse = await _attendanceService.getAllTeacherAttendance();

        if (allResponse != null && allResponse.data.isNotEmpty) {
          print('Received ${allResponse.data.length} total attendance records');

          // Filter records by selected date (client-side filtering)
          final filteredRecords = allResponse.data.where((record) {
            return record.attendanceDate == selectedDate.value;
          }).toList();

          print('Filtered to ${filteredRecords.length} records for date ${selectedDate.value}');
          attendanceRecords.assignAll(filteredRecords);
        } else {
          print('No attendance data available');
          attendanceRecords.clear();
        }
      }

      // Update teachers with the filtered attendance data
      if (teachers.isNotEmpty) {
        _updateTeachersWithAttendance();
      }
    } catch (e) {
      print('Error loading attendance data: $e');
      // Clear existing records and reinitialize with default status
      attendanceRecords.clear();
      if (teachers.isNotEmpty) {
        _initializeTeachersWithAttendance();
      }
    }
  }

  /// Initialize teachers with attendance data
  void _initializeTeachersWithAttendance() {
    print('Initializing teachers with attendance for date: ${selectedDate.value}');
    print('Available attendance records: ${attendanceRecords.length}');

    teachersWithAttendance.clear();

    for (final teacher in teachers) {
      // Filter attendance by both teacherId and selected date
      final existingAttendance = attendanceRecords.firstWhereOrNull(
        (attendance) =>
            attendance.teacherId == teacher.teacherId &&
            attendance.attendanceDate == selectedDate.value,
      );

      // Set initial status: if no existing attendance for this date, default to "not_marked"
      // If existing attendance found for this date, use that status
      String initialStatus = AttendanceStatus.notMarked; // Default to not_marked
      if (existingAttendance?.status != null &&
          AttendanceStatus.allStatuses.contains(existingAttendance!.status)) {
        initialStatus = existingAttendance.status!;
        print('Found attendance for teacher ${teacher.teacherId}: ${existingAttendance.status}');
      } else {
        print('No attendance found for teacher ${teacher.teacherId}, defaulting to not_marked');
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
    print('Available attendance records: ${attendanceRecords.length}');

    for (int i = 0; i < teachersWithAttendance.length; i++) {
      final teacherWithAttendance = teachersWithAttendance[i];
      final teacher = teacherWithAttendance.teacher;

      // Filter attendance by both teacherId and selected date
      final existingAttendance = attendanceRecords.firstWhereOrNull(
        (attendance) =>
            attendance.teacherId == teacher.teacherId &&
            attendance.attendanceDate == selectedDate.value,
      );

      // Update the attendance record
      if (existingAttendance != null) {
        teachersWithAttendance[i] = TeacherWithAttendance(
          teacher: teacher,
          attendance: existingAttendance,
          selectedStatus: existingAttendance.status ?? AttendanceStatus.notMarked,
          remarks: existingAttendance.remarks ?? '',
        );
      } else {
        // If no attendance record found, reset to default
        teachersWithAttendance[i] = TeacherWithAttendance(
          teacher: teacher,
          attendance: null,
          selectedStatus: AttendanceStatus.notMarked,
          remarks: '',
        );
      }
    }
  }

  /// Update selected date
  void updateSelectedDate(String date) {
    selectedDate.value = date;
    loadAttendanceData();
  }

  /// Get formatted selected date
  String get formattedSelectedDate {
    if (selectedDate.value.isEmpty) return 'No date selected';
    
    try {
      final date = DateTime.parse(selectedDate.value);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return selectedDate.value;
    }
  }

  /// Get filtered teachers based on search and status filter
  List<TeacherWithAttendance> get filteredTeachers {
    var filtered = teachersWithAttendance.toList();

    // Filter by search query
    if (searchQuery.value.isNotEmpty) {
      filtered = filtered.where((teacherWithAttendance) {
        final teacher = teacherWithAttendance.teacher;
        final searchLower = searchQuery.value.toLowerCase();
        return teacher.displayName.toLowerCase().contains(searchLower) ||
            teacher.roleDisplay.toLowerCase().contains(searchLower);
      }).toList();
    }

    // Filter by status
    if (selectedStatusFilter.value != 'all') {
      filtered = filtered.where((teacherWithAttendance) {
        return teacherWithAttendance.selectedStatus == selectedStatusFilter.value;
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

    for (final teacherWithAttendance in teachersWithAttendance) {
      final status = teacherWithAttendance.selectedStatus;
      switch (status) {
        case AttendanceStatus.present:
          stats['present'] = (stats['present'] ?? 0) + 1;
          break;
        case AttendanceStatus.absent:
          stats['absent'] = (stats['absent'] ?? 0) + 1;
          break;
        case AttendanceStatus.halfDay:
          stats['half_day'] = (stats['half_day'] ?? 0) + 1;
          break;
        case AttendanceStatus.notMarked:
          stats['not_marked'] = (stats['not_marked'] ?? 0) + 1;
          break;
      }
    }

    return stats;
  }
}
