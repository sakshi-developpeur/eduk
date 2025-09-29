class ExamResultModel {
  final int resultId;
  final String? firstName;
  final int teacherId;
  final int examMasterId;
  final String examType;
  final int studentId;
  final List<int> subjectId;
  final int classId;
  final int sectionId;
  final List<dynamic> marksObtained;
  final List<dynamic> totalMarks;
  final List<String> grade;
  final String resultDate;
  final String className;
  final String sectionName;
  final String? studentName;
  final List<String> subjectName;

  ExamResultModel({
    required this.resultId,
    this.firstName,
    required this.teacherId,
    required this.examMasterId,
    required this.examType,
    required this.studentId,
    required this.subjectId,
    required this.classId,
    required this.sectionId,
    required this.marksObtained,
    required this.totalMarks,
    required this.grade,
    required this.resultDate,
    required this.className,
    required this.sectionName,
    this.studentName,
    required this.subjectName,
  });

  factory ExamResultModel.fromJson(Map<String, dynamic> json) {
    return ExamResultModel(
      resultId: json['resultId'] ?? 0,
      firstName: json['firstName'],
      teacherId: json['teacherId'] ?? 0,
      examMasterId: json['examMasterId'] ?? 0,
      examType: json['examType'] ?? '',
      studentId: json['studentId'] ?? 0,
      subjectId:
          (json['subjectId'] as List<dynamic>?)
              ?.map((id) => id as int)
              .toList() ??
          [],
      classId: json['classId'] ?? 0,
      sectionId: json['sectionId'] ?? 0,
      marksObtained:
          (json['marksObtained'] as List<dynamic>?)
              ?.map((mark) => mark)
              .toList() ??
          [],
      totalMarks:
          (json['totalMarks'] as List<dynamic>?)
              ?.map((mark) => mark)
              .toList() ??
          [],
      grade:
          (json['grade'] as List<dynamic>?)?.map((g) => g as String).toList() ??
          [],
      resultDate: json['resultDate'] ?? '',
      className: json['className'] ?? '',
      sectionName: json['sectionName'] ?? '',
      studentName: json['studentName'],
      subjectName:
          (json['subjectName'] as List<dynamic>?)
              ?.map((name) => name as String)
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'resultId': resultId,
      'firstName': firstName,
      'teacherId': teacherId,
      'examMasterId': examMasterId,
      'examType': examType,
      'studentId': studentId,
      'subjectId': subjectId,
      'classId': classId,
      'sectionId': sectionId,
      'marksObtained': marksObtained,
      'totalMarks': totalMarks,
      'grade': grade,
      'resultDate': resultDate,
      'className': className,
      'sectionName': sectionName,
      'studentName': studentName,
      'subjectName': subjectName,
    };
  }

  /// Get total marks obtained across all subjects
  int getTotalMarksObtained() {
    return marksObtained.fold(
      0,
      (sum, mark) => sum + (mark is int ? mark : (mark as double).round()),
    );
  }

  /// Get total marks possible across all subjects
  int getTotalMarksPossible() {
    return totalMarks.fold(
      0,
      (sum, mark) => sum + (mark is int ? mark : (mark as double).round()),
    );
  }

  /// Get overall percentage
  double getOverallPercentage() {
    final totalObtained = getTotalMarksObtained();
    final totalPossible = getTotalMarksPossible();
    return totalPossible > 0 ? (totalObtained / totalPossible) * 100 : 0.0;
  }

  /// Get overall grade based on percentage
  String getOverallGrade() {
    final percentage = getOverallPercentage();
    if (percentage >= 90) return 'A+';
    if (percentage >= 80) return 'A';
    if (percentage >= 70) return 'B+';
    if (percentage >= 60) return 'B';
    if (percentage >= 50) return 'C';
    if (percentage >= 40) return 'D';
    return 'E';
  }

  /// Get subject results as a list of maps
  List<Map<String, dynamic>> getSubjectResults() {
    List<Map<String, dynamic>> results = [];
    for (int i = 0; i < subjectName.length && i < marksObtained.length; i++) {
      final marksObtainedValue = marksObtained[i] is int
          ? marksObtained[i]
          : (marksObtained[i] as double).round();
      final totalMarksValue = totalMarks[i] is int
          ? totalMarks[i]
          : (totalMarks[i] as double).round();

      results.add({
        'subjectName': subjectName[i],
        'marksObtained': marksObtainedValue,
        'totalMarks': totalMarksValue,
        'grade': grade[i],
        'percentage': totalMarksValue > 0
            ? (marksObtainedValue / totalMarksValue) * 100
            : 0.0,
      });
    }
    return results;
  }
}

class SubjectResult {
  final String subjectName;
  final int marksObtained;
  final int totalMarks;
  final String grade;
  final double percentage;

  SubjectResult({
    required this.subjectName,
    required this.marksObtained,
    required this.totalMarks,
    required this.grade,
    required this.percentage,
  });

  factory SubjectResult.fromMap(Map<String, dynamic> map) {
    final marksObtainedValue = map['marksObtained'];
    final totalMarksValue = map['totalMarks'];

    return SubjectResult(
      subjectName: map['subjectName'] ?? '',
      marksObtained: marksObtainedValue is int
          ? marksObtainedValue
          : (marksObtainedValue as double).round(),
      totalMarks: totalMarksValue is int
          ? totalMarksValue
          : (totalMarksValue as double).round(),
      grade: map['grade'] ?? '',
      percentage: map['percentage'] ?? 0.0,
    );
  }
}

class ExamResultSummary {
  final int totalExams;
  final double averagePercentage;
  final String overallGrade;
  final int totalSubjects;
  final Map<String, int> gradeDistribution;

  ExamResultSummary({
    required this.totalExams,
    required this.averagePercentage,
    required this.overallGrade,
    required this.totalSubjects,
    required this.gradeDistribution,
  });

  factory ExamResultSummary.fromExamResults(List<ExamResultModel> examResults) {
    if (examResults.isEmpty) {
      return ExamResultSummary(
        totalExams: 0,
        averagePercentage: 0.0,
        overallGrade: 'N/A',
        totalSubjects: 0,
        gradeDistribution: {},
      );
    }

    double totalPercentage = 0.0;
    int totalExams = examResults.length;
    int totalSubjects = examResults.first.subjectName.length;
    Map<String, int> gradeDistribution = {};

    for (var result in examResults) {
      totalPercentage += result.getOverallPercentage();

      // Count grade distribution
      for (String grade in result.grade) {
        gradeDistribution[grade] = (gradeDistribution[grade] ?? 0) + 1;
      }
    }

    double averagePercentage = totalPercentage / totalExams;
    String overallGrade = _getGradeFromPercentage(averagePercentage);

    return ExamResultSummary(
      totalExams: totalExams,
      averagePercentage: averagePercentage,
      overallGrade: overallGrade,
      totalSubjects: totalSubjects,
      gradeDistribution: gradeDistribution,
    );
  }

  static String _getGradeFromPercentage(double percentage) {
    if (percentage >= 90) return 'A+';
    if (percentage >= 80) return 'A';
    if (percentage >= 70) return 'B+';
    if (percentage >= 60) return 'B';
    if (percentage >= 50) return 'C';
    if (percentage >= 40) return 'D';
    return 'E';
  }
}
