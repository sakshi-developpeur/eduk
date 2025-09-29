import 'package:get/get.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../data_modal/student_models.dart';

class ProfileService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get student profile by ID
  Future<StudentModel?> getStudentProfile(int studentId) async {
    try {
      var query = {'studentId': studentId.toString()};
      final response = await _apiRepository.getApi(
        EndPoints.getStudentProfile,
        query: query,
      );

      if (response.statusCode == 200) {
        final data = response.body;

        if (data != null && data['status'] == 200) {
          return StudentModel.fromJson(data['data']);
        }
      }
      return null;
    } catch (e) {
      print('Error getting student profile: $e');
      return null;
    }
  }
}
