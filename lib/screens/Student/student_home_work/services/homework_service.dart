import 'package:get/get.dart';
import 'package:venture_edu_pro/data_modal/student_student_modals.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../app_manager/user_data.dart';

class HomeworkService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get homework by class and section ID
  Future<List<HomeworkModel>> getHomeworkByClassSection() async {
    try {
      final loginData = UserData().getProfileData;

      var query = {
        'classId': loginData.classId.toString(),
        'sectionId': loginData.sectionId.toString(),
      };

      final response = await _apiRepository.getApi(
        EndPoints.getHomeworkByClassSection,
        query: query,
      );

      if (response.statusCode == 200 && response.body['data'] != null) {
        final List<dynamic> homeworkData = response.body['data'];
        final homeworkList = homeworkData
            .map((item) => HomeworkModel.fromMap(item))
            .toList();

        // Sort by date (most recent first)
        homeworkList.sort((a, b) => b.homeworkDate.compareTo(a.homeworkDate));

        return homeworkList;
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  /// Get homework summary statistics
  Future<HomeworkSummary> getHomeworkSummary() async {
    try {
      final homeworkList = await getHomeworkByClassSection();
      return HomeworkSummary.fromHomeworkList(homeworkList);
    } catch (e) {
      print('Error getting homework summary: $e');
      rethrow;
    }
  }

  /// Get homework by subject
  Future<List<HomeworkModel>> getHomeworkBySubject(String subjectName) async {
    try {
      final homeworkList = await getHomeworkByClassSection();
      return homeworkList
          .where(
            (homework) =>
                homework.subjectName.toLowerCase() == subjectName.toLowerCase(),
          )
          .toList();
    } catch (e) {
      print('Error getting homework by subject: $e');
      rethrow;
    }
  }

  /// Get homework by date range
  Future<List<HomeworkModel>> getHomeworkByDateRange(
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final homeworkList = await getHomeworkByClassSection();
      return homeworkList.where((homework) {
        try {
          final homeworkDate = DateTime.parse(homework.homeworkDate);
          return homeworkDate.isAfter(
                startDate.subtract(const Duration(days: 1)),
              ) &&
              homeworkDate.isBefore(endDate.add(const Duration(days: 1)));
        } catch (e) {
          return false;
        }
      }).toList();
    } catch (e) {
      print('Error getting homework by date range: $e');
      rethrow;
    }
  }

  /// Get upcoming homework (next 7 days)
  Future<List<HomeworkModel>> getUpcomingHomework() async {
    try {
      final today = DateTime.now();
      final nextWeek = today.add(const Duration(days: 7));
      return await getHomeworkByDateRange(today, nextWeek);
    } catch (e) {
      print('Error getting upcoming homework: $e');
      rethrow;
    }
  }

  /// Get overdue homework
  Future<List<HomeworkModel>> getOverdueHomework() async {
    try {
      final homeworkList = await getHomeworkByClassSection();
      return homeworkList.where((homework) => homework.isOverdue).toList();
    } catch (e) {
      print('Error getting overdue homework: $e');
      rethrow;
    }
  }

  /// Get homework due today
  Future<List<HomeworkModel>> getHomeworkDueToday() async {
    try {
      final homeworkList = await getHomeworkByClassSection();
      return homeworkList.where((homework) => homework.isDueToday).toList();
    } catch (e) {
      print('Error getting homework due today: $e');
      rethrow;
    }
  }

  /// Get all unique subjects
  Future<List<String>> getAllSubjects() async {
    try {
      final homeworkList = await getHomeworkByClassSection();
      final subjects = homeworkList
          .map((homework) => homework.subjectName)
          .toSet()
          .toList();
      subjects.sort();
      return subjects;
    } catch (e) {
      print('Error getting subjects: $e');
      rethrow;
    }
  }
}
