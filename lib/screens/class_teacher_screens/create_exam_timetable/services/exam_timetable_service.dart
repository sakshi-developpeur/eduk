import 'package:get/get.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../data_modal/exam_timetable_models.dart';
import '../../../../app_manager/user_data.dart';

class ExamTimetableService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get class subjects by class ID
  Future<List<ClassSubjectModel>> getClassSubjects(int classId) async {
    try {
      print('Fetching subjects for class ID: $classId');
      final response = await _apiRepository.getApi(
        '${EndPoints.getAllSubject}$classId',
      );

      print('Class subjects API Response Status: ${response.statusCode}');
      print('Class subjects API Response Data: ${response.body}');

      if (response.statusCode == 200 && response.body != null) {
        if (response.body is List) {
          final List<dynamic> data = response.body;
          final subjects = data
              .map((json) => ClassSubjectModel.fromJson(json))
              .toList();
          print('Successfully parsed ${subjects.length} class subjects');
          return subjects;
        } else {
          throw Exception(
            'Unexpected response format: ${response.body.runtimeType}',
          );
        }
      } else {
        throw Exception(
          'Failed to load class subjects: Status ${response.statusCode}',
        );
      }
    } catch (e) {
      print('Error getting class subjects: $e');
      rethrow;
    }
  }

  /// Get all exam types
  Future<List<ExamTypeModel>> getAllExamTypes() async {
    try {
      print('Fetching all exam types');
      final response = await _apiRepository.getApi(EndPoints.getAllExamsTypes);

      print('Exam types API Response Status: ${response.statusCode}');
      print('Exam types API Response Data: ${response.body}');

      if (response.statusCode == 200 && response.body != null) {
        if (response.body is Map && response.body['data'] != null) {
          final List<dynamic> data = response.body['data'];
          final examTypes = data
              .map((json) => ExamTypeModel.fromJson(json))
              .toList();
          print('Successfully parsed ${examTypes.length} exam types');
          return examTypes;
        } else {
          throw Exception(
            'Unexpected response format: ${response.body.runtimeType}',
          );
        }
      } else {
        throw Exception(
          'Failed to load exam types: Status ${response.statusCode}',
        );
      }
    } catch (e) {
      print('Error getting exam types: $e');
      rethrow;
    }
  }

  /// Create exam timetable
  Future<bool> createExamTimetable(CreateExamTimetableRequest request) async {
    try {
      print('Creating exam timetable');
      print('Request payload: ${request.toJson()}');

      final response = await _apiRepository.postApi(
        EndPoints.createExam,
        request.toJson(),
      );

      print('Create exam API Response Status: ${response.statusCode}');
      print('Create exam API Response Data: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        print('Exam timetable created successfully');
        return true;
      } else {
        throw Exception(
          'Failed to create exam timetable: Status ${response.statusCode}',
        );
      }
    } catch (e) {
      print('Error creating exam timetable: $e');
      rethrow;
    }
  }

  /// Get teacher information from user data
  Map<String, dynamic> getTeacherInfo() {
    try {
      final teacherData = UserData().getTeacherProfileData;
      return {
        'teacherId': teacherData.teacherId ?? 0,
        'firstName': teacherData.firstName ?? '',
        'classId': teacherData.classId ?? 0,
        'sectionId': teacherData.sectionId ?? 0,
        'className': teacherData.className ?? '',
        'sectionName': teacherData.sectionName ?? '',
      };
    } catch (e) {
      print('Error getting teacher info: $e');
      // Return default values if teacher data is not available
      return {
        'teacherId': 0,
        'firstName': 'Teacher',
        'classId': 0,
        'sectionId': 0,
        'className': '',
        'sectionName': '',
      };
    }
  }

  /// Validate exam timetable data before submission
  Map<String, dynamic> validateExamTimetable(
    CreateExamTimetableRequest request,
  ) {
    final errors = request.getValidationErrors();

    return {
      'isValid': errors.isEmpty,
      'errors': errors,
      'isComplete': request.isComplete,
      'hasValidDates': request.hasValidDates,
      'hasValidTimeRanges': request.hasValidTimeRanges,
    };
  }

  /// Get formatted exam name suggestion
  String getExamNameSuggestion(String examType, String className) {
    if (examType.isEmpty || className.isEmpty) {
      return '';
    }
    return '$examType - $className Examination';
  }

  /// Check for time conflicts between subjects
  List<String> checkTimeConflicts(List<ExamSubjectRow> subjects) {
    List<String> conflicts = [];

    for (int i = 0; i < subjects.length; i++) {
      final subject1 = subjects[i];
      if (!subject1.isComplete) continue;

      for (int j = i + 1; j < subjects.length; j++) {
        final subject2 = subjects[j];
        if (!subject2.isComplete) continue;

        // Check if same date
        if (subject1.examDate == subject2.examDate) {
          // Check time overlap
          if (_hasTimeOverlap(subject1, subject2)) {
            conflicts.add(
              '${subject1.subjectName} and ${subject2.subjectName} have overlapping times on ${subject1.examDate}',
            );
          }
        }
      }
    }

    return conflicts;
  }

  bool _hasTimeOverlap(ExamSubjectRow subject1, ExamSubjectRow subject2) {
    try {
      final start1 = _parseTime(subject1.startTime);
      final end1 = _parseTime(subject1.endTime);
      final start2 = _parseTime(subject2.startTime);
      final end2 = _parseTime(subject2.endTime);

      // Check if times overlap
      return (start1.isBefore(end2) && end1.isAfter(start2));
    } catch (e) {
      return false;
    }
  }

  DateTime _parseTime(String timeString) {
    final parts = timeString.split(':');
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);
    return DateTime(2000, 1, 1, hour, minute);
  }

  /// Get suggested duration based on subject
  String getSuggestedDuration(String subjectName) {
    switch (subjectName.toLowerCase()) {
      case 'math':
      case 'mathematics':
        return '3 hours';
      case 'english':
      case 'hindi':
        return '3 hours';
      case 'science':
      case 'physics':
      case 'chemistry':
      case 'biology':
        return '3 hours';
      case 'history':
      case 'geography':
      case 'social science':
        return '2.5 hours';
      default:
        return '2 hours';
    }
  }
}
