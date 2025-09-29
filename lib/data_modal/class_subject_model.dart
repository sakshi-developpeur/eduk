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
      classSubjectId: json['classSubjectId'],
      classId: json['classId'],
      streamId: json['streamId'],
      subjectId: List<int>.from(json['subjectId'] ?? []),
      className: json['className'] ?? 'N/A',
      streamName: json['streamName'] ?? 'N/A',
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
}


