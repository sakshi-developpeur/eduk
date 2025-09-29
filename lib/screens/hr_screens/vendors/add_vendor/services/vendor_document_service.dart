import 'dart:io';
import 'package:get/get.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';

class VendorDocumentService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Upload vendor documents
  Future<Map<String, dynamic>> uploadVendorDocuments({
    required int vendorId,
    File? gstRegistration,
    File? apeda,
    File? aadharCard,
    File? vendorImg,
    File? drivingLicense,
    File? pancard,
    File? fssai,
  }) async {
    try {
      // Prepare fields
      Map<String, String> fields = {'vendorId': vendorId.toString()};

      // Prepare files
      Map<String, File?> files = {
        'gstRegistration': gstRegistration,
        'apeda': apeda,
        'aadharCard': aadharCard,
        'vendorImg': vendorImg,
        'drivingLicense': drivingLicense,
        'pancard': pancard,
        'fssai': fssai,
      };

      // Remove null files
      files.removeWhere((key, value) => value == null);

      final response = await _apiRepository.postDataByFormData(
        uri: EndPoints.uploadVendorDocument,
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
      print('Error uploading vendor documents: $e');
      return {'success': false, 'message': 'Error: $e', 'data': null};
    }
  }

  /// Validate file type based on document type
  bool isValidFileType(File file, String documentType) {
    final extension = file.path.split('.').last.toLowerCase();

    switch (documentType) {
      case 'vendorImg':
        return ['jpg', 'jpeg', 'png', 'gif'].contains(extension);
      case 'gstRegistration':
      case 'apeda':
      case 'aadharCard':
      case 'drivingLicense':
      case 'pancard':
      case 'fssai':
        return ['pdf', 'jpg', 'jpeg', 'png'].contains(extension);
      default:
        return false;
    }
  }

  /// Get maximum file size for document type
  double getMaxFileSize(String documentType) {
    switch (documentType) {
      case 'vendorImg':
        return 5.0; // 5 MB for images
      default:
        return 10.0; // 10 MB for documents
    }
  }

  /// Get allowed file extensions for document type
  List<String> getAllowedExtensions(String documentType) {
    switch (documentType) {
      case 'vendorImg':
        return ['jpg', 'jpeg', 'png', 'gif'];
      case 'gstRegistration':
      case 'apeda':
      case 'aadharCard':
      case 'drivingLicense':
      case 'pancard':
      case 'fssai':
        return ['pdf', 'jpg', 'jpeg', 'png'];
      default:
        return [];
    }
  }
}
