import 'package:get/get.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../data_modal/student_record_models.dart';
import '../../../../data_modal/student_registration_models.dart';

class StudentRecordService {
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
        '${EndPoints.getSectionsByClassId}?classId=$classId',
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
        '${EndPoints.getStudentsByClassAndSection}?classId=$classId&sectionId=$sectionId',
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

  /// Get student record summary
  Future<Map<String, dynamic>> getStudentRecordSummary({
    required int classId,
    required int sectionId,
  }) async {
    try {
      final students = await getStudentsByClassAndSection(
        classId: classId,
        sectionId: sectionId,
      );

      final activeStudents = students.where((s) => s.isActive).toList();
      final maleStudents = students
          .where((s) => s.gender.toLowerCase() == 'male')
          .toList();
      final femaleStudents = students
          .where((s) => s.gender.toLowerCase() == 'female')
          .toList();
      final transportStudents = students
          .where((s) => s.transportRequired)
          .toList();
      final hostelStudents = students.where((s) => s.hostelRequired).toList();

      return {
        'totalStudents': students.length,
        'activeStudents': activeStudents.length,
        'maleStudents': maleStudents.length,
        'femaleStudents': femaleStudents.length,
        'transportStudents': transportStudents.length,
        'hostelStudents': hostelStudents.length,
        'averageAge': _calculateAverageAge(students),
      };
    } catch (e) {
      print('Error getting student record summary: $e');
      return {
        'totalStudents': 0,
        'activeStudents': 0,
        'maleStudents': 0,
        'femaleStudents': 0,
        'transportStudents': 0,
        'hostelStudents': 0,
        'averageAge': 0.0,
      };
    }
  }

  double _calculateAverageAge(List<StudentRecordModel> students) {
    if (students.isEmpty) return 0.0;

    int totalAge = 0;
    int validAges = 0;

    for (final student in students) {
      if (student.dob.isNotEmpty) {
        try {
          final birthDate = DateTime.parse(student.dob);
          final now = DateTime.now();
          int age = now.year - birthDate.year;
          if (now.month < birthDate.month ||
              (now.month == birthDate.month && now.day < birthDate.day)) {
            age--;
          }
          totalAge += age;
          validAges++;
        } catch (e) {
          // Skip invalid dates
        }
      }
    }

    return validAges > 0 ? totalAge / validAges : 0.0;
  }
}
