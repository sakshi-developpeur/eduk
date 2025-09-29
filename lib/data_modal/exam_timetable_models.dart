/// Class Subject Model for API Response
class ClassSubjectModel {
  final int classSubjectId;
  final int classId;
  final int streamId;
  final List<int> subjectId;
  final String className;
  final String streamName;
  final List<String> subjectName;

  ClassSubjectModel({
    required this.classSubjectId,
    required this.classId,
    required this.streamId,
    required this.subjectId,
    required this.className,
    required this.streamName,
    required this.subjectName,
  });

  factory ClassSubjectModel.fromJson(Map<String, dynamic> json) {
    return ClassSubjectModel(
      classSubjectId: json['classSubjectId'] ?? 0,
      classId: json['classId'] ?? 0,
      streamId: json['streamId'] ?? 0,
      subjectId: List<int>.from(json['subjectId'] ?? []),
      className: json['className'] ?? '',
      streamName: json['streamName'] ?? '',
      subjectName: List<String>.from(json['subjectName'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'classSubjectId': classSubjectId,
      'classId': classId,
      'streamId': streamId,
      'subjectId': subjectId,
      'className': className,
      'streamName': streamName,
      'subjectName': subjectName,
    };
  }

  /// Get subjects as SubjectRow list for timetable creation
  List<ExamSubjectRow> getSubjectsAsExamRows() {
    List<ExamSubjectRow> subjectRows = [];
    for (int i = 0; i < subjectId.length && i < subjectName.length; i++) {
      subjectRows.add(
        ExamSubjectRow(subjectId: subjectId[i], subjectName: subjectName[i]),
      );
    }
    return subjectRows;
  }
}

/// Exam Type Model for API Response
class ExamTypeModel {
  final int examMasterId;
  final String examType;

  ExamTypeModel({required this.examMasterId, required this.examType});

  factory ExamTypeModel.fromJson(Map<String, dynamic> json) {
    return ExamTypeModel(
      examMasterId: json['examMasterId'] ?? 0,
      examType: json['examType'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'examMasterId': examMasterId, 'examType': examType};
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ExamTypeModel &&
        other.examMasterId == examMasterId &&
        other.examType == examType;
  }

  @override
  int get hashCode => examMasterId.hashCode ^ examType.hashCode;
}

/// Individual Subject Row for Exam Timetable
class ExamSubjectRow {
  final int subjectId;
  final String subjectName;
  String examDate;
  String startTime;
  String endTime;
  String duration;

  ExamSubjectRow({
    required this.subjectId,
    required this.subjectName,
    this.examDate = '',
    this.startTime = '',
    this.endTime = '',
    this.duration = '',
  });

  /// Convert to API format
  Map<String, dynamic> toJson() {
    return {
      'subjectId': subjectId,
      'subjectName': subjectName,
      'startTime': startTime,
      'endTime': endTime,
      'examDate': examDate,
      'duration': duration,
    };
  }

  /// Create copy with updated values
  ExamSubjectRow copyWith({
    int? subjectId,
    String? subjectName,
    String? examDate,
    String? startTime,
    String? endTime,
    String? duration,
  }) {
    return ExamSubjectRow(
      subjectId: subjectId ?? this.subjectId,
      subjectName: subjectName ?? this.subjectName,
      examDate: examDate ?? this.examDate,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      duration: duration ?? this.duration,
    );
  }

  /// Check if all required fields are filled
  bool get isComplete {
    return examDate.isNotEmpty &&
        startTime.isNotEmpty &&
        endTime.isNotEmpty &&
        duration.isNotEmpty;
  }

  /// Validate exam date is in future
  bool get isValidDate {
    if (examDate.isEmpty) return false;
    try {
      final date = DateTime.parse(examDate);
      final today = DateTime.now();
      return date.isAfter(DateTime(today.year, today.month, today.day));
    } catch (e) {
      return false;
    }
  }

  /// Validate start time is before end time
  bool get isValidTimeRange {
    if (startTime.isEmpty || endTime.isEmpty) return false;
    try {
      final start = _parseTime(startTime);
      final end = _parseTime(endTime);
      return start.isBefore(end);
    } catch (e) {
      return false;
    }
  }

  DateTime _parseTime(String timeString) {
    final parts = timeString.split(':');
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);
    return DateTime(2000, 1, 1, hour, minute);
  }
}

/// Create Exam Timetable Request Model
class CreateExamTimetableRequest {
  final int examId;
  final String examName;
  final String examType;
  final int examMasterId;
  final int classId;
  final int sectionId;
  final int streamId;
  final int teacherId;
  final String firstName;
  final String className;
  final String sectionName;
  final String streamName;
  final List<ExamSubjectRow> data;

  CreateExamTimetableRequest({
    required this.examId,
    required this.examName,
    required this.examType,
    required this.examMasterId,
    required this.classId,
    required this.sectionId,
    required this.streamId,
    required this.teacherId,
    required this.firstName,
    required this.className,
    required this.sectionName,
    required this.streamName,
    required this.data,
  });

  Map<String, dynamic> toJson() {
    return {
      'examId': examId,
      'examName': examName,
      'examType': examType,
      'examMasterId': examMasterId,
      'classId': classId,
      'sectionId': sectionId,
      'streamId': streamId,
      'teacherId': teacherId,
      'firstName': firstName,
      'className': className,
      'sectionName': sectionName,
      'streamName': streamName,
      'data': data.map((subject) => subject.toJson()).toList(),
    };
  }

  /// Check if all subjects are complete
  bool get isComplete {
    return data.every((subject) => subject.isComplete);
  }

  /// Check if all dates are valid (future dates)
  bool get hasValidDates {
    return data.every((subject) => subject.isValidDate);
  }

  /// Check if all time ranges are valid
  bool get hasValidTimeRanges {
    return data.every((subject) => subject.isValidTimeRange);
  }

  /// Get validation errors
  List<String> getValidationErrors() {
    List<String> errors = [];

    if (examName.trim().isEmpty) {
      errors.add('Exam name is required');
    }

    if (examType.trim().isEmpty) {
      errors.add('Exam type is required');
    }

    for (int i = 0; i < data.length; i++) {
      final subject = data[i];
      final subjectName = subject.subjectName;

      if (!subject.isValidDate) {
        errors.add('$subjectName: Invalid or past exam date');
      }

      if (!subject.isValidTimeRange) {
        errors.add('$subjectName: Invalid time range');
      }

      if (subject.duration.trim().isEmpty) {
        errors.add('$subjectName: Duration is required');
      }
    }

    return errors;
  }
}
