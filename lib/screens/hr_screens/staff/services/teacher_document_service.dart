import 'dart:io';
import 'package:get/get.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';

class TeacherDocumentService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Upload teacher documents
  Future<Map<String, dynamic>> uploadTeacherDocuments({
    required int teacherId,
    File? teacherImage,
    File? resume,
    File? leavingLetter,
    File? aadharImg,
    File? paySlip,
    File? teacherSign,
  }) async {
    try {
      // Prepare fields
      Map<String, String> fields = {'teacherId': teacherId.toString()};

      // Prepare files
      Map<String, File?> files = {
        'teacherImage': teacherImage,
        'resume': resume,
        'leavingLetter': leavingLetter,
        'aadharImg': aadharImg,
        'paySlip': paySlip,
        'teacherSign': teacherSign,
      };

      // Remove null files
      files.removeWhere((key, value) => value == null);

      final response = await _apiRepository.postDataByFormData(
        uri: EndPoints.uploadTeacherDocument,
        fields: fields,
        files: files,
      );

      if (response.statusCode == 200) {
        final responseBody = response.body;
        return {
          'success': true,
          'message': 'Documents uploaded successfully',
          'data': responseBody,
        };
      } else {
        return {
          'success': false,
          'message': 'Failed to upload documents',
          'data': null,
        };
      }
    } catch (e) {
      print('Error uploading teacher documents: $e');
      return {'success': false, 'message': 'Error: $e', 'data': null};
    }
  }

  /// Validate file type based on document type
  bool isValidFileType(File file, String documentType) {
    final extension = file.path.split('.').last.toLowerCase();

    switch (documentType) {
      case 'teacherImage':
        return ['jpg', 'jpeg', 'png', 'gif'].contains(extension);
      case 'resume':
      case 'leavingLetter':
        return ['pdf', 'jpg', 'jpeg', 'png'].contains(extension);
      case 'aadharImg':
        return ['pdf', 'jpg', 'jpeg', 'png'].contains(extension);
      case 'paySlip':
        return ['pdf', 'jpg', 'jpeg', 'png'].contains(extension);
      case 'teacherSign':
        return ['pdf', 'jpg', 'jpeg', 'png'].contains(extension);
      default:
        return false;
    }
  }

  /// Get file size in MB
  double getFileSizeInMB(File file) {
    return file.lengthSync() / (1024 * 1024);
  }

  /// Validate file size (max 10MB)
  bool isValidFileSize(File file) {
    return getFileSizeInMB(file) <= 10.0;
  }

  /// Get file extension
  String getFileExtension(File file) {
    return file.path.split('.').last.toLowerCase();
  }

  /// Get file name without path
  String getFileName(File file) {
    return file.path.split('/').last;
  }
}
