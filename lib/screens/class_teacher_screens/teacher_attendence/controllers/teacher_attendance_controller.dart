import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/user_data.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import '../services/teacher_attendance_service.dart';
import '../../../../data_modal/attendance_models.dart';

enum AttendanceStatus { notMarked, present, absent }

class StudentRow {
  final int studentId;
  final String studentName;
  final String? className;
  final String? sectionName;
  final int rollNo;
  final Rx<AttendanceStatus> status = AttendanceStatus.notMarked.obs;

  StudentRow({
    required this.studentId,
    required this.studentName,
    required this.rollNo,
    this.className,
    this.sectionName,
  });
}

class TeacherAttendanceController extends BaseController {
  final TeacherAttendanceService _service =
      Get.find<TeacherAttendanceService>();

  var students = <StudentRow>[].obs;
  var selectedDate = DateTime.now().obs;
  var attendanceId = 0.obs;
  RxInt classId = 0.obs;
  RxInt sectionId = 0.obs;

  // map of studentId -> existing AttendanceEntry from last search
  final Map<int, AttendanceEntry> existingAttendanceEntries = {};

  @override
  void onInit() {
    super.onInit();
    () async {
      await loadStudents();
      await searchAttendanceForDate(selectedDate.value);
    }();
  }

  Future<void> loadStudents() async {
    try {
      setLoadingState(true);
      final data = await _service.getStudentsByClassSection(
        UserData().getTeacherProfileData.classId ?? 0,
        UserData().getTeacherProfileData.sectionId ?? 0,
      );
      if (data != null) {
        students.value = data.map((s) {
          final id = s['studentId'] ?? 0;
          final name =
              s['studentName'] ??
              '${s['firstName'] ?? ''} ${s['lastName'] ?? ''}';
          final roll = s['rollNo'] ?? 0;
          final className = s['className'] ?? '';
          final sectionName = s['sectionName'] ?? '';
          final row = StudentRow(
            studentId: id,
            studentName: name,
            rollNo: roll,
            className: className,
            sectionName: sectionName,
          );
          row.status.value = AttendanceStatus.notMarked;
          return row;
        }).toList();
      }
    } catch (e) {
      print('Error loading students: $e');
    } finally {
      setLoadingState(false);
    }
  }

  Future<void> searchAttendanceForDate(DateTime date) async {
    final iso =
        '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    try {
      setLoadingState(true);
      final attendanceList = await _service.searchAttendance(
        iso,
        UserData().getTeacherProfileData.classId ?? 0,
        UserData().getTeacherProfileData.sectionId ?? 0,
      );
      if (attendanceList != null && attendanceList.isNotEmpty) {
        final att = attendanceList.first; // use first record
        attendanceId.value = att.attendanceId;
        final map = <int, bool?>{};
        existingAttendanceEntries.clear();
        for (var entry in att.attendance) {
          map[entry.studentId] = entry.active;
          existingAttendanceEntries[entry.studentId] = entry;
        }

        // apply to students (set present/absent when found, otherwise notMarked)
        for (var s in students) {
          final found = map[s.studentId];
          if (found == null) {
            s.status.value = AttendanceStatus.notMarked;
          } else if (found) {
            s.status.value = AttendanceStatus.present;
          } else {
            s.status.value = AttendanceStatus.absent;
          }
        }
      } else {
        // not marked -> set NotMarked
        existingAttendanceEntries.clear();
        attendanceId.value = 0;
        for (var s in students) {
          s.status.value = AttendanceStatus.notMarked;
        }
      }
    } catch (e) {
      print('Error searching attendance: $e');
      existingAttendanceEntries.clear();
      attendanceId.value = 0;
    } finally {
      setLoadingState(false);
    }
  }

  void markPresent(StudentRow s) {
    s.status.value = AttendanceStatus.present;
  }

  void markAbsent(StudentRow s) {
    s.status.value = AttendanceStatus.absent;
  }

  /// Build request body and call update API
  Future<void> saveAttendance() async {
    final date = selectedDate.value;
    final iso =
        '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

    final selected = students
        .where((s) => s.status.value != AttendanceStatus.notMarked)
        .toList();
    if (selected.isEmpty) {
      showErrorMessage(
        message: 'Please select at least one student before saving',
      );
      return;
    }

    final attendanceArray = selected.map((s) {
      final existing = existingAttendanceEntries[s.studentId];
      return {
        'studentId': s.studentId,
        'studentName': s.studentName,
        'active': s.status.value == AttendanceStatus.present,
        'remarks': '',
        'className': existing?.className ?? s.className,
        'sectionName': existing?.sectionName ?? s.sectionName,
        'streamName': existing?.streamName ?? '',
      };
    }).toList();

    final body = {
      'attendanceId': attendanceId.value,
      'attendanceDate': iso,
      'classId': UserData().getTeacherProfileData.classId ?? 0,
      'sectionId': UserData().getTeacherProfileData.sectionId ?? 0,
      'teacherId': UserData().getLoginData.teacherId ?? 0,
      'streamId': 0,
      'attendance': attendanceArray,
    };

    try {
      setLoadingState(true);
      final ok = await _service.updateAttendance(attendanceId.value, body);
      if (ok) {
        showSuccessMessage(message: 'Attendance saved');
        loadStudents().then((onValue) {
          searchAttendanceForDate(selectedDate.value);
        });
      } else {
        showErrorMessage(message: 'Failed to save attendance');
      }
    } catch (e) {
      print('Error saving attendance: $e');
      showErrorMessage(message: 'Failed to save attendance');
    } finally {
      setLoadingState(false);
    }
  }

  /// Build request body and call post API
  Future<void> markAttendance() async {
    final date = selectedDate.value;
    final iso =
        '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

    final selected = students
        .where((s) => s.status.value != AttendanceStatus.notMarked)
        .toList();
    if (selected.isEmpty) {
      showErrorMessage(
        message: 'Please select at least one student before saving',
      );
      return;
    }

    final attendanceArray = selected.map((s) {
      // final existing = existingAttendanceEntries[s.studentId];
      return {
        'studentId': s.studentId,
        'studentName': s.studentName,
        'active': s.status.value == AttendanceStatus.present,
        'remarks': '',
        'className': UserData().getTeacherProfileData.className,
        'sectionName': UserData().getTeacherProfileData.sectionName,
        // 'streamName': existing?.streamName ?? '',
      };
    }).toList();

    final body = {
      'attendanceId': 0,
      'attendanceDate': iso,
      'classId': UserData().getTeacherProfileData.classId ?? 0,
      'sectionId': UserData().getTeacherProfileData.sectionId ?? 0,
      'teacherId': UserData().getLoginData.teacherId ?? 0,
      // 'streamId': 0,
      'attendance': attendanceArray,
    };

    try {
      setLoadingState(true);
      final ok = await _service.markAttendence(body);
      if (ok) {
        showSuccessMessage(message: 'Attendance saved');
        loadStudents().then((onValue) {
          searchAttendanceForDate(selectedDate.value);
        });
      } else {
        showErrorMessage(message: 'Failed to save attendance');
      }
    } catch (e) {
      print('Error saving attendance: $e');
      showErrorMessage(message: 'Failed to save attendance');
    } finally {
      setLoadingState(false);
    }
  }
}
