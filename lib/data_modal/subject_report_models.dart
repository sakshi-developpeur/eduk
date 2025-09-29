import 'package:flutter/material.dart';

class SubjectReportData {
  final int subjectId;
  final String subjectName;
  final int totalMarks;
  final List<StudentMarksData> studentMarks;

  SubjectReportData({
    required this.subjectId,
    required this.subjectName,
    required this.totalMarks,
    required this.studentMarks,
  });

  factory SubjectReportData.fromJson(Map<String, dynamic> json) {
    return SubjectReportData(
      subjectId: json['subjectId'] ?? 0,
      subjectName: json['subjectName'] ?? '',
      totalMarks: json['totalMarks'] ?? 100,
      studentMarks: (json['studentMarks'] as List<dynamic>?)
          ?.map((mark) => StudentMarksData.fromJson(mark))
          .toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subjectId': subjectId,
      'subjectName': subjectName,
      'totalMarks': totalMarks,
      'studentMarks': studentMarks.map((mark) => mark.toJson()).toList(),
    };
  }
}

class StudentMarksData {
  final int studentId;
  final String studentName;
  final String studentCode;
  final int? marksObtained;
  final String? grade;

  StudentMarksData({
    required this.studentId,
    required this.studentName,
    required this.studentCode,
    this.marksObtained,
    this.grade,
  });

  factory StudentMarksData.fromJson(Map<String, dynamic> json) {
    return StudentMarksData(
      studentId: json['studentId'] ?? 0,
      studentName: json['studentName'] ?? '',
      studentCode: json['studentCode'] ?? '',
      marksObtained: json['marksObtained'],
      grade: json['grade'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'studentId': studentId,
      'studentName': studentName,
      'studentCode': studentCode,
      'marksObtained': marksObtained,
      'grade': grade,
    };
  }

  StudentMarksData copyWith({
    int? studentId,
    String? studentName,
    String? studentCode,
    int? marksObtained,
    String? grade,
  }) {
    return StudentMarksData(
      studentId: studentId ?? this.studentId,
      studentName: studentName ?? this.studentName,
      studentCode: studentCode ?? this.studentCode,
      marksObtained: marksObtained ?? this.marksObtained,
      grade: grade ?? this.grade,
    );
  }
}

class SubjectReportSubmitRequest {
  final int teacherId;
  final int examMasterId;
  final String examType;
  final int classId;
  final int sectionId;
  final int subjectId;
  final String subjectName;
  final String resultDate;
  final List<int> studentIds;
  final List<String> studentNames;
  final List<int> marksObtained;
  final List<String> grades;
  final String className;
  final String sectionName;

  SubjectReportSubmitRequest({
    required this.teacherId,
    required this.examMasterId,
    required this.examType,
    required this.classId,
    required this.sectionId,
    required this.subjectId,
    required this.subjectName,
    required this.resultDate,
    required this.studentIds,
    required this.studentNames,
    required this.marksObtained,
    required this.grades,
    required this.className,
    required this.sectionName,
  });

  Map<String, dynamic> toJson() {
    return {
      'teacherId': teacherId,
      'examMasterId': examMasterId,
      'examType': examType,
      'classId': classId,
      'sectionId': sectionId,
      'subjectId': subjectId,
      'subjectName': subjectName,
      'resultDate': resultDate,
      'studentIds': studentIds,
      'studentNames': studentNames,
      'marksObtained': marksObtained,
      'grades': grades,
      'className': className,
      'sectionName': sectionName,
    };
  }
}

class GradeCalculator {
  static String calculateGrade(int marks, int totalMarks) {
    if (marks < 0 || totalMarks <= 0) return '';
    
    final percentage = (marks / totalMarks) * 100;
    
    if (percentage >= 90) return 'A+';
    if (percentage >= 80) return 'A';
    if (percentage >= 70) return 'B+';
    if (percentage >= 60) return 'B';
    if (percentage >= 50) return 'C+';
    if (percentage >= 40) return 'C';
    if (percentage >= 33) return 'D';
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
      case 'D':
        return Colors.red;
      case 'F':
        return Colors.red.shade800;
      default:
        return Colors.grey;
    }
  }
}
