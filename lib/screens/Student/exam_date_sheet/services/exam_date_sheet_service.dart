import 'package:get/get.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../app_manager/user_data.dart';
import '../../../../data_modal/exam_date_sheet_models.dart';

class ExamDateSheetService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get exam date sheet by class and section ID
  Future<List<ExamDateSheetModel>> getExamDateSheet() async {
    try {
      final studentData = UserData().getProfileData;

      var query = {
        'classId': studentData.classId.toString(),
        'sectionId': studentData.sectionId.toString(),
      };

      final response = await _apiRepository.getApi(
        EndPoints.getExamDateSheet,
        query: query,
      );

      if (response.statusCode == 200 && response.body != null) {
        final List<dynamic> examData = response.body;
        final examList = examData
            .map((item) => ExamDateSheetModel.fromMap(item))
            .toList();

        // Sort by exam type and name
        examList.sort((a, b) {
          int typeComparison = a.examType.compareTo(b.examType);
          if (typeComparison != 0) return typeComparison;
          return a.examName.compareTo(b.examName);
        });

        return examList;
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  /// Get exam date sheet summary statistics
  Future<ExamDateSheetSummary> getExamDateSheetSummary() async {
    try {
      final examList = await getExamDateSheet();
      return ExamDateSheetSummary.fromExamList(examList);
    } catch (e) {
      print('Error getting exam date sheet summary: $e');
      rethrow;
    }
  }

  /// Get exams by type
  Future<List<ExamDateSheetModel>> getExamsByType(String examType) async {
    try {
      final examList = await getExamDateSheet();
      return examList
          .where(
            (exam) => exam.examType.toLowerCase() == examType.toLowerCase(),
          )
          .toList();
    } catch (e) {
      print('Error getting exams by type: $e');
      rethrow;
    }
  }

  /// Get all unique exam types
  Future<List<String>> getAllExamTypes() async {
    try {
      final examList = await getExamDateSheet();
      final examTypes = examList.map((exam) => exam.examType).toSet().toList();
      examTypes.sort();
      return examTypes;
    } catch (e) {
      print('Error getting exam types: $e');
      rethrow;
    }
  }

  /// Get all unique subjects
  Future<List<String>> getAllSubjects() async {
    try {
      final examList = await getExamDateSheet();
      final subjects = examList
          .expand((exam) => exam.data.map((subject) => subject.subjectName))
          .toSet()
          .toList();
      subjects.sort();
      return subjects;
    } catch (e) {
      print('Error getting subjects: $e');
      rethrow;
    }
  }

  /// Get scheduled subjects only
  Future<List<ExamSubjectModel>> getScheduledSubjects() async {
    try {
      final examList = await getExamDateSheet();
      final scheduledSubjects = <ExamSubjectModel>[];

      for (var exam in examList) {
        scheduledSubjects.addAll(exam.getScheduledSubjects());
      }

      // Sort by exam date
      scheduledSubjects.sort((a, b) {
        if (a.examDate == null && b.examDate == null) return 0;
        if (a.examDate == null) return 1;
        if (b.examDate == null) return -1;
        return a.examDate!.compareTo(b.examDate!);
      });

      return scheduledSubjects;
    } catch (e) {
      print('Error getting scheduled subjects: $e');
      rethrow;
    }
  }

  /// Get upcoming exams (next 30 days)
  Future<List<ExamSubjectModel>> getUpcomingExams() async {
    try {
      final scheduledSubjects = await getScheduledSubjects();
      final today = DateTime.now();
      final nextMonth = today.add(const Duration(days: 30));

      return scheduledSubjects.where((subject) {
        if (subject.examDate == null) return false;
        try {
          final examDate = DateTime.parse(subject.examDate!);
          return examDate.isAfter(today) && examDate.isBefore(nextMonth);
        } catch (e) {
          return false;
        }
      }).toList();
    } catch (e) {
      print('Error getting upcoming exams: $e');
      rethrow;
    }
  }

  /// Get today's exams
  Future<List<ExamSubjectModel>> getTodaysExams() async {
    try {
      final scheduledSubjects = await getScheduledSubjects();
      return scheduledSubjects.where((subject) => subject.isToday).toList();
    } catch (e) {
      print('Error getting today\'s exams: $e');
      rethrow;
    }
  }
}
