import 'package:get/get.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../data_modal/student_models.dart';
import '../../../../data_modal/timetable_models.dart';

class TimetableService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get student details by ID
  Future<StudentModel?> getStudentById(int studentId) async {
    try {
      var query = {'studentId': studentId.toString()};
      final response = await _apiRepository.getApi(
        EndPoints.getStudentById,
        query: query,
      );

      if (response.statusCode == 200) {
        final data = response.body;
        print('Student API Response: $data');
        print('Student API Response Type: ${data.runtimeType}');
        return StudentModel.fromJson(data['data']);
      }
      return null;
    } catch (e) {
      print('Error getting student by ID: $e');
      return null;
    }
  }

  /// Get timetable by class and section
  Future<List<TimetableModel>> getTimetableByClassSection({
    required int classId,
    required int sectionId,
  }) async {
    try {
      var query = {
        'classId': classId.toString(),
        'sectionId': sectionId.toString(),
      };

      final response = await _apiRepository.getApi(
        EndPoints.getTimetableByClassSection,
        query: query,
      );

      if (response.statusCode == 200) {
        final data = response.body;

        if (data != null && data is Map<String, dynamic>) {
          if (data['status'] == 200 && data['data'] != null) {
            final List<dynamic> list = data['data'];

            // Parse into List<TimetableModel>
            return list.map((item) => TimetableModel.fromJson(item)).toList();
          }
        }
      }

      return [];
    } catch (e) {
      print('Error getting timetable: $e');
      return [];
    }
  }

  /// Get complete timetable data for student
  Future<Map<String, dynamic>?> getStudentTimetable(int studentId) async {
    try {
      // First get student details
      final student = await getStudentById(studentId);
      if (student == null) return null;

      // Then get timetable using class and section
      final timetableList = await getTimetableByClassSection(
        classId: student.classId ?? 0,
        sectionId: student.sectionId ?? 0,
      );

      if (timetableList == null) return null;
      // Merge all timetableEntries into one TimetableModel
      final mergedEntries = timetableList
          .expand((t) => t.timetableEntries)
          .toList();

      final mergedTimetable = TimetableModel(
        classTimeTableId: timetableList.first.classTimeTableId,
        classId: student.classId ?? 0,
        className: timetableList.first.className,
        sectionId: student.sectionId ?? 0,
        sectionName: timetableList.first.sectionName,
        streamId: timetableList.first.streamId,
        streamName: timetableList.first.streamName,
        timetableEntries: mergedEntries,
      );

      return {'student': student, 'timetable': mergedTimetable};
    } catch (e) {
      print('Error getting student timetable: $e');
      return null;
    }
  }
}
