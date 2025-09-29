import 'dart:io';
import 'package:get/get.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../data_modal/student_registration_models.dart';

class StudentRegistrationService {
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

  /// Get all streams
  Future<List<StreamModel>> getAllStreams() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getAllStreams);

      if (response.statusCode == 200 && response.body != null) {
        final List<dynamic> streamsData = response.body['data'] ?? [];
        return streamsData.map((item) => StreamModel.fromJson(item)).toList();
      }
      return [];
    } catch (e) {
      print('Error getting streams: $e');
      return [];
    }
  }

  /// Get all transport options
  Future<List<TransportModel>> getAllTransport() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getAllTransport);

      if (response.statusCode == 200 && response.body != null) {
        final List<dynamic> transportData = response.body['data'] ?? [];
        return transportData
            .map((item) => TransportModel.fromJson(item))
            .toList();
      }
      return [];
    } catch (e) {
      print('Error getting transport: $e');
      return [];
    }
  }

  /// Save student registration
  Future<Map<String, dynamic>?> saveStudent(
    StudentRegistrationModel student,
  ) async {
    try {
      final response = await _apiRepository.postApi(
        EndPoints.saveStudent,
        student.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.body;
      }
      return null;
    } catch (e) {
      print('Error saving student: $e');
      return null;
    }
  }

  /// Upload student documents
  Future<bool> uploadStudentDocuments({
    required int studentId,
    File? studentImg,
    File? studentAadhar,
    File? fatherAadhar,
    File? motherAadhar,
    File? birthCertificate,
    File? transferCertificate,
  }) async {
    try {
      // Prepare fields
      final fields = <String, String>{'studentId': studentId.toString()};

      // Prepare files
      final files = <String, File?>{
        'studentImg': studentImg,
        'studentAadhar': studentAadhar,
        'fatherAadhar': fatherAadhar,
        'motherAadhar': motherAadhar,
        'birthCertificate': birthCertificate,
        'transferCertificate': transferCertificate,
      };

      // Call the multipart API
      final response = await _apiRepository.postDataByFormData(
        uri: EndPoints.uploadStudentDocument,
        fields: fields,
        files: files,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error uploading documents: $e');
      return false;
    }
  }

  /// Generate student code
  String generateStudentCode() {
    final now = DateTime.now();
    final year = now.year.toString().substring(2);
    final month = now.month.toString().padLeft(2, '0');
    final day = now.day.toString().padLeft(2, '0');
    final random = (now.millisecondsSinceEpoch % 1000).toString().padLeft(
      3,
      '0',
    );
    return 'STU$year$month$day$random';
  }

  /// Generate admission number
  String generateAdmissionNumber() {
    final now = DateTime.now();
    final year = now.year.toString();
    final random = (now.millisecondsSinceEpoch % 10000).toString().padLeft(
      4,
      '0',
    );
    return 'ADM$year$random';
  }

  /// Get current academic year
  String getCurrentAcademicYear() {
    final now = DateTime.now();
    final currentYear = now.year;
    final nextYear = currentYear + 1;
    return '$currentYear-$nextYear';
  }

  /// Validate email format
  bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  /// Validate phone number
  bool isValidPhone(String phone) {
    return RegExp(r'^[0-9]{10}$').hasMatch(phone);
  }

  /// Validate Aadhar number
  bool isValidAadhar(String aadhar) {
    return RegExp(r'^[0-9]{12}$').hasMatch(aadhar);
  }

  /// Validate pincode
  bool isValidPincode(String pincode) {
    return RegExp(r'^[0-9]{6}$').hasMatch(pincode);
  }
}
