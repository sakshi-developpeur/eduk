import 'package:get/get.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
import 'package:venture_edu_pro/core/base/api_helper_mixin.dart';
import 'package:venture_edu_pro/data_modal/get_all_teacher_leave.dart';

class AddTeacherLeaveService with ApiHelperMixin {
  // Add methods for handling teacher leave logic here
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  Future<bool> addTeacherLeave(Map<String, dynamic> leaveData) async {
    try {
      final response = await _apiRepository.postApi(
        EndPoints.submitTeacherLeave,
        leaveData,
      );
      if (response.body != null && response.body['status'] == 200) {
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<List<GetAllTeacherLeaveType>> getAllleaveType() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getLeaveTypes);
      if (response.body != null && response.body['status'] == 200) {
        final data = response.body;
        if (data['data'] != null) {
          return List<GetAllTeacherLeaveType>.from(
            data['data'].map((x) => GetAllTeacherLeaveType.fromJson(x)),
          );
        }
      }
      return [];
    } catch (e) {
      print("Error fetching leave types: $e");
      return [];
    }
  }
}
