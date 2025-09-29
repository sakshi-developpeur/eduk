import 'package:get/get.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../data_modal/dashboard_models.dart';

class LeaveManagerService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get all teacher leaves
  Future<List<LeaveModel>> getAllTeacherLeaves() async {
    try {
      final response = await _apiRepository.getApi(
        EndPoints.getAllTeacherLeaves,
      );

      if (response.body != null && response.body['data'] != null) {
        final List<dynamic> data = response.body['data'];
        return data.map((json) => LeaveModel.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      print('Error fetching teacher leaves: $e');
      return [];
    }
  }

  /// Update leave status
  Future<bool> updateLeaveStatus({
    required int leaveId,
    required String status,
  }) async {
    try {
      var body = {'leaveId': leaveId, 'status': status};
      final response = await _apiRepository.putApiCall(
        EndPoints.updateLeaveStatus,
        body,
      );

      if (response.body != null && response.body['status'] == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error updating leave status: $e');
      return false;
    }
  }

  /// Get leave statistics
  Map<String, dynamic> getLeaveStatistics(List<LeaveModel> leaves) {
    final totalLeaves = leaves.length;
    final pendingLeaves = leaves
        .where((leave) => leave.status?.toLowerCase() == 'pending')
        .length;
    final approvedLeaves = leaves
        .where((leave) => leave.status?.toLowerCase() == 'approved')
        .length;
    final rejectedLeaves = leaves
        .where((leave) => leave.status?.toLowerCase() == 'rejected')
        .length;

    return {
      'total': totalLeaves,
      'pending': pendingLeaves,
      'approved': approvedLeaves,
      'rejected': rejectedLeaves,
      'approvalRate': totalLeaves > 0
          ? (approvedLeaves / totalLeaves * 100).round()
          : 0,
    };
  }

  /// Filter leaves by status
  List<LeaveModel> filterLeavesByStatus(
    List<LeaveModel> leaves,
    String status,
  ) {
    if (status == 'All') return leaves;
    return leaves
        .where((leave) => leave.status?.toLowerCase() == status.toLowerCase())
        .toList();
  }

  /// Search leaves by teacher name or reason
  List<LeaveModel> searchLeaves(List<LeaveModel> leaves, String query) {
    if (query.isEmpty) return leaves;

    return leaves.where((leave) {
      final teacherName = leave.teacherName?.toLowerCase() ?? '';
      final reason = leave.reason?.toLowerCase() ?? '';
      final leaveType = leave.leaveType?.toLowerCase() ?? '';

      return teacherName.contains(query.toLowerCase()) ||
          reason.contains(query.toLowerCase()) ||
          leaveType.contains(query.toLowerCase());
    }).toList();
  }

  /// Sort leaves by date, status, or teacher name
  List<LeaveModel> sortLeaves(List<LeaveModel> leaves, String sortBy) {
    switch (sortBy) {
      case 'Date':
        leaves.sort(
          (a, b) => b.requestDate?.compareTo(a.requestDate ?? '') ?? 0,
        );
        break;
      case 'Status':
        leaves.sort((a, b) => (a.status ?? '').compareTo(b.status ?? ''));
        break;
      case 'Teacher':
        leaves.sort(
          (a, b) => (a.teacherName ?? '').compareTo(b.teacherName ?? ''),
        );
        break;
      case 'Duration':
        leaves.sort((a, b) => (b.noOfDays ?? 0).compareTo(a.noOfDays ?? 0));
        break;
    }
    return leaves;
  }
}
