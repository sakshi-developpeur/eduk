import 'package:venture_edu_pro/data_modal/teacher_models.dart';

class TeacherAttendanceModel {
  final int? teacherAttendanceId;
  final String? attendanceDate;
  final int? teacherId;
  final String? status;
  final String? remarks;
  final bool? isActive;

  TeacherAttendanceModel({
    this.teacherAttendanceId,
    this.attendanceDate,
    this.teacherId,
    this.status,
    this.remarks,
    this.isActive,
  });

  factory TeacherAttendanceModel.fromJson(Map<String, dynamic> json) {
    return TeacherAttendanceModel(
      teacherAttendanceId: json['teacherAttendanceId'],
      attendanceDate: json['attendanceDate'],
      teacherId: json['teacherId'],
      status: json['status'],
      remarks: json['remarks'],
      isActive: json['isActive'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'teacherAttendanceId': teacherAttendanceId ?? 0,
      'attendanceDate': attendanceDate ?? '',
      'teacherId': teacherId ?? 0,
      'status': status ?? '',
      'remarks': remarks ?? '',
      'isActive': isActive ?? true,
    };
  }

  Map<String, dynamic> toMarkAttendanceJson() {
    return {
      'teacherAttendanceId': 0,
      'attendanceDate': attendanceDate ?? '',
      'teacherId': teacherId ?? 0,
      'status': status ?? '',
      'remarks': remarks ?? '',
      'isActive': isActive ?? true,
    };
  }
}

class TeacherAttendanceResponse {
  final List<TeacherAttendanceModel> data;
  final String message;
  final int status;

  TeacherAttendanceResponse({
    required this.data,
    required this.message,
    required this.status,
  });

  factory TeacherAttendanceResponse.fromJson(Map<String, dynamic> json) {
    return TeacherAttendanceResponse(
      data:
          (json['data'] as List<dynamic>?)
              ?.map((item) => TeacherAttendanceModel.fromJson(item))
              .toList() ??
          [],
      message: json['message'] ?? '',
      status: json['status'] ?? 0,
    );
  }
}

class TeacherWithAttendance {
  final TeacherModel teacher;
  final TeacherAttendanceModel? attendance;
  final String selectedStatus;
  final String remarks;

  TeacherWithAttendance({
    required this.teacher,
    this.attendance,
    this.selectedStatus = 'not_marked',
    this.remarks = '',
  });

  TeacherWithAttendance copyWith({
    TeacherModel? teacher,
    TeacherAttendanceModel? attendance,
    String? selectedStatus,
    String? remarks,
  }) {
    return TeacherWithAttendance(
      teacher: teacher ?? this.teacher,
      attendance: attendance ?? this.attendance,
      selectedStatus: selectedStatus ?? this.selectedStatus,
      remarks: remarks ?? this.remarks,
    );
  }

  bool get hasAttendance => attendance != null;
  bool get isPresent => selectedStatus == 'present';
  bool get isAbsent => selectedStatus == 'absent';
  bool get isHalfDay => selectedStatus == 'half_day';
  bool get isNotMarked => selectedStatus == 'not_marked';
}

class AttendanceStatus {
  static const String present = 'present';
  static const String absent = 'absent';
  static const String halfDay = 'half_day';
  static const String notMarked = 'not_marked';

  static const List<String> allStatuses = [notMarked, present, absent, halfDay];

  static String getDisplayName(String status) {
    switch (status) {
      case present:
        return 'Present';
      case absent:
        return 'Absent';
      case halfDay:
        return 'Half Day';
      case notMarked:
        return 'Not Marked';
      default:
        return 'Unknown';
    }
  }

  static String getDescription(String status) {
    switch (status) {
      case present:
        return 'Teacher is present for the full day';
      case absent:
        return 'Teacher is absent for the day';
      case halfDay:
        return 'Teacher is present for half day only';
      case notMarked:
        return 'Attendance not marked yet';
      default:
        return '';
    }
  }

  static String getColor(String status) {
    switch (status) {
      case present:
        return 'green';
      case absent:
        return 'red';
      case halfDay:
        return 'orange';
      case notMarked:
        return 'gray';
      default:
        return 'gray';
    }
  }
}

class AttendanceFormData {
  String attendanceDate;
  String selectedTeacherId;
  String selectedStatus;
  String remarks;

  AttendanceFormData({
    this.attendanceDate = '',
    this.selectedTeacherId = '',
    this.selectedStatus = AttendanceStatus.notMarked,
    this.remarks = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'teacherAttendanceId': 0,
      'attendanceDate': attendanceDate,
      'teacherId': int.tryParse(selectedTeacherId) ?? 0,
      'status': selectedStatus,
      'remarks': remarks,
      'isActive': true,
    };
  }

  bool get isValid {
    return attendanceDate.isNotEmpty &&
        selectedTeacherId.isNotEmpty &&
        selectedStatus != AttendanceStatus.notMarked;
  }
}
