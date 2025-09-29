import 'package:get/get.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../data_modal/teacher_timetable_models.dart';
import '../../../../app_manager/user_data.dart';

class TeacherTimetableService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get teacher's weekly timetable
  Future<TeacherTimetableWeek?> getTeacherWeeklyTimetable() async {
    try {
      // Use provided teacherId or get from user data
      final id =  UserData().getLoginData.teacherId ?? 3;

      final response = await _apiRepository.getApi(
        '${EndPoints.getTeacherTimetable}/$id/weekly',
      );

      if (response.statusCode == 200 && response.body != null) {
        return TeacherTimetableWeek.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error getting teacher timetable: $e');
      return null;
    }
  }

  /// Get teacher's timetable for a specific day
  Future<List<TeacherTimetableEntry>> getTeacherDayTimetable({
    int? teacherId,
    required String day,
  }) async {
    try {
      final weeklyTimetable = await getTeacherWeeklyTimetable(
       
      );
      return weeklyTimetable?.getEntriesForDay(day) ?? [];
    } catch (e) {
      print('Error getting teacher day timetable: $e');
      return [];
    }
  }

  /// Get teacher's current day schedule
  Future<List<TeacherTimetableEntry>> getTodaySchedule({int? teacherId}) async {
    try {
      final weeklyTimetable = await getTeacherWeeklyTimetable(
       
      );
      return weeklyTimetable?.todaySchedule ?? [];
    } catch (e) {
      print('Error getting today schedule: $e');
      return [];
    }
  }

  /// Get teacher's schedule statistics
  Future<Map<String, int>> getTeacherTimetableStats({int? teacherId}) async {
    try {
      final weeklyTimetable = await getTeacherWeeklyTimetable(
      
      );
      return weeklyTimetable?.weeklyStats ?? {};
    } catch (e) {
      print('Error getting timetable stats: $e');
      return {};
    }
  }
}
