import 'package:get/get.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../data_modal/attendance_models.dart';

class TeacherAttendanceService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get students by class & section
  Future<List<dynamic>?> getStudentsByClassSection(
    int classId,
    int sectionId,
  ) async {
    try {
      final response = await _apiRepository.getApi(
        EndPoints.getStudentsByClassAndSection,
        query: {
          'classId': classId.toString(),
          'sectionId': sectionId.toString(),
        },
      );

      if (response.statusCode == 200) {
        final data = response.body;
        if (data != null && data['data'] != null) {
          return List<dynamic>.from(data['data']);
        }
      }
      return null;
    } catch (e) {
      print('Error fetching students: $e');
      return null;
    }
  }

  /// Search attendance for given date/class/section
  Future<List<AttendanceModel>?> searchAttendance(
    String date,
    int classId,
    int sectionId,
  ) async {
    try {
      final response = await _apiRepository.getApi(
        EndPoints.searchAttendance,
        query: {
          'attendanceDate': date,
          'classId': classId.toString(),
          'sectionId': sectionId.toString(),
        },
      );

      if (response.statusCode == 200) {
        final data = response.body;
        if (data != null && data is List) {
          return data.map((e) => AttendanceModel.fromJson(e)).toList();
        }
      }
      return null;
    } catch (e) {
      print('Error searching attendance: $e');
      return null;
    }
  }

  /// Update attendance by attendanceId (PUT)
  Future<bool> updateAttendance(
    int attendanceId,
    Map<String, dynamic> body,
  ) async {
    try {
      final endPoint = 'attendance/update/$attendanceId';
      final response = await _apiRepository.putApiCall(endPoint, body);
      if (response.statusCode == 200) {
        final data = response.body;
        return data != null &&
            (data['success'] == true ||
                data['status'] == true ||
                response.statusCode == 200);
      }
      return false;
    } catch (e) {
      print('Error updating attendance: $e');
      return false;
    }
  }

  /// add attendance by attendanceId (PUT)
  Future<bool> markAttendence(Map<String, dynamic> body) async {
    try {
      final response = await _apiRepository.postApi(
        EndPoints.markAttendence,
        body,
      );
      if (response.statusCode == 200) {
        final data = response.body;
        return data != null &&
            (data['success'] == true ||
                data['status'] == true ||
                response.statusCode == 200);
      }
      return false;
    } catch (e) {
      print('Error updating attendance: $e');
      return false;
    }
  }
}
