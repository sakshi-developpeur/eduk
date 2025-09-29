import 'package:get/get.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
import 'package:venture_edu_pro/app_manager/user_data.dart';
import 'package:venture_edu_pro/data_modal/get_all_student_complain.dart';

class AllComplainService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();
  // Simulated service call to fetch all complains
  Future<List<GetAllStudentComplain>> getAllComplains() async {
    try {
      var query = {
        'teacherId': UserData().getTeacherProfileData.teacherId.toString(),
      };
      final response = await _apiRepository.getApi(
        EndPoints.getCompalainsByTeacherId,
        query: query,
      );

      if (response.body != null && response.body['status'] == 200) {
        final data = response.body;
        if (data['data'] != null) {
          return List<GetAllStudentComplain>.from(
            data['data'].map((x) => GetAllStudentComplain.fromJson(x)),
          );
        }
      }
      return [];
    } catch (e) {
      print('Error fetching student complains: $e');
      return [];
    }
  }
}
