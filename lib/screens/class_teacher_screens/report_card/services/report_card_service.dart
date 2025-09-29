import 'package:get/get.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../data_modal/report_card_models.dart';
import '../../../../data_modal/student_registration_models.dart';

class ReportCardService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  // Get all classes
  Future<List<ClassModel>> getAllClasses() async {
    try {
      print('Calling API: classmaster/getAllClass');
      final response = await _apiRepository.getApi(EndPoints.getAllClasses);
      
      print('Classes API Response Status: ${response.statusCode}');
      print('Classes API Response Data: ${response.body}');
      
      if (response.body is Map) {
        final data = response.body['data'] as List<dynamic>;
        final classes = data.map((json) => ClassModel.fromJson(json)).toList();
        print('Parsed classes: ${classes.length}');
        return classes;
      } else {
        throw Exception('Invalid response format');
      }
    } catch (e) {
      print('Error in getAllClasses: $e');
      throw Exception('Error loading classes: $e');
    }
  }

  // Get sections by class ID
  Future<List<SectionModel>> getSectionsByClassId(int classId) async {
    int maxRetries = 1;
    int timeout = 10; // 10 seconds timeout
    
    for (int attempt = 1; attempt <= maxRetries; attempt++) {
      try {
        print('Calling API: sectionmaster/getSectionByClassId with classId: $classId (attempt $attempt)');
        final response = await _apiRepository.getApi(
          EndPoints.getSectionsByClassId,
          query: {'classId': classId.toString()},
        ).timeout(Duration(seconds: timeout));
        
        print('Sections API Response Status: ${response.statusCode}');
        print('Sections API Response Data: ${response.body}');
        
        if (response.body is Map) {
          final data = response.body['data'] as List<dynamic>;
          final sections = data.map((json) => SectionModel.fromJson(json)).toList();
          print('Successfully parsed ${sections.length} sections');
          return sections;
        } else if (response.body is List) {
          // Handle direct list response
          final data = response.body as List<dynamic>;
          final sections = data.map((json) => SectionModel.fromJson(json)).toList();
          print('Successfully parsed ${sections.length} sections from direct list');
          return sections;
        } else {
          print('Unexpected response format: ${response.body.runtimeType}');
          throw Exception('Unexpected response format');
        }
      } catch (e) {
        print('Error in getSectionsByClassId (attempt $attempt): $e');
        if (attempt == maxRetries) {
          throw Exception('Error loading sections after $maxRetries attempts: $e');
        }
        // Wait before retry
        await Future.delayed(Duration(seconds: 1));
      }
    }
    throw Exception('Failed to load sections');
  }

  // Get all subjects for a class
  Future<List<SubjectModel>> getAllSubjects(int classId) async {
    int maxRetries = 1;
    int timeout = 10; // 10 seconds timeout
    
    for (int attempt = 1; attempt <= maxRetries; attempt++) {
      try {
        print('Calling API: classSubject/class-subjects/$classId (attempt $attempt)');
        final response = await _apiRepository.getApi(
          '${EndPoints.getAllSubject}$classId',
        ).timeout(Duration(seconds: timeout));
        
        print('Subjects API Response Body: ${response.body}');
        print('Subjects API Response Body Type: ${response.body.runtimeType}');
        
        if (response.body is List) {
          // Handle direct list response
          final data = response.body as List<dynamic>;
          print('Subjects API returned direct list with ${data.length} items');
          
          final subjects = <SubjectModel>[];
          for (var item in data) {
            print('Processing subject item: $item');
            if (item is Map<String, dynamic>) {
              final subjectIds = item['subjectId'] as List<dynamic>?;
              final subjectNames = item['subjectName'] as List<dynamic>?;
              
              if (subjectIds != null && subjectNames != null) {
                print('Found ${subjectIds.length} subject IDs and ${subjectNames.length} subject names');
                
                for (int i = 0; i < subjectIds.length && i < subjectNames.length; i++) {
                  try {
                    final subject = SubjectModel(
                      subjectId: subjectIds[i] as int,
                      subjectName: subjectNames[i] as String,
                      totalMarks: 100, // Default total marks
                    );
                    subjects.add(subject);
                    print('Added subject: ${subject.subjectName} (ID: ${subject.subjectId})');
                  } catch (e) {
                    print('Error parsing subject $i: $e');
                  }
                }
              }
            }
          }
          
          print('Successfully parsed ${subjects.length} subjects');
          return subjects;
        } else {
          throw Exception('Unexpected response format: ${response.body.runtimeType}');
        }
      } catch (e) {
        print('Error in getAllSubjects (attempt $attempt): $e');
        if (attempt == maxRetries) {
          throw Exception('Error loading subjects after $maxRetries attempts: $e');
        }
        // Wait before retry
        await Future.delayed(Duration(seconds: 1));
      }
    }
    throw Exception('Failed to load subjects');
  }

  // Get all exam types
  Future<List<ExamTypeModel>> getAllExamTypes() async {
    try {
      print('Calling API: examMaster/getAllExam');
      final response = await _apiRepository.getApi(EndPoints.getAllExamsTypes);
      
      print('Exam types API Response Status: ${response.statusCode}');
      print('Exam types API Response Data: ${response.body}');
      
      if (response.body is Map) {
        final data = response.body['data'] as List<dynamic>;
        final examTypes = data.map((json) => ExamTypeModel.fromJson(json)).toList();
        print('Successfully parsed ${examTypes.length} exam types');
        return examTypes;
      } else {
        throw Exception('Invalid response format');
      }
    } catch (e) {
      print('Error in getAllExamTypes: $e');
      throw Exception('Error loading exam types: $e');
    }
  }

  // Get students by class and section
  Future<List<StudentModel>> getStudentsByClassAndSection(int classId, int sectionId) async {
    try {
      print('Calling API: student/getStudentByClassAndSectionId with classId: $classId, sectionId: $sectionId');
      final response = await _apiRepository.getApi(
        EndPoints.getStudentsByClassAndSection,
        query: {
          'classId': classId.toString(),
          'sectionId': sectionId.toString(),
        },
      );
      
      print('Students API Response Status: ${response.statusCode}');
      print('Students API Response Data: ${response.body}');
      
      if (response.body is Map) {
        final data = response.body['data'] as List<dynamic>;
        final students = data.map((json) => StudentModel.fromJson(json)).toList();
        print('Successfully parsed ${students.length} students');
        return students;
      } else {
        throw Exception('Invalid response format');
      }
    } catch (e) {
      print('Error in getStudentsByClassAndSection: $e');
      throw Exception('Error loading students: $e');
    }
  }

  // Get existing marks for a student and exam
  Future<List<Map<String, dynamic>>?> getExistingMarks(int examMasterId, int studentId) async {
    try {
      print('Calling API: examMarks/getByExamAndStudent with examMasterId: $examMasterId, studentId: $studentId');
      final response = await _apiRepository.getApi(
        EndPoints.getExistingMarks,
        query: {
          'examMasterId': examMasterId.toString(),
          'studentId': studentId.toString(),
        },
      );
      
      print('Existing marks API Response: ${response.body}');
      
      if (response.body is List) {
        final existingMarks = response.body as List<dynamic>;
        print('Existing marks API returned list with ${existingMarks.length} items');
        
        if (existingMarks.isEmpty) {
          print('No existing marks found');
          return null;
        }
        
        print('Found ${existingMarks.length} existing marks');
        return existingMarks.map((mark) => Map<String, dynamic>.from(mark)).toList();
      } else if (response.body is Map) {
        final data = response.body['data'] as List<dynamic>?;
        if (data != null && data.isNotEmpty) {
          print('Found ${data.length} existing marks in wrapped response');
          return data.map((mark) => Map<String, dynamic>.from(mark)).toList();
        }
        print('No existing marks found in wrapped response');
        return null;
      }
      
      print('No existing marks found');
      return null;
    } catch (e) {
      print('Error in getExistingMarks: $e');
      return null; // Don't throw exception, just return null to allow form initialization
    }
  }

  // Submit report card
  Future<bool> submitReportCard(ReportCardSubmitRequest request) async {
    try {
      print('Submitting report card: ${request.toJson()}');
      print('Request details:');
      print('  Teacher ID: ${request.teacherId}');
      print('  Exam Master ID: ${request.examMasterId}');
      print('  Exam Type: ${request.examType}');
      print('  Student ID: ${request.studentId}');
      print('  Class ID: ${request.classId}');
      print('  Section ID: ${request.sectionId}');
      print('  Subject IDs: ${request.subjectIds}');
      print('  Marks Obtained: ${request.marksObtained}');
      print('  Total Marks: ${request.totalMarks}');
      print('  Grades: ${request.grades}');
      print('  Result Date: ${request.resultDate}');
      
      final response = await _apiRepository.postApi(
        EndPoints.submitReportCard,
        request.toJson(),
      );
      
      print('Submit report card response: ${response.body}');
      print('Response status code: ${response.statusCode}');
      print('Response body type: ${response.body.runtimeType}');
      print('Response body keys: ${response.body is Map ? (response.body as Map).keys.toList() : 'Not a map'}');
      print('Response status: ${response.body is Map ? response.body['status'] : 'Not available'}');
      print('Response message: ${response.body is Map ? response.body['message'] : 'Not available'}');
      
      if (response.body is Map) {
        if (response.body.containsKey('resultId')) {
          print('Report card submitted successfully! Result ID: ${response.body['resultId']}');
          return true;
        } else if (response.body['status'] == 200 || response.body['status'] == 'success') {
          print('Report card submitted successfully!');
          return true;
        } else if (response.body.containsKey('error') || response.body.containsKey('message')) {
          final errorMessage = response.body['message'] ?? response.body['error'] ?? 'Unknown error';
          throw Exception('Failed to submit report card: $errorMessage');
        } else {
          print('Report card submitted successfully! (No explicit status field)');
          return true;
        }
      } else {
        throw Exception('Unexpected response format: ${response.body}');
      }
    } catch (e) {
      print('Error in submitReportCard: $e');
      throw Exception('Error submitting report card: $e');
    }
  }
}
