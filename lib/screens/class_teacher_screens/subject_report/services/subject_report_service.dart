import 'package:get/get.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../data_modal/subject_report_models.dart';
import '../../../../data_modal/student_registration_models.dart';
import '../../../../data_modal/report_card_models.dart';

class SubjectReportService {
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

  // Save subject marks for all students
  Future<bool> saveSubjectMarks(SubjectReportSubmitRequest request) async {
    try {
      print('Saving subject marks: ${request.toJson()}');
      print('Request details:');
      print('  Teacher ID: ${request.teacherId}');
      print('  Exam Master ID: ${request.examMasterId}');
      print('  Exam Type: ${request.examType}');
      print('  Class ID: ${request.classId}');
      print('  Section ID: ${request.sectionId}');
      print('  Subject ID: ${request.subjectId}');
      print('  Subject Name: ${request.subjectName}');
      print('  Student IDs: ${request.studentIds}');
      print('  Marks Obtained: ${request.marksObtained}');
      print('  Grades: ${request.grades}');
      print('  Result Date: ${request.resultDate}');
      
      // Use the correct format for examMarks/save endpoint
      // Based on the API documentation you provided
      final requestBody = {
        'classId': request.classId,
        'className': request.className,
        'sectionId': request.sectionId,
        'sectionName': request.sectionName,
        'streamId': 0,
        'streamName': '',
        'teacherId': request.teacherId,
        'teacherName': '', // We can get this from user data if needed
        'examMasterId': request.examMasterId,
        'examType': request.examType,
        'subjectId': request.subjectId,
        'subjectName': request.subjectName,
        'studentMarksList': List.generate(request.studentIds.length, (index) => {
          'studentId': request.studentIds[index],
          'studentName': request.studentNames[index],
          'obtainedMarks': request.marksObtained[index].toDouble(),
        }),
      };
      
      print('Sending request to examMarks/save with body: $requestBody');
      
      final response = await _apiRepository.postApi(
        EndPoints.saveSubjectMarks,
        requestBody,
      );
      
      print('Save subject marks response: ${response.body}');
      print('Response status code: ${response.statusCode}');
      print('Response body type: ${response.body.runtimeType}');
      
      if (response.body is Map) {
        if (response.body.containsKey('resultId') || 
            response.body['status'] == 200 || 
            response.body['status'] == 'success') {
          print('Subject marks saved successfully!');
          return true;
        } else if (response.body.containsKey('error') || response.body.containsKey('message')) {
          final errorMessage = response.body['message'] ?? response.body['error'] ?? 'Unknown error';
          throw Exception('Failed to save subject marks: $errorMessage');
        } else {
          print('Subject marks saved successfully! (No explicit status field)');
          return true;
        }
      } else {
        throw Exception('Unexpected response format: ${response.body}');
      }
    } catch (e) {
      print('Error in saveSubjectMarks: $e');
      throw Exception('Error saving subject marks: $e');
    }
  }
}
