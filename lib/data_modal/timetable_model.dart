class TimetableModel {
  final int classTimeTableId;
  final int classId;
  final String className;
  final int sectionId;
  final String sectionName;
  final int streamId;
  final String streamName;
  final List<TimetableEntry> timetableEntries;

  TimetableModel({
    required this.classTimeTableId,
    required this.classId,
    required this.className,
    required this.sectionId,
    required this.sectionName,
    required this.streamId,
    required this.streamName,
    required this.timetableEntries,
  });

  factory TimetableModel.fromJson(Map<String, dynamic> json) {
    return TimetableModel(
      classTimeTableId: json['classTimeTableId'] ?? 0,
      classId: json['classId'] ?? 0,
      className: json['className'] ?? '',
      sectionId: json['sectionId'] ?? 0,
      sectionName: json['sectionName'] ?? '',
      streamId: json['streamId'] ?? 0,
      streamName: json['streamName'] ?? '',
      timetableEntries: (json['timetableEntries'] as List?)
          ?.map((e) => TimetableEntry.fromJson(e))
          .toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'classTimeTableId': classTimeTableId,
      'classId': classId,
      'className': className,
      'sectionId': sectionId,
      'sectionName': sectionName,
      'streamId': streamId,
      'streamName': streamName,
      'timetableEntries': timetableEntries.map((e) => e.toJson()).toList(),
    };
  }
}

class TimetableEntry {
  final int? id;
  final int teacherId;
  final String teacherName;
  final int subjectId;
  final String subjectName;
  final int periodId;
  final String periodName;
  final String startTime;
  final String endTime;
  final String weekDay;

  TimetableEntry({
    this.id,
    required this.teacherId,
    required this.teacherName,
    required this.subjectId,
    required this.subjectName,
    required this.periodId,
    required this.periodName,
    required this.startTime,
    required this.endTime,
    required this.weekDay,
  });

  factory TimetableEntry.fromJson(Map<String, dynamic> json) {
    return TimetableEntry(
      id: json['id'],
      teacherId: json['teacherId'] ?? 0,
      teacherName: json['teacherName'] ?? '',
      subjectId: json['subjectId'] ?? 0,
      subjectName: json['subjectName'] ?? '',
      periodId: json['periodId'] ?? 0,
      periodName: json['periodName'] ?? '',
      startTime: json['startTime'] ?? '',
      endTime: json['endTime'] ?? '',
      weekDay: json['weekDay'] ?? '',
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
    };
  }

  TimetableEntry copyWith({
    int? id,
    int? teacherId,
    String? teacherName,
    int? subjectId,
    String? subjectName,
    int? periodId,
    String? periodName,
    String? startTime,
    String? endTime,
    String? weekDay,
  }) {
    return TimetableEntry(
      id: id ?? this.id,
      teacherId: teacherId ?? this.teacherId,
      teacherName: teacherName ?? this.teacherName,
      subjectId: subjectId ?? this.subjectId,
      subjectName: subjectName ?? this.subjectName,
      periodId: periodId ?? this.periodId,
      periodName: periodName ?? this.periodName,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      weekDay: weekDay ?? this.weekDay,
    );
  }
}

class CachedTimetableEntry {
  final int teacherId;
  final String teacherName;
  final int subjectId;
  final String subjectName;
  final int periodId;
  final String periodName;
  final String startTime;
  final String endTime;
  final String weekDay;

  CachedTimetableEntry({
    required this.teacherId,
    required this.teacherName,
    required this.subjectId,
    required this.subjectName,
    required this.periodId,
    required this.periodName,
    required this.startTime,
    required this.endTime,
    required this.weekDay,
  });

  Map<String, dynamic> toJson() {
    return {
      'teacherId': teacherId,
      'teacherName': teacherName,
      'subjectId': subjectId,
      'subjectName': subjectName,
      'periodId': periodId,
      'periodName': periodName,
      'startTime': startTime,
      'endTime': endTime,
      'weekDay': weekDay,
    };
  }
}


