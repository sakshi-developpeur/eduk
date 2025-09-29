import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import '../../../../app_manager/user_data.dart';
import '../services/attendance_service.dart';
import '../../../../data_modal/attendance_models.dart';

class AttendanceController extends BaseController {
  final AttendanceService _attendanceService = Get.find<AttendanceService>();

  // Observable variables
  var attendanceList = <AttendanceModel>[].obs;
  var currentMonth = DateTime.now().month.obs;
  var currentYear = DateTime.now().year.obs;
  var calendarDays = <CalendarDay>[].obs;
  var attendanceSummary = Rxn<AttendanceSummary>();

  @override
  void onInit() {
    super.onInit();
    _loadAttendanceData();
  }

  /// Load attendance data
  Future<void> _loadAttendanceData() async {
    try {
      setLoadingState(true);

      // Get student ID from local storage
      final studentId = UserData().getLoginData.studentId;
      if (studentId == null) {
        print('Student ID not found in local storage');
        return;
      }

      // Fetch attendance data
      final attendance = await _attendanceService.getStudentAttendance(
        studentId,
      );
      if (attendance != null) {
        attendanceList.value = attendance;
        _updateCalendar();
        _updateSummary();
        print('Attendance data loaded successfully');
      } else {
        print('Failed to load attendance data');
      }
    } catch (e) {
      print('Error loading attendance data: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Refresh attendance data
  Future<void> refreshAttendanceData() async {
    await _loadAttendanceData();
  }

  /// Update calendar for current month
  void _updateCalendar() {
    calendarDays.value = _attendanceService.createCalendarDays(
      currentYear.value,
      currentMonth.value,
      attendanceList,
    );
  }

  /// Update attendance summary
  void _updateSummary() {
    attendanceSummary.value = _attendanceService.getAttendanceSummary(
      attendanceList,
    );
  }

  /// Navigate to previous month
  void previousMonth() {
    if (currentMonth.value == 1) {
      currentMonth.value = 12;
      currentYear.value--;
    } else {
      currentMonth.value--;
    }
    _updateCalendar();
  }

  /// Navigate to next month
  void nextMonth() {
    if (currentMonth.value == 12) {
      currentMonth.value = 1;
      currentYear.value++;
    } else {
      currentMonth.value++;
    }
    _updateCalendar();
  }

  /// Get current month name
  String getCurrentMonthName() {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return months[currentMonth.value - 1];
  }

  /// Get current year
  int getCurrentYear() {
    return currentYear.value;
  }

  /// Get attendance rate
  double getAttendanceRate() {
    return attendanceSummary.value?.attendanceRate ?? 0.0;
  }

  /// Get present days count
  int getPresentDays() {
    return attendanceSummary.value?.presentDays ?? 0;
  }

  /// Get absent days count
  int getAbsentDays() {
    return attendanceSummary.value?.absentDays ?? 0;
  }

  /// Get total days count
  int getTotalDays() {
    return attendanceSummary.value?.totalDays ?? 0;
  }

  /// Get student name from attendance data
  String getStudentName() {
    if (attendanceList.isNotEmpty &&
        attendanceList.first.attendance.isNotEmpty) {
      return attendanceList.first.attendance.first.studentName;
    }
    return 'Student';
  }
}
