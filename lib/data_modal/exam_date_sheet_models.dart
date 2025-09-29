class ExamDateSheetModel {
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
  final String? streamName;
  final List<ExamSubjectModel> data;

  ExamDateSheetModel({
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
    this.streamName,
    required this.data,
  });

  factory ExamDateSheetModel.fromMap(Map<String, dynamic> map) {
    return ExamDateSheetModel(
      examId: map['examId'] ?? 0,
      examName: map['examName'] ?? '',
      examType: map['examType'] ?? '',
      examMasterId: map['examMasterId'] ?? 0,
      classId: map['classId'] ?? 0,
      sectionId: map['sectionId'] ?? 0,
      streamId: map['streamId'] ?? 0,
      teacherId: map['teacherId'] ?? 0,
      firstName: map['firstName'] ?? '',
      className: map['className'] ?? '',
      sectionName: map['sectionName'] ?? '',
      streamName: map['streamName'],
      data:
          (map['data'] as List<dynamic>?)
              ?.map((item) => ExamSubjectModel.fromMap(item))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toMap() {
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
      'data': data.map((item) => item.toMap()).toList(),
    };
  }

  /// Get formatted exam name with type
  String getFormattedExamName() {
    return '$examName ($examType)';
  }

  /// Get class and section info
  String getClassSectionInfo() {
    return '$className - $sectionName';
  }

  /// Get teacher info
  String getTeacherInfo() {
    return 'Teacher: $firstName';
  }

  /// Get subjects with scheduled dates
  List<ExamSubjectModel> getScheduledSubjects() {
    return data.where((subject) => subject.examDate != null).toList();
  }

  /// Get subjects without scheduled dates
  List<ExamSubjectModel> getUnscheduledSubjects() {
    return data.where((subject) => subject.examDate == null).toList();
  }

  /// Get exam date range
  String? getExamDateRange() {
    final scheduledSubjects = getScheduledSubjects();
    if (scheduledSubjects.isEmpty) return null;

    final dates = scheduledSubjects
        .map((subject) => DateTime.parse(subject.examDate!))
        .toList();
    dates.sort();

    final startDate = dates.first;
    final endDate = dates.last;

    if (startDate.year == endDate.year && startDate.month == endDate.month) {
      return '${startDate.day} - ${endDate.day} ${_getMonthName(startDate.month)} ${startDate.year}';
    } else {
      return '${startDate.day}/${startDate.month}/${startDate.year} - ${endDate.day}/${endDate.month}/${endDate.year}';
    }
  }

  String _getMonthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }

  /// Check if exam has any scheduled subjects
  bool get hasScheduledSubjects => getScheduledSubjects().isNotEmpty;

  /// Get total subjects count
  int get totalSubjects => data.length;

  /// Get scheduled subjects count
  int get scheduledSubjectsCount => getScheduledSubjects().length;
}

class ExamSubjectModel {
  final int subjectId;
  final String subjectName;
  final String startTime;
  final String endTime;
  final String? examDate;
  final String duration;

  ExamSubjectModel({
    required this.subjectId,
    required this.subjectName,
    required this.startTime,
    required this.endTime,
    this.examDate,
    required this.duration,
  });

  factory ExamSubjectModel.fromMap(Map<String, dynamic> map) {
    return ExamSubjectModel(
      subjectId: map['subjectId'] ?? 0,
      subjectName: map['subjectName'] ?? '',
      startTime: map['startTime'] ?? '',
      endTime: map['endTime'] ?? '',
      examDate: map['examDate'],
      duration: map['duration'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'subjectId': subjectId,
      'subjectName': subjectName,
      'startTime': startTime,
      'endTime': endTime,
      'examDate': examDate,
      'duration': duration,
    };
  }

  /// Get formatted exam date
  String? getFormattedExamDate() {
    if (examDate == null) return null;
    try {
      final date = DateTime.parse(examDate!);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return examDate;
    }
  }

  /// Get day of week
  String? getDayOfWeek() {
    if (examDate == null) return null;
    try {
      final date = DateTime.parse(examDate!);
      const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      return days[date.weekday - 1];
    } catch (e) {
      return null;
    }
  }

  /// Get formatted time range
  String getFormattedTimeRange() {
    return '$startTime - $endTime';
  }

  /// Check if exam is scheduled
  bool get isScheduled => examDate != null;

  /// Check if exam is today
  bool get isToday {
    if (examDate == null) return false;
    try {
      final examDate = DateTime.parse(this.examDate!);
      final today = DateTime.now();
      return examDate.year == today.year &&
          examDate.month == today.month &&
          examDate.day == today.day;
    } catch (e) {
      return false;
    }
  }

  /// Check if exam is upcoming
  bool get isUpcoming {
    if (examDate == null) return false;
    try {
      final examDate = DateTime.parse(this.examDate!);
      final today = DateTime.now();
      return examDate.isAfter(today);
    } catch (e) {
      return false;
    }
  }

  /// Get subject color for UI
  String getSubjectColor() {
    switch (subjectName.toLowerCase()) {
      case 'english':
        return '#FF6B6B';
      case 'math':
        return '#4ECDC4';
      case 'history':
        return '#45B7D1';
      case 'geography':
        return '#96CEB4';
      case 'hindi':
        return '#FFEAA7';
      case 'science':
        return '#DDA0DD';
      default:
        return '#A8E6CF';
    }
  }

  /// Get exam status
  String getExamStatus() {
    if (!isScheduled) return 'Not Scheduled';
    if (isToday) return 'Today';
    if (isUpcoming) return 'Upcoming';
    return 'Completed';
  }
}

class ExamDateSheetSummary {
  final int totalExams;
  final int totalSubjects;
  final int scheduledSubjects;
  final int unscheduledSubjects;
  final List<String> examTypes;
  final List<String> subjects;

  ExamDateSheetSummary({
    required this.totalExams,
    required this.totalSubjects,
    required this.scheduledSubjects,
    required this.unscheduledSubjects,
    required this.examTypes,
    required this.subjects,
  });

  factory ExamDateSheetSummary.fromExamList(List<ExamDateSheetModel> examList) {
    final totalSubjects = examList.fold(
      0,
      (sum, exam) => sum + exam.totalSubjects,
    );
    final scheduledSubjects = examList.fold(
      0,
      (sum, exam) => sum + exam.scheduledSubjectsCount,
    );
    final unscheduledSubjects = totalSubjects - scheduledSubjects;

    final examTypes = examList.map((exam) => exam.examType).toSet().toList();
    final subjects = examList
        .expand((exam) => exam.data.map((subject) => subject.subjectName))
        .toSet()
        .toList();

    return ExamDateSheetSummary(
      totalExams: examList.length,
      totalSubjects: totalSubjects,
      scheduledSubjects: scheduledSubjects,
      unscheduledSubjects: unscheduledSubjects,
      examTypes: examTypes,
      subjects: subjects,
    );
  }
}

