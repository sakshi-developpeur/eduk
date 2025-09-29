import 'package:get/get.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../data_modal/teacher_salary_models.dart';

class TeacherSalaryService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  Future<TeacherSalaryResponse?> getAllTeachers() async {
    try {
      final response = await _apiRepository.getApi(
        EndPoints.getAllTeachers,
      );

      if (response.statusCode == 200) {
        final data = response.body;
        print('Teacher API Response: $data');

        if (data != null && data is Map<String, dynamic>) {
          return TeacherSalaryResponse.fromMap(data);
        }
      }
      return null;
    } catch (e) {
      print('Error getting teachers: $e');
      return null;
    }
  }
}
