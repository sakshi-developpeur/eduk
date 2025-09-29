import 'package:get/get.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
// import '../../apihelper/api_provider/end_points.dart';
// import '../../apihelper/repositories/apirepository.dart';
import '../../data_modal/dashboard_models.dart';
import 'sample_data.dart';


class DashboardService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get all notices
  Future<List<NoticeModel>> getAllNotices() async {
    try {
      // For now, return sample data. Replace with actual API call when ready
      // return SampleData.getSampleNotices();

      // Uncomment below for actual API call
      final response = await _apiRepository.getApi(EndPoints.getAllNotices);

      if (response.body != null && response.body['data'] != null) {
        List<dynamic> noticesList = response.body['data'];
        return noticesList
            .map((notice) => NoticeModel.fromJson(notice))
            .toList();
      }
      return [];
    } catch (e) {
      print('Error fetching notices: $e');
      return [];
    }
  }

  /// Get all events
  Future<List<EventModel>> getAllEvents() async {
    try {
      // Uncomment below for actual API call
      final response = await _apiRepository.getApi(EndPoints.getAllEvents);

      if (response.body != null && response.body['data'] != null) {
        List<dynamic> eventsList = response.body['data'];
        return eventsList.map((event) => EventModel.fromJson(event)).toList();
      }
      return [];
    } catch (e) {
      print('Error fetching events: $e');
      return [];
    }
  }

  /// Get all students (count only)
  Future<int> getAllStudentsCount() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getAllStudents);
      if (response.body != null && response.body['data'] != null) {
        return (response.body['data'] as List).length;
      }
      return 0;
    } catch (e) {
      print('Error fetching students count: $e');
      return 0;
    }
  }

  /// Get all teachers (count only)
  Future<int> getAllTeachersCount() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getAllTeachers);
      if (response.body != null && response.body['data'] != null) {
        return (response.body['data'] as List).length;
      }
      return 0;
    } catch (e) {
      print('Error fetching teachers count: $e');
      return 0;
    }
  }

  /// Get all classes (count only)
  Future<int> getAllClassesCount() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getAllClasses);
      if (response.body != null && response.body['data'] != null) {
        return (response.body['data'] as List).length;
      }
      return 0;
    } catch (e) {
      print('Error fetching classes count: $e');
      return 0;
    }
  }

  /// Get all vendors (count only)
  Future<int> getAllVendorsCount() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getAllVendors);
      if (response.body != null && response.body['data'] != null) {
        return (response.body['data'] as List).length;
      }
      return 0;
    } catch (e) {
      print('Error fetching vendors count: $e');
      return 0;
    }
  }

  /// Get complaints by student ID
  Future<List<ComplaintModel>> getComplaintsByStudentId(int studentId) async {
    try {
      // Uncomment below for actual API call
      final response = await _apiRepository.getApi(
        EndPoints.getComplaintsByStudentId,
        query: {'studentId': studentId.toString()},
      );

      if (response.body != null && response.body['data'] != null) {
        List<dynamic> complaintsList = response.body['data'];
        return complaintsList
            .map((complaint) => ComplaintModel.fromJson(complaint))
            .toList();
      }
      return [];
    } catch (e) {
      print('Error fetching complaints: $e');
      return [];
    }
  }

  /// Get all teacher leaves
  Future<List<LeaveModel>> getAllTeacherLeaves() async {
    try {
      final response = await _apiRepository.getApi(
        EndPoints.getAllTeacherLeaves,
      );

      if (response.body != null && response.body['data'] != null) {
        List<dynamic> leavesList = response.body['data'];
        return leavesList.map((leave) => LeaveModel.fromJson(leave)).toList();
      }
      return [];
    } catch (e) {
      print('Error fetching teacher leaves: $e');
      return [];
    }
  }

  /// Get dashboard statistics (mock data for now)
  Future<DashboardStatsModel> getDashboardStats() async {
    try {
      // For now, return sample data. Replace with actual API call when ready
      return SampleData.getSampleStats();

      // This would be replaced with actual API call when available
    } catch (e) {
      print('Error fetching dashboard stats: $e');
      return SampleData.getSampleStats();
    }
  }
}
