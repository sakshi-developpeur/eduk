import 'package:get/get.dart';
import '../../../../../apihelper/api_provider/end_points.dart';
import '../../../../../apihelper/repositories/apirepository.dart';
import '../../../../../data_modal/student_registration_models.dart';
import '../../../../../data_modal/student_record_models.dart';

class AddComplainService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get all classes
  Future<List<ClassModel>> getAllClasses() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getAllClasses);
      if (response.statusCode == 200 && response.body != null) {
        final List<dynamic> classesData = response.body['data'] ?? [];
        return classesData.map((item) => ClassModel.fromJson(item)).toList();
      }
      return [];
    } catch (e) {
      print('Error getting classes: $e');
      return [];
    }
  }

  /// Get sections by class ID
  Future<List<SectionModel>> getSectionsByClassId(int classId) async {
    try {
      final response = await _apiRepository.getApi(
        EndPoints.getSectionsByClassId,
        query: {'classId': classId.toString()},
      );
      if (response.statusCode == 200 && response.body != null) {
        final List<dynamic> sectionsData = response.body['data'] ?? [];
        return sectionsData.map((item) => SectionModel.fromJson(item)).toList();
      }
      return [];
    } catch (e) {
      print('Error getting sections: $e');
      return [];
    }
  }

  /// Get students by class and section ID
  Future<List<StudentRecordModel>> getStudentsByClassAndSection({
    required int classId,
    required int sectionId,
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
        final List<dynamic> studentsData = response.body['data'] ?? [];
        return studentsData
            .map((item) => StudentRecordModel.fromJson(item))
            .toList();
      }
      return [];
    } catch (e) {
      print('Error getting students: $e');
      return [];
    }
  }

  /// Submit complaint
  Future<bool> submitComplain(Map<String, dynamic> complainData) async {
    try {
      final response = await _apiRepository.postApi(
        'complain/addComplain',
        complainData,
      );
      return response.statusCode == 200;
    } catch (e) {
      print('Error submitting complaint: $e');
      return false;
    }
  }
}
