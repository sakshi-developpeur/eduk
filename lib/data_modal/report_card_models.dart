import 'package:flutter/material.dart';

class SubjectModel {
  final int subjectId;
  final String subjectName;
  final int totalMarks;
  final int? marksObtained;
  final String? grade;

  SubjectModel({
    required this.subjectId,
    required this.subjectName,
    required this.totalMarks,
    this.marksObtained,
    this.grade,
  });

  factory SubjectModel.fromJson(Map<String, dynamic> json) {
    return SubjectModel(
      subjectId: json['subjectId'] ?? 0,
      subjectName: json['subjectName'] ?? '',
      totalMarks: json['totalMarks'] ?? 100,
      marksObtained: json['marksObtained'],
      grade: json['grade'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subjectId': subjectId,
      'subjectName': subjectName,
      'totalMarks': totalMarks,
      'marksObtained': marksObtained,
      'grade': grade,
    };
  }

  SubjectModel copyWith({
    int? subjectId,
    String? subjectName,
    int? totalMarks,
    int? marksObtained,
    String? grade,
  }) {
    return SubjectModel(
      subjectId: subjectId ?? this.subjectId,
      subjectName: subjectName ?? this.subjectName,
      totalMarks: totalMarks ?? this.totalMarks,
      marksObtained: marksObtained ?? this.marksObtained,
      grade: grade ?? this.grade,
    );
  }
}

class ExamTypeModel {
  final int examMasterId;
  final String examType;

  ExamTypeModel({
    required this.examMasterId,
    required this.examType,
  });

  factory ExamTypeModel.fromJson(Map<String, dynamic> json) {
    return ExamTypeModel(
      examMasterId: json['examMasterId'] ?? 0,
      examType: json['examType'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'examMasterId': examMasterId,
      'examType': examType,
    };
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

class StudentModel {
  final int studentId;
  final String studentCode;
  final String firstName;
  final String lastName;
  final int classId;
  final int sectionId;
  final String? className;
  final String? sectionName;
  final int rollNo;
  final bool isActive;

  StudentModel({
    required this.studentId,
    required this.studentCode,
    required this.firstName,
    required this.lastName,
    required this.classId,
    required this.sectionId,
    this.className,
    this.sectionName,
    required this.rollNo,
    required this.isActive,
  });

  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      studentId: json['studentId'] ?? 0,
      studentCode: json['studentCode'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      classId: json['classId'] ?? 0,
      sectionId: json['sectionId'] ?? 0,
      className: json['className'],
      sectionName: json['sectionName'],
      rollNo: json['rollNo'] ?? 0,
      isActive: json['isActive'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'studentId': studentId,
      'studentCode': studentCode,
      'firstName': firstName,
      'lastName': lastName,
      'classId': classId,
      'sectionId': sectionId,
      'className': className,
      'sectionName': sectionName,
      'rollNo': rollNo,
      'isActive': isActive,
    };
  }

  String get fullName => '$firstName $lastName';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StudentModel &&
        other.studentId == studentId &&
        other.studentCode == studentCode &&
        other.firstName == firstName &&
        other.lastName == lastName;
  }

  @override
  int get hashCode => studentId.hashCode ^ studentCode.hashCode ^ firstName.hashCode ^ lastName.hashCode;
}

class ReportCardData {
  final int examMasterId;
  final int studentId;
  final String resultDate;
  final List<SubjectModel> subjects;

  ReportCardData({
    required this.examMasterId,
    required this.studentId,
    required this.resultDate,
    required this.subjects,
  });

  factory ReportCardData.fromJson(Map<String, dynamic> json) {
    return ReportCardData(
      examMasterId: json['examMasterId'] ?? 0,
      studentId: json['studentId'] ?? 0,
      resultDate: json['resultDate'] ?? '',
      subjects: (json['subjects'] as List<dynamic>?)
          ?.map((s) => SubjectModel.fromJson(s))
          .toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'examMasterId': examMasterId,
      'studentId': studentId,
      'resultDate': resultDate,
      'subjects': subjects.map((s) => s.toJson()).toList(),
    };
  }

  bool get isComplete {
    return subjects.every((subject) => subject.marksObtained != null);
  }
}

class ReportCardSubmitRequest {
  final int? resultId;
  final String? firstName;
  final int teacherId;
  final int examMasterId;
  final String examType;
  final int studentId;
  final List<int> subjectIds;
  final int classId;
  final int sectionId;
  final List<double> marksObtained;
  final List<double> totalMarks;
  final List<String> grades;
  final String resultDate;
  final String? className;
  final String? sectionName;
  final String? studentName;
  final List<String>? subjectNames;

  ReportCardSubmitRequest({
    this.resultId,
    this.firstName,
    required this.teacherId,
    required this.examMasterId,
    required this.examType,
    required this.studentId,
    required this.subjectIds,
    required this.classId,
    required this.sectionId,
    required this.marksObtained,
    required this.totalMarks,
    required this.grades,
    required this.resultDate,
    this.className,
    this.sectionName,
    this.studentName,
    this.subjectNames,
  });

  Map<String, dynamic> toJson() {
    return {
      'resultId': resultId,
      'firstName': firstName,
      'teacherId': teacherId,
      'examMasterId': examMasterId,
      'examType': examType,
      'studentId': studentId,
      'subjectId': subjectIds,
      'classId': classId,
      'sectionId': sectionId,
      'marksObtained': marksObtained,
      'totalMarks': totalMarks,
      'grade': grades,
      'resultDate': resultDate,
      'className': className,
      'sectionName': sectionName,
      'studentName': studentName,
      'subjectName': subjectNames,
    };
  }
}

// Utility class for grade calculation
class GradeCalculator {
  static String calculateGrade(int marksObtained, int totalMarks) {
    if (totalMarks == 0) return 'N/A';

    final percentage = (marksObtained / totalMarks) * 100;

    if (percentage >= 95) return 'A+';
    if (percentage >= 90) return 'A';
    if (percentage >= 85) return 'B+';
    if (percentage >= 80) return 'B';
    if (percentage >= 75) return 'C+';
    if (percentage >= 70) return 'C';
    if (percentage >= 65) return 'D+';
    if (percentage >= 60) return 'D';
    if (percentage >= 50) return 'E';
    return 'F';
  }

  static Color getGradeColor(String grade) {
    switch (grade) {
      case 'A+':
      case 'A':
        return Colors.green;
      case 'B+':
      case 'B':
        return Colors.blue;
      case 'C+':
      case 'C':
        return Colors.orange;
      case 'D+':
      case 'D':
        return Colors.red;
      case 'E':
        return Colors.purple;
      case 'F':
        return Colors.red.shade800;
      default:
        return Colors.grey;
    }
  }
}
