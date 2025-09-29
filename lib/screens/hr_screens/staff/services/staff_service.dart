import 'dart:convert';

import 'package:get/get.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../data_modal/teacher_models.dart';

class StaffService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get all teachers
  Future<List<TeacherModel>> getAllTeachers() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getAllTeachers);

      if (response.body != null && response.body['data'] != null) {
        final List<dynamic> data = response.body['data'];
        return data.map((json) => TeacherModel.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      print('Error fetching teachers: $e');
      return [];
    }
  }

  /// Save new teacher
  Future<Map<String, dynamic>> saveTeacher(TeacherModel teacher) async {
    try {
      final response = await _apiRepository.postApi(
        EndPoints.saveTeacher,
        jsonEncode(teacher.toSaveJson()),
      );

      if (response.body != null && response.body['status'] == 200) {
        return {
          'success': true,
          'teacherId':
              response.body['data']?['teacherId'] ??
              response.body['data']?['id'],
          'message': response.body['message'] ?? 'Teacher saved successfully',
        };
      }
      return {
        'success': false,
        'message': response.body?['message'] ?? 'Failed to save teacher',
      };
    } catch (e) {
      print('Error saving teacher: $e');
      return {'success': false, 'message': 'Error: $e'};
    }
  }

  /// Update existing teacher
  Future<bool> updateTeacher(TeacherModel teacher) async {
    try {
      final response = await _apiRepository.putApiCall(
        EndPoints.updateTeacher,
        teacher.toUpdateJson(),
      );

      if (response.body != null && response.body['status'] == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error updating teacher: $e');
      return false;
    }
  }

  /// Get teacher statistics
  Map<String, dynamic> getTeacherStatistics(List<TeacherModel> teachers) {
    final totalTeachers = teachers.length;
    final activeTeachers = teachers
        .where((teacher) => teacher.active == true)
        .length;
    final maleTeachers = teachers
        .where((teacher) => teacher.gender?.toLowerCase() == 'male')
        .length;
    final femaleTeachers = teachers
        .where((teacher) => teacher.gender?.toLowerCase() == 'female')
        .length;
    final classTeachers = teachers
        .where((teacher) => teacher.roles?.contains('CLASSTEACHER') == true)
        .length;
    final regularTeachers = teachers
        .where((teacher) => teacher.roles?.contains('Teacher') == true)
        .length;

    final totalSalary = teachers.fold(
      0.0,
      (sum, teacher) => sum + teacher.totalSalary,
    );
    final averageSalary = totalTeachers > 0 ? totalSalary / totalTeachers : 0.0;

    return {
      'total': totalTeachers,
      'active': activeTeachers,
      'male': maleTeachers,
      'female': femaleTeachers,
      'classTeachers': classTeachers,
      'regularTeachers': regularTeachers,
      'totalSalary': totalSalary,
      'averageSalary': averageSalary,
    };
  }

  /// Search teachers by name, email, or subject
  List<TeacherModel> searchTeachers(List<TeacherModel> teachers, String query) {
    if (query.isEmpty) return teachers;

    return teachers.where((teacher) {
      final name = teacher.fullName.toLowerCase();
      final email = teacher.email?.toLowerCase() ?? '';
      final subject = teacher.majorSubject?.toLowerCase() ?? '';
      final specialization = teacher.specialization?.toLowerCase() ?? '';

      return name.contains(query.toLowerCase()) ||
          email.contains(query.toLowerCase()) ||
          subject.contains(query.toLowerCase()) ||
          specialization.contains(query.toLowerCase());
    }).toList();
  }

  /// Filter teachers by role
  List<TeacherModel> filterTeachersByRole(
    List<TeacherModel> teachers,
    String role,
  ) {
    if (role == 'All') return teachers;
    return teachers
        .where((teacher) => teacher.roles?.contains(role) == true)
        .toList();
  }

  /// Filter teachers by gender
  List<TeacherModel> filterTeachersByGender(
    List<TeacherModel> teachers,
    String gender,
  ) {
    if (gender == 'All') return teachers;
    return teachers
        .where(
          (teacher) => teacher.gender?.toLowerCase() == gender.toLowerCase(),
        )
        .toList();
  }

  /// Sort teachers by various criteria
  List<TeacherModel> sortTeachers(List<TeacherModel> teachers, String sortBy) {
    switch (sortBy) {
      case 'Name':
        teachers.sort((a, b) => a.fullName.compareTo(b.fullName));
        break;
      case 'Experience':
        teachers.sort(
          (a, b) => (b.teachingExperience ?? '').compareTo(
            a.teachingExperience ?? '',
          ),
        );
        break;
      case 'Salary':
        teachers.sort((a, b) => b.totalSalary.compareTo(a.totalSalary));
        break;
      case 'Join Date':
        teachers.sort((a, b) => (b.dob ?? '').compareTo(a.dob ?? ''));
        break;
    }
    return teachers;
  }
}
