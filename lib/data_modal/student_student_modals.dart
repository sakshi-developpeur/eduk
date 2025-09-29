class HomeworkModel {
  final int homeworkId;
  final String? homeworkTitle;
  final String? homeworkDescription;
  final String? classworkTitle;
  final String? classworkDescription;
  final String instructions;
  final String resources;
  final String homeworkDate;
  final int classId;
  final int sectionId;
  final int subjectId;
  final int streamId;
  final int? teacherId;
  final String? streamName;
  final String? sectionName;
  final String subjectName;
  final String className;

  HomeworkModel({
    required this.homeworkId,
    this.homeworkTitle,
    this.homeworkDescription,
    this.classworkTitle,
    this.classworkDescription,
    required this.instructions,
    required this.resources,
    required this.homeworkDate,
    required this.classId,
    required this.sectionId,
    required this.subjectId,
    required this.streamId,
    this.teacherId,
    this.streamName,
    this.sectionName,
    required this.subjectName,
    required this.className,
  });

  factory HomeworkModel.fromMap(Map<String, dynamic> map) {
    return HomeworkModel(
      homeworkId: map['homeworkId'] ?? 0,
      homeworkTitle: map['homeworkTitle'],
      homeworkDescription: map['homeworkDescription'],
      classworkTitle: map['classworkTitle'],
      classworkDescription: map['classworkDescription'],
      instructions: map['instructions'] ?? '',
      resources: map['resources'] ?? '',
      homeworkDate: map['homeworkDate'] ?? '',
      classId: map['classId'] ?? 0,
      sectionId: map['sectionId'] ?? 0,
      subjectId: map['subjectId'] ?? 0,
      streamId: map['streamId'] ?? 0,
      teacherId: map['teacherId'],
      streamName: map['streamName'],
      sectionName: map['sectionName'],
      subjectName: map['subjectName'] ?? '',
      className: map['className'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'homeworkId': homeworkId,
      'homeworkTitle': homeworkTitle,
      'homeworkDescription': homeworkDescription,
      'classworkTitle': classworkTitle,
      'classworkDescription': classworkDescription,
      'instructions': instructions,
      'resources': resources,
      'homeworkDate': homeworkDate,
      'classId': classId,
      'sectionId': sectionId,
      'subjectId': subjectId,
      'streamId': streamId,
      'teacherId': teacherId,
      'streamName': streamName,
      'sectionName': sectionName,
      'subjectName': subjectName,
      'className': className,
    };
  }

  /// Get formatted homework date
  String getFormattedDate() {
    try {
      final date = DateTime.parse(homeworkDate);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return homeworkDate;
    }
  }

  /// Get day of week
  String getDayOfWeek() {
    try {
      final date = DateTime.parse(homeworkDate);
      const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      return days[date.weekday - 1];
    } catch (e) {
      return '';
    }
  }

  /// Check if homework is due today
  bool get isDueToday {
    try {
      final homeworkDate = DateTime.parse(this.homeworkDate);
      final today = DateTime.now();
      return homeworkDate.year == today.year &&
          homeworkDate.month == today.month &&
          homeworkDate.day == today.day;
    } catch (e) {
      return false;
    }
  }

  /// Check if homework is overdue
  bool get isOverdue {
    try {
      final homeworkDate = DateTime.parse(this.homeworkDate);
      final today = DateTime.now();
      return homeworkDate.isBefore(today);
    } catch (e) {
      return false;
    }
  }

  /// Get homework priority based on due date
  String get priority {
    if (isOverdue) return 'Overdue';
    if (isDueToday) return 'Due Today';

    try {
      final homeworkDate = DateTime.parse(this.homeworkDate);
      final today = DateTime.now();
      final difference = homeworkDate.difference(today).inDays;

      if (difference <= 1) return 'Due Tomorrow';
      if (difference <= 3) return 'Due Soon';
      return 'Upcoming';
    } catch (e) {
      return 'Upcoming';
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

  /// Check if homework has meaningful content
  bool get hasContent {
    return (homeworkTitle?.isNotEmpty == true) ||
        (homeworkDescription?.isNotEmpty == true) ||
        (classworkTitle?.isNotEmpty == true) ||
        (classworkDescription?.isNotEmpty == true) ||
        instructions.isNotEmpty ||
        resources.isNotEmpty;
  }

  /// Get display title (homework or classwork)
  String getDisplayTitle() {
    if (homeworkTitle?.isNotEmpty == true) {
      return homeworkTitle!;
    } else if (classworkTitle?.isNotEmpty == true) {
      return classworkTitle!;
    } else {
      return '$subjectName Assignment';
    }
  }

  /// Get display description (homework or classwork)
  String getDisplayDescription() {
    if (homeworkDescription?.isNotEmpty == true) {
      return homeworkDescription!;
    } else if (classworkDescription?.isNotEmpty == true) {
      return classworkDescription!;
    } else if (instructions.isNotEmpty) {
      return instructions;
    } else {
      return 'Complete the assigned work for $subjectName';
    }
  }
}

class HomeworkSummary {
  final int totalHomework;
  final int dueToday;
  final int overdue;
  final int upcoming;
  final List<String> subjects;

  HomeworkSummary({
    required this.totalHomework,
    required this.dueToday,
    required this.overdue,
    required this.upcoming,
    required this.subjects,
  });

  factory HomeworkSummary.fromHomeworkList(List<HomeworkModel> homeworkList) {
    final dueToday = homeworkList.where((h) => h.isDueToday).length;
    final overdue = homeworkList.where((h) => h.isOverdue).length;
    final upcoming = homeworkList
        .where((h) => !h.isDueToday && !h.isOverdue)
        .length;
    final subjects = homeworkList.map((h) => h.subjectName).toSet().toList();

    return HomeworkSummary(
      totalHomework: homeworkList.length,
      dueToday: dueToday,
      overdue: overdue,
      upcoming: upcoming,
      subjects: subjects,
    );
  }
}
