class ExamModel {
  final int examMasterId;
  final String examType;

  ExamModel({
    required this.examMasterId,
    required this.examType,
  });

  factory ExamModel.fromJson(Map<String, dynamic> json) {
    return ExamModel(
      examMasterId: json['examMasterId'],
      examType: json['examType'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'examMasterId': examMasterId,
      'examType': examType,
    };
  }
}


