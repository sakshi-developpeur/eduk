import 'package:get/get.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../data_modal/student_registration_models.dart';
import '../../../../data_modal/student_student_modals.dart';
import '../controllers/assignment_controller.dart';

class AssignmentService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  Future<List<ClassModel>> getAllClasses() async {
    try {
      final res = await _apiRepository.getApi(EndPoints.getAllClasses);
      if (res.statusCode == 200 && res.body != null) {
        final list = List<Map<String, dynamic>>.from(res.body['data'] ?? []);
        return list.map((e) => ClassModel.fromJson(e)).toList();
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  Future<List<SectionModel>> getSectionsByClassId(int classId) async {
    try {
      final res = await _apiRepository.getApi(
        EndPoints.getSectionsByClassId,
        query: {'classId': classId.toString()},
      );
      if (res.statusCode == 200 && res.body != null) {
        final list = List<Map<String, dynamic>>.from(res.body['data'] ?? []);
        return list.map((e) => SectionModel.fromJson(e)).toList();
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  Future<List<SubjectOption>> getSubjectsByClassId(int classId) async {
    try {
      final res = await _apiRepository.getApi(
        'classSubject/class-subjects/$classId',
      );
      if (res.statusCode == 200 && res.body != null) {
        final list = List<Map<String, dynamic>>.from(res.body as List);
        if (list.isNotEmpty) {
          final first = list.first;
          final ids = List<int>.from(first['subjectId'] ?? []);
          final names = List<String>.from(first['subjectName'] ?? []);
          final minLen = ids.length < names.length ? ids.length : names.length;
          return List.generate(
            minLen,
            (i) => SubjectOption(id: ids[i], name: names[i]),
          );
        }
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  Future<bool> createHomework(Map<String, dynamic> body) async {
    try {
      final res = await _apiRepository.postApi('homework/createHomework', body);
      if (res.statusCode == 200) {
        return true;
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  Future<List<HomeworkModel>> getHomeworkByTeacher(int teacherId) async {
    try {
      final res = await _apiRepository.getApi(
        'homework/getHomeworkByTeacherId',
        query: {'teacherId': teacherId.toString()},
      );
      if (res.statusCode == 200 && res.body != null) {
        final data = res.body['data'];
        if (data is List) {
          return data.map((e) => HomeworkModel.fromMap(e)).toList();
        }
      }
      return [];
    } catch (_) {
      return [];
    }
  }
}
