class SubjectModel {
  final int subjectId;
  final String subjectName;
  final bool isActive;

  SubjectModel({
    required this.subjectId,
    required this.subjectName,
    required this.isActive,
  });

  factory SubjectModel.fromJson(Map<String, dynamic> json) {
    return SubjectModel(
      subjectId: json['subjectId'] ?? 0,
      subjectName: json['subjectName'] ?? '',
      isActive: json['isActive'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subjectId': subjectId,
      'subjectName': subjectName,
      'isActive': isActive,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SubjectModel &&
        other.subjectId == subjectId &&
        other.subjectName == subjectName &&
        other.isActive == isActive;
  }

  @override
  int get hashCode {
    return subjectId.hashCode ^
        subjectName.hashCode ^
        isActive.hashCode;
  }
}



