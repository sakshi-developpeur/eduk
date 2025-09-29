import 'package:get/get.dart';
import 'package:venture_edu_pro/data_modal/teacher_models.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';

class TeacherService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  Future<TeacherModel?> getTeacherById(int teacherId) async {
    try {
      final response = await _apiRepository.getApi(
        EndPoints.getTeacherByID,
        query: {'teacherId': teacherId.toString()},
      );

      if (response.statusCode == 200) {
        final data = response.body;
        if (data != null && data['status'] == 200) {
          return TeacherModel.fromJson(data['data']);
        }
      }
      return null;
    } catch (e) {
      print('Error fetching teacher: $e');
      return null;
    }
  }
}
