import 'package:get/get.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
import 'package:venture_edu_pro/app_manager/user_data.dart';
import 'package:venture_edu_pro/data_modal/get_all_teacher_leave.dart';

class TeacherLeaveService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  Future<List<GetAllTeacherLeaveById>?> getLeaveTypes() async {
    try {
      var query = {
        'teacherId': UserData().getTeacherProfileData.teacherId.toString(),
      };
      final response = await _apiRepository.getApi(
        EndPoints.getTeacherLeave,
        query: query,
      );

      if (response.body != null && response.body['status'] == 200) {
        final data = response.body;
        if (data['data'] != null) {
          return List<GetAllTeacherLeaveById>.from(
            data['data'].map((x) => GetAllTeacherLeaveById.fromJson(x)),
          );
        }
      }
      return null;
    } catch (e) {
      print('Error fetching leave types: $e');
      return null;
    }
  }
}
