import 'package:get/get.dart';

class ExamType {
  final int examMasterId;
  final String examType;
  ExamType({required this.examMasterId, required this.examType});

  factory ExamType.fromMap(Map<String, dynamic> map) {
    return ExamType(
      examMasterId: map['examMasterId'] ?? 0,
      examType: map['examType'] ?? '',
    );
  }
}

class SubjectOption {
  final int id;
  final String name;
  const SubjectOption({required this.id, required this.name});
}

class SubjectRow {
  final int subjectId;
  final String subjectName;
  // user inputs
  String examDate;
  String startTime;
  String endTime;
  String duration;

  SubjectRow({
    required this.subjectId,
    required this.subjectName,
    this.duration = '',
    this.endTime = '',
    this.examDate = '',
    this.startTime = '',
  });

  // convert to API json
  Map<String, dynamic> toJson() => {
    "subjectId": subjectId,
    "subjectName": subjectName,
    "startTime": startTime,
    "endTime": endTime,
    "examDate": examDate,
    "duration": duration,
  };

  // Create a copy method for updates
  SubjectRow copyWith({
    int? subjectId,
    String? subjectName,
    String? examDate,
    String? startTime,
    String? endTime,
    String? duration,
  }) {
    return SubjectRow(
      subjectId: subjectId ?? this.subjectId,
      subjectName: subjectName ?? this.subjectName,
      examDate: examDate ?? this.examDate,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      duration: duration ?? this.duration,
    );
  }
}
