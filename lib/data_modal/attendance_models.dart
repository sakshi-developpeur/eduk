class AttendanceModel {
  final int attendanceId;
  final String attendanceDate;
  final int classId;
  final int sectionId;
  final int teacherId;
  final int? streamId;
  final List<AttendanceEntry> attendance;

  AttendanceModel({
    required this.attendanceId,
    required this.attendanceDate,
    required this.classId,
    required this.sectionId,
    required this.teacherId,
    this.streamId,
    required this.attendance,
  });

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    return AttendanceModel(
      attendanceId: json['attendanceId'] ?? 0,
      attendanceDate: json['attendanceDate'] ?? '',
      classId: json['classId'] ?? 0,
      sectionId: json['sectionId'] ?? 0,
      teacherId: json['teacherId'] ?? 0,
      streamId: json['streamId'],
      attendance:
          (json['attendance'] as List<dynamic>?)
              ?.map((entry) => AttendanceEntry.fromJson(entry))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'attendanceId': attendanceId,
      'attendanceDate': attendanceDate,
      'classId': classId,
      'sectionId': sectionId,
      'teacherId': teacherId,
      'streamId': streamId,
      'attendance': attendance.map((entry) => entry.toJson()).toList(),
    };
  }
}

class AttendanceEntry {
  final int studentId;
  final String studentName;
  final bool active;
  final String remarks;
  final String? className;
  final String? sectionName;
  final String? streamName;

  AttendanceEntry({
    required this.studentId,
    required this.studentName,
    required this.active,
    required this.remarks,
    this.className,
    this.sectionName,
    this.streamName,
  });

  factory AttendanceEntry.fromJson(Map<String, dynamic> json) {
    return AttendanceEntry(
      studentId: json['studentId'] ?? 0,
      studentName: json['studentName'] ?? '',
      active: json['active'] ?? false,
      remarks: json['remarks'] ?? '',
      className: json['className'],
      sectionName: json['sectionName'],
      streamName: json['streamName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'studentId': studentId,
      'studentName': studentName,
      'active': active,
      'remarks': remarks,
      'className': className,
      'sectionName': sectionName,
      'streamName': streamName,
    };
  }
}

class AttendanceSummary {
  final int presentDays;
  final int absentDays;
  final double attendanceRate;
  final int totalDays;

  AttendanceSummary({
    required this.presentDays,
    required this.absentDays,
    required this.attendanceRate,
    required this.totalDays,
  });

  factory AttendanceSummary.fromAttendanceList(
    List<AttendanceModel> attendanceList,
  ) {
    int presentDays = 0;
    int absentDays = 0;

    for (var attendance in attendanceList) {
      for (var entry in attendance.attendance) {
        if (entry.active) {
          presentDays++;
        } else {
          absentDays++;
        }
      }
    }

    int totalDays = presentDays + absentDays;
    double attendanceRate = totalDays > 0
        ? (presentDays / totalDays) * 100
        : 0.0;

    return AttendanceSummary(
      presentDays: presentDays,
      absentDays: absentDays,
      attendanceRate: attendanceRate,
      totalDays: totalDays,
    );
  }
}

class CalendarDay {
  final int day;
  final bool isPresent;
  final bool isAbsent;
  final bool isCurrentMonth;
  final bool isToday;
  final String? remarks;

  CalendarDay({
    required this.day,
    this.isPresent = false,
    this.isAbsent = false,
    this.isCurrentMonth = true,
    this.isToday = false,
    this.remarks,
  });
}
