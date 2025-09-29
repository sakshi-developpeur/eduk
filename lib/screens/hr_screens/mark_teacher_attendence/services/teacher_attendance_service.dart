import 'package:get/get.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
import '../../../../data_modal/teacher_attendance_models.dart';

class TeacherAttendanceService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get all teacher attendance records
  Future<TeacherAttendanceResponse?> getAllTeacherAttendance() async {
    try {
      final response = await _apiRepository.getApi(
        EndPoints.getAllTeacherAttendance,
      );

      if (response.statusCode == 200) {
        return TeacherAttendanceResponse.fromJson(response.body);
      } else {
        print('Error getting teacher attendance: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Exception getting teacher attendance: $e');
      return null;
    }
  }

  /// Mark teacher attendance
  Future<Map<String, dynamic>?> markTeacherAttendance(
    TeacherAttendanceModel attendance,
  ) async {
    try {
      final response = await _apiRepository.postApi(
        EndPoints.markTeacherAttendance,
        attendance.toMarkAttendanceJson(),
      );

      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': 'Attendance marked successfully',
          'data': response.body,
        };
      } else {
        return {
          'success': false,
          'message': response.body?['message'] ?? 'Failed to mark attendance',
          'data': null,
        };
      }
    } catch (e) {
      print('Exception marking teacher attendance: $e');
      return {'success': false, 'message': 'Error: $e', 'data': null};
    }
  }

  /// Mark multiple teacher attendance
  Future<Map<String, dynamic>?> markMultipleTeacherAttendance(
    List<TeacherAttendanceModel> attendanceList,
  ) async {
    try {
      final results = <Map<String, dynamic>>[];
      int successCount = 0;
      int failureCount = 0;

      for (final attendance in attendanceList) {
        final result = await markTeacherAttendance(attendance);
        if (result != null) {
          results.add(result);
          if (result['success'] == true) {
            successCount++;
          } else {
            failureCount++;
          }
        } else {
          failureCount++;
        }
      }

      return {
        'success': successCount > 0,
        'message':
            'Marked $successCount attendance records successfully. $failureCount failed.',
        'data': results,
        'successCount': successCount,
        'failureCount': failureCount,
      };
    } catch (e) {
      print('Exception marking multiple teacher attendance: $e');
      return {'success': false, 'message': 'Error: $e', 'data': null};
    }
  }

  /// Get attendance by date
  Future<TeacherAttendanceResponse?> getAttendanceByDate(String date) async {
    try {
      final response = await _apiRepository.getApi(
        '${EndPoints.getAllTeacherAttendance}?date=$date',
      );

      if (response.statusCode == 200) {
        return TeacherAttendanceResponse.fromJson(response.body);
      } else {
        print('Error getting attendance by date: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Exception getting attendance by date: $e');
      return null;
    }
  }

  /// Get attendance by teacher ID
  Future<TeacherAttendanceResponse?> getAttendanceByTeacherId(
    int teacherId,
  ) async {
    try {
      final response = await _apiRepository.getApi(
        '${EndPoints.getAllTeacherAttendance}?teacherId=$teacherId',
      );

      if (response.statusCode == 200) {
        return TeacherAttendanceResponse.fromJson(response.body);
      } else {
        print('Error getting attendance by teacher ID: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Exception getting attendance by teacher ID: $e');
      return null;
    }
  }
}
