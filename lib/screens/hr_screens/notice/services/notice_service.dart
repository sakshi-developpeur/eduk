import 'dart:convert';
import 'package:get/get.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../data_modal/notice_models.dart';

class NoticeService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get all notices
  Future<List<NoticeModel>> getAllNotices() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getAllNotices);

      if (response.body != null && response.body['data'] != null) {
        final List<dynamic> data = response.body['data'];
        return data.map((json) => NoticeModel.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      print('Error fetching notices: $e');
      return [];
    }
  }

  /// Add new notice
  Future<Map<String, dynamic>> addNotice(NoticeModel notice) async {
    try {
      final response = await _apiRepository.postApi(
        EndPoints.addNotice,
        jsonEncode(notice.toAddJson()),
      );

      if (response.body != null && response.body['status'] == 200) {
        return {
          'success': true,
          'message': response.body['message'] ?? 'Notice added successfully',
        };
      }
      return {
        'success': false,
        'message': response.body?['message'] ?? 'Failed to add notice',
      };
    } catch (e) {
      print('Error adding notice: $e');
      return {'success': false, 'message': 'Error: $e'};
    }
  }

  /// Update existing notice
  Future<Map<String, dynamic>> updateNotice(NoticeModel notice) async {
    try {
      final response = await _apiRepository.putApiCall(
        EndPoints.updateNotice,
        notice.toUpdateJson(),
      );

      if (response.body != null && response.body['status'] == 200) {
        return {
          'success': true,
          'message': response.body['message'] ?? 'Notice updated successfully',
        };
      }
      return {
        'success': false,
        'message': response.body?['message'] ?? 'Failed to update notice',
      };
    } catch (e) {
      print('Error updating notice: $e');
      return {'success': false, 'message': 'Error: $e'};
    }
  }

  /// Delete notice
  Future<Map<String, dynamic>> deleteNotice(int noticeId) async {
    try {
      final response = await _apiRepository.deleteReq(
        '${EndPoints.deleteNotice}?noticeId=$noticeId',
      );

      if (response.body != null && response.body['status'] == 200) {
        return {
          'success': true,
          'message': response.body['message'] ?? 'Notice deleted successfully',
        };
      }
      return {
        'success': false,
        'message': response.body?['message'] ?? 'Failed to delete notice',
      };
    } catch (e) {
      print('Error deleting notice: $e');
      return {'success': false, 'message': 'Error: $e'};
    }
  }
}
