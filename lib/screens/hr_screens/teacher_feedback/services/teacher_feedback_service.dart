import 'dart:convert';
import 'package:get/get.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../data_modal/teacher_feedback_models.dart';
import '../../../../data_modal/teacher_models.dart';
import '../../staff/services/staff_service.dart';

class TeacherFeedbackService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();
  final StaffService _staffService = StaffService();

  /// Get all teachers for dropdown
  Future<List<TeacherModel>> getAllTeachers() async {
    try {
      return await _staffService.getAllTeachers();
    } catch (e) {
      print('Error fetching teachers: $e');
      return [];
    }
  }

  /// Create teacher feedback
  Future<Map<String, dynamic>> createTeacherFeedback(
    TeacherFeedbackModel feedback,
  ) async {
    try {
      final response = await _apiRepository.postApi(
        EndPoints.createTeacherFeedback,
        jsonEncode(feedback.toJson()),
      );

      if (response.body != null && response.body['status'] == 200) {
        return {
          'success': true,
          'message':
              response.body['message'] ?? 'Feedback created successfully',
        };
      }
      return {
        'success': false,
        'message': response.body?['message'] ?? 'Failed to create feedback',
      };
    } catch (e) {
      print('Error creating teacher feedback: $e');
      return {'success': false, 'message': 'Error: $e'};
    }
  }
}
