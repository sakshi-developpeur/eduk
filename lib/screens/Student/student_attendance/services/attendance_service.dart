import 'package:get/get.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../data_modal/attendance_models.dart';

class AttendanceService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get student attendance by student ID
  Future<List<AttendanceModel>?> getStudentAttendance(int studentId) async {
    try {
      final response = await _apiRepository.getApi(
        '${EndPoints.getStudentAttendance}/$studentId',
      );

      if (response.statusCode == 200) {
        final data = response.body;
        print('Attendance API Response: $data');

        if (data != null && data is List) {
          return data.map((item) => AttendanceModel.fromJson(item)).toList();
        }
      }
      return null;
    } catch (e) {
      print('Error getting student attendance: $e');
      return null;
    }
  }

  /// Get attendance summary from attendance list
  AttendanceSummary getAttendanceSummary(List<AttendanceModel> attendanceList) {
    return AttendanceSummary.fromAttendanceList(attendanceList);
  }

  /// Get attendance data for a specific month
  List<AttendanceModel> getAttendanceForMonth(
    List<AttendanceModel> attendanceList,
    int year,
    int month,
  ) {
    return attendanceList.where((attendance) {
      final date = DateTime.parse(attendance.attendanceDate);
      return date.year == year && date.month == month;
    }).toList();
  }

  /// Create calendar days for a specific month
  List<CalendarDay> createCalendarDays(
    int year,
    int month,
    List<AttendanceModel> attendanceList,
  ) {
    final daysInMonth = DateTime(year, month + 1, 0).day;
    final firstDayOfMonth = DateTime(year, month, 1);
    final firstWeekday = firstDayOfMonth.weekday;
    final today = DateTime.now();

    List<CalendarDay> calendarDays = [];

    // Add empty days for the first week
    for (int i = 1; i < firstWeekday; i++) {
      calendarDays.add(CalendarDay(day: 0, isCurrentMonth: false));
    }

    // Create attendance map for quick lookup
    Map<int, AttendanceEntry> attendanceMap = {};
    for (var attendance in attendanceList) {
      final date = DateTime.parse(attendance.attendanceDate);
      if (date.year == year && date.month == month) {
        for (var entry in attendance.attendance) {
          attendanceMap[date.day] = entry;
        }
      }
    }

    // Add days of the month
    for (int day = 1; day <= daysInMonth; day++) {
      final isToday =
          year == today.year && month == today.month && day == today.day;
      final attendance = attendanceMap[day];

      calendarDays.add(
        CalendarDay(
          day: day,
          isPresent: attendance?.active ?? false,
          isAbsent: attendance != null && !attendance.active,
          isCurrentMonth: true,
          isToday: isToday,
          remarks: attendance?.remarks,
        ),
      );
    }

    return calendarDays;
  }
}
