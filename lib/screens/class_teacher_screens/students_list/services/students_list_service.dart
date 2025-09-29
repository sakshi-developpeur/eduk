import 'package:get/get.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../data_modal/student_record_models.dart';

class StudentsListService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  Future<List<StudentRecordModel>> getStudentsByClassAndSection({
    required String classId,
    required String sectionId,
  }) async {
    try {
      final response = await _apiRepository.getApi(
        EndPoints.getStudentsByClassAndSection,
        query: {
          'classId': classId.toString(),
          'sectionId': sectionId.toString(),
        },
      );

      if (response.statusCode == 200 && response.body != null) {
        final data = response.body['data'];
        if (data is List) {
          return data
              .map((e) => StudentRecordModel.fromJson(e))
              .toList()
              .whereType<StudentRecordModel>()
              .toList();
        }
      }
      return [];
    } catch (e) {
      print('Error fetching students list: $e');
      return [];
    }
  }
}
