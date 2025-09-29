class TeacherTimetableEntry {
  final int id;
  final int teacherId;
  final String teacherName;
  final int subjectId;
  final String subjectName;
  final int? periodId;
  final String? periodName;
  final String? startTime;
  final String? endTime;
  final String weekDay;
  final int classId;
  final int sectionId;
  final int streamId;
  final String className;
  final String sectionName;
  final String? streamName;

  TeacherTimetableEntry({
    required this.id,
    required this.teacherId,
    required this.teacherName,
    required this.subjectId,
    required this.subjectName,
    this.periodId,
    this.periodName,
    this.startTime,
    this.endTime,
    required this.weekDay,
    required this.classId,
    required this.sectionId,
    required this.streamId,
    required this.className,
    required this.sectionName,
    this.streamName,
  });

  factory TeacherTimetableEntry.fromJson(Map<String, dynamic> json) {
    return TeacherTimetableEntry(
      id: json['id'] ?? 0,
      teacherId: json['teacherId'] ?? 0,
      teacherName: json['teacherName'] ?? '',
      subjectId: json['subjectId'] ?? 0,
      subjectName: json['subjectName'] ?? '',
      periodId: json['periodId'],
      periodName: json['periodName'],
      startTime: json['startTime'],
      endTime: json['endTime'],
      weekDay: json['weekDay'] ?? '',
      classId: json['classId'] ?? 0,
      sectionId: json['sectionId'] ?? 0,
      streamId: json['streamId'] ?? 0,
      className: json['className'] ?? '',
      sectionName: json['sectionName'] ?? '',
      streamName: json['streamName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'teacherId': teacherId,
      'teacherName': teacherName,
      'subjectId': subjectId,
      'subjectName': subjectName,
      'periodId': periodId,
      'periodName': periodName,
      'startTime': startTime,
      'endTime': endTime,
      'weekDay': weekDay,
      'classId': classId,
      'sectionId': sectionId,
      'streamId': streamId,
      'className': className,
      'sectionName': sectionName,
      'streamName': streamName,
    };
  }

  String get timeRange {
    if (startTime != null && endTime != null) {
      return '$startTime - $endTime';
    }
    return 'No Time Specified';
  }

  String get classSection {
    return '$className - $sectionName';
  }

  String get periodInfo {
    return periodName ?? 'No Period';
  }

  bool get hasValidTime {
    return startTime != null &&
        endTime != null &&
        startTime!.isNotEmpty &&
        endTime!.isNotEmpty;
  }

  bool get isCurrentPeriod {
    if (!hasValidTime) return false;

    final now = DateTime.now();
    final currentTime =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    // Simple time comparison (you might want to make this more robust)
    return currentTime.compareTo(startTime!) >= 0 &&
        currentTime.compareTo(endTime!) <= 0;
  }
}

class TeacherTimetableWeek {
  final Map<String, List<TeacherTimetableEntry>> weeklySchedule;

  TeacherTimetableWeek({required this.weeklySchedule});

  factory TeacherTimetableWeek.fromJson(Map<String, dynamic> json) {
    final Map<String, List<TeacherTimetableEntry>> schedule = {};

    json.forEach((day, entries) {
      if (entries is List) {
        schedule[day] = entries
            .map((entry) => TeacherTimetableEntry.fromJson(entry))
            .toList();
      }
    });

    return TeacherTimetableWeek(weeklySchedule: schedule);
  }

  List<String> get daysWithSchedule => weeklySchedule.keys.toList();

  List<TeacherTimetableEntry> getEntriesForDay(String day) {
    return weeklySchedule[day] ?? [];
  }

  int get totalClassesToday {
    final today = _getCurrentDayName();
    return getEntriesForDay(today).length;
  }

  List<TeacherTimetableEntry> get todaySchedule {
    final today = _getCurrentDayName();
    return getEntriesForDay(today);
  }

  String _getCurrentDayName() {
    final weekday = DateTime.now().weekday;
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return days[weekday - 1];
  }

  Map<String, int> get weeklyStats {
    final stats = <String, int>{};
    int totalClasses = 0;
    final subjects = <String>{};
    final classes = <String>{};

    weeklySchedule.values.forEach((dayEntries) {
      totalClasses += dayEntries.length;
      for (final entry in dayEntries) {
        subjects.add(entry.subjectName);
        classes.add(entry.classSection);
      }
    });

    stats['totalClasses'] = totalClasses;
    stats['uniqueSubjects'] = subjects.length;
    stats['uniqueClasses'] = classes.length;
    stats['workingDays'] = weeklySchedule.keys.length;

    return stats;
  }
}
